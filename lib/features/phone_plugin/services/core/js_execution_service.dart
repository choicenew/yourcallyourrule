import 'dart:async';
import 'dart:convert';

import 'package:crypto/crypto.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_js/flutter_js.dart';
import 'package:pyro_js_plugin_core/pyro_js_plugin_core.dart';
import 'package:pyro_phone_lookup_plugin_protocol/pyro_phone_lookup_plugin_protocol.dart';

class _YourCallRuleBridgeModule extends JsBridgeModule {
  _YourCallRuleBridgeModule({
    required this.onRequestChannel,
    required this.onLog,
    required this.handlers,
  });

  final Function(dynamic message)? Function() onRequestChannel;
  final Function(String)? Function() onLog;
  final Map<String, Function(dynamic)> handlers;

  @override
  String get moduleId => 'yourcallyourrule_phone_bridge';

  @override
  FutureOr<void> install(JsModuleContext context) {
    context.injectScript(_quickJsCompatibilityShim);

    Future<dynamic> handleHttpChannel(dynamic args) async {
      final callback = onRequestChannel();
      if (callback != null) {
        return await callback(args);
      }
      return null;
    }

    context.registerChannel('httpFetch', handleHttpChannel);
    context.registerChannel('RequestChannel', handleHttpChannel);

    context.registerChannel('PluginResultChannel', (dynamic args) {
      final msg = "⚡ JS PluginResult: $args";
      debugPrint(msg);
      onLog()?.call(msg);

      if (handlers.containsKey('PluginResultChannel')) {
        handlers['PluginResultChannel']?.call(args);
      }
    });

    context.registerChannel('TestPageChannel', (dynamic args) {
      final msg = "⚡ JS TestPage: $args";
      debugPrint(msg);
      onLog()?.call(msg);

      if (handlers.containsKey('TestPageChannel')) {
        handlers['TestPageChannel']?.call(args);
      }
    });

    context.registerChannel('Log', (dynamic args) {
      dynamic logContent = args;
      if (args is List && args.isNotEmpty) logContent = args[0];
      if (logContent is String) {
        try {
          logContent = jsonDecode(logContent);
        } catch (_) {}
      }
      debugPrint("JS Log: $logContent");
      onLog()?.call("JS: $logContent");
    });
  }

  @override
  FutureOr<void> dispose() {}

  static const String _quickJsCompatibilityShim = r'''
(function() {
  if (typeof globalThis.window === 'undefined') {
    globalThis.window = globalThis;
  }
  if (typeof globalThis.plugin === 'undefined') {
    globalThis.plugin = {};
  }
  if (typeof globalThis.URLSearchParams === 'undefined') {
    globalThis.URLSearchParams = function(init) {
      this._pairs = [];
      if (init && typeof init === 'object') {
        var keys = Object.keys(init);
        for (var i = 0; i < keys.length; i++) {
          var k = keys[i];
          this._pairs.push([String(k), String(init[k])]);
        }
      }
    };
    globalThis.URLSearchParams.prototype.append = function(k, v) {
      this._pairs.push([String(k), String(v)]);
    };
    globalThis.URLSearchParams.prototype.toString = function() {
      var out = [];
      for (var i = 0; i < this._pairs.length; i++) {
        out.push(encodeURIComponent(this._pairs[i][0]) + '=' + encodeURIComponent(this._pairs[i][1]));
      }
      return out.join('&');
    };
  }
})();
''';
}

class JsExecutionService {
  JsRuntimeCore? _runtimeCore;

  // Callback for UI logging
  Function(String)? onLog;

  // Callback for when JS calls RequestChannel / httpFetch
  Function(dynamic message)? onRequestChannel;

  // DYNAMIC HANDLERS MAP
  final Map<String, Function(dynamic)> _handlers = {};

  JsExecutionService({this.onLog});

  bool get isInitialized => _runtimeCore?.isInitialized ?? false;

  Future<void> init() async {
    final core = JsRuntimeCore();
    core.registerModule(
      ConsoleJsModule(
        onLog: (level, message) {
          debugPrint("JS [$level]: $message");
          onLog?.call("JS: $message");
        },
      ),
    );
    core.registerModule(
      _YourCallRuleBridgeModule(
        onRequestChannel: () => onRequestChannel,
        onLog: () => onLog,
        handlers: _handlers,
      ),
    );
    await core.init();
    _runtimeCore = core;
  }

  /// Executes a JS script
  Future<JsEvalResult> evaluate(String script) async {
    final core = _runtimeCore;
    if (core == null) {
      throw StateError('JsExecutionService has not been initialized.');
    }
    return core.evaluate(script);
  }

  /// Executes an async JS script (supporting Promises)
  Future<JsEvalResult> evaluateAsync(String script) async {
    final core = _runtimeCore;
    if (core == null) {
      throw StateError('JsExecutionService has not been initialized.');
    }
    return core.evaluateAsync(script);
  }

  /// Loads a standardized [PhoneLookupPluginPackage], verifies SHA-256 checksum
  /// when present, evaluates its script, and injects merged runtime configuration.
  Future<JsEvalResult> loadPackage(
    PhoneLookupPluginPackage package, {
    bool verifyChecksum = true,
    Map<String, dynamic>? configOverride,
  }) async {
    final manifest = package.manifest;
    final errors = manifest.validate();
    if (errors.isNotEmpty) {
      throw FormatException(
        'Invalid plugin manifest (${manifest.id}): ${errors.join('; ')}',
      );
    }

    if (verifyChecksum && manifest.checksumSha256.trim().isNotEmpty) {
      final actualSha256 = sha256.convert(utf8.encode(package.scriptContent)).toString();
      if (actualSha256.toLowerCase() != manifest.checksumSha256.trim().toLowerCase()) {
        throw StateError(
          'SHA-256 mismatch for plugin ${manifest.id}: expected ${manifest.checksumSha256}, actual $actualSha256',
        );
      }
    }

    final evalResult = await evaluate(package.scriptContent);
    if (evalResult.isError) {
      return evalResult;
    }

    final mergedConfig = <String, dynamic>{
      ...manifest.config,
      ...package.pluginConfig,
      ...?configOverride,
    };
    if (mergedConfig.isNotEmpty) {
      await injectConfig(manifest.id, mergedConfig);
    }
    return evalResult;
  }

  /// Sends data back to JS by evaluating a script
  /// Example: window.plugin['tellows'].handleResponse(...)
  Future<void> sendNativeResponse(String script) async {
    debugPrint("Sending Native Response to JS: $script");
    await evaluate(script);
  }

  /// Registers a handler for a specific channel
  void registerHandler(String channelName, Function(dynamic) handler) {
    _handlers[channelName] = handler;
  }

  /// Injects configuration into the plugin (e.g. User-Agent)
  Future<void> injectConfig(
    String pluginId,
    Map<String, dynamic> config,
  ) async {
    final configJson = jsonEncode(config);
    final escapedId = jsonEncode(pluginId);
    final script = '''
      (function() {
        var plugins = globalThis.plugin || {};
        var target = plugins[$escapedId];
        if (!target) {
          var keys = Object.keys(plugins);
          if (keys.length === 1) {
            target = plugins[keys[0]];
          }
        }
        if (target) {
          target.config = $configJson;
          console.log('[Native] Injected config for ' + $escapedId);
        } else {
          console.warn('[Native] Plugin ' + $escapedId + ' not found during config injection');
        }
      })();
    ''';
    await evaluate(script);
  }

  void dispose() {
    _runtimeCore?.dispose();
    _runtimeCore = null;
  }
}
