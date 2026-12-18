import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:pyro_js_plugin_core/pyro_js_plugin_core.dart';

/// 查号 JS 插件标准化桥接模组 (PhoneLookupJsModule)
///
/// 基于 `pyro_js_plugin_core` 的 [JsBridgeModule] 规范，统一封装查号插件生态的四大通信通道：
/// - `httpFetch`（并兼容旧版 `RequestChannel` 别名）
/// - `PluginResultChannel`
/// - `TestPageChannel`
/// - `Log`
class PhoneLookupJsModule extends JsBridgeModule {
  PhoneLookupJsModule({
    this.onHttpFetch,
    this.onPluginResult,
    this.onTestPageEvent,
    this.onLog,
    this.enableLegacyRequestChannelAlias = true,
    this.injectCompatibilityShims = true,
  });

  final FutureOr<dynamic> Function(Map<String, dynamic> request)? onHttpFetch;
  final FutureOr<void> Function(Map<String, dynamic> result)? onPluginResult;
  final FutureOr<void> Function(Map<String, dynamic> event)? onTestPageEvent;
  final void Function(String message)? onLog;

  /// 是否同时将旧版 API 插件使用的 `RequestChannel` 转发到 `httpFetch` 处理器
  final bool enableLegacyRequestChannelAlias;

  /// 是否在安装阶段向 QuickJS 注入轻量浏览器全局兼容垫片 (`window`、`plugin`、`URLSearchParams`、`atob`/`btoa`)
  final bool injectCompatibilityShims;

  @override
  String get moduleId => 'pyro_phone_lookup_js_module';

  @override
  FutureOr<void> install(JsModuleContext context) {
    if (injectCompatibilityShims) {
      context.injectScript(_quickJsCompatibilityShim);
    }

    FutureOr<dynamic> handleHttpRequest(dynamic args) async {
      final payload = normalizePayload(args);
      debugPrint('[PhoneLookupJsModule] httpFetch -> ${payload['method'] ?? 'GET'} ${payload['url'] ?? ''}');
      if (onHttpFetch != null) {
        return await onHttpFetch!(payload);
      }
      return null;
    }

    context.registerChannel('httpFetch', handleHttpRequest);
    if (enableLegacyRequestChannelAlias) {
      context.registerChannel('RequestChannel', handleHttpRequest);
    }

    context.registerChannel('PluginResultChannel', (dynamic args) async {
      final payload = normalizePayload(args);
      debugPrint('[PhoneLookupJsModule] PluginResultChannel <- ${payload['pluginId'] ?? payload['source'] ?? 'plugin'}');
      await onPluginResult?.call(payload);
      return <String, dynamic>{'ok': true};
    });

    context.registerChannel('TestPageChannel', (dynamic args) async {
      final payload = normalizePayload(args);
      debugPrint('[PhoneLookupJsModule] TestPageChannel <- ${payload['type'] ?? 'event'}');
      await onTestPageEvent?.call(payload);
      return <String, dynamic>{'ok': true};
    });

    context.registerChannel('Log', (dynamic args) {
      final message = normalizeLogMessage(args);
      debugPrint('[PhoneLookupJS] $message');
      onLog?.call(message);
    });
  }

  @override
  FutureOr<void> dispose() {}

  /// 将 `flutter_js` `sendMessage` 传入的动态参数统一解包为强类型 `Map<String, dynamic>`
  static Map<String, dynamic> normalizePayload(dynamic args) {
    dynamic current = args;
    if (current is List && current.length == 1) {
      current = current.first;
    }
    if (current is String) {
      final trimmed = current.trim();
      if (trimmed.isNotEmpty) {
        try {
          final decoded = jsonDecode(trimmed);
          if (decoded is Map) {
            return Map<String, dynamic>.from(decoded);
          }
          return <String, dynamic>{'raw': decoded};
        } catch (_) {
          return <String, dynamic>{'raw': current};
        }
      }
      return <String, dynamic>{};
    }
    if (current is Map) {
      return Map<String, dynamic>.from(current);
    }
    if (current == null) {
      return <String, dynamic>{};
    }
    return <String, dynamic>{'raw': current};
  }

  /// 将 `Log` 通道的动态参数规范化为可读字符串
  static String normalizeLogMessage(dynamic args) {
    dynamic current = args;
    if (current is List && current.length == 1) {
      current = current.first;
    }
    if (current is String) {
      try {
        final decoded = jsonDecode(current);
        return decoded?.toString() ?? current;
      } catch (_) {
        return current;
      }
    }
    return current?.toString() ?? '';
  }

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
  if (typeof globalThis.atob === 'undefined') {
    var _b64 = 'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/=';
    globalThis.atob = function(input) {
      var str = String(input).replace(/=+$/, '');
      var output = '';
      for (var bc = 0, bs = 0, buffer, idx = 0; (buffer = str.charAt(idx++)); ~buffer && (bs = bc % 4 ? bs * 64 + buffer : buffer, bc++ % 4) ? output += String.fromCharCode(255 & bs >> (-2 * bc & 6)) : 0) {
        buffer = _b64.indexOf(buffer);
      }
      return output;
    };
  }
  if (typeof globalThis.btoa === 'undefined') {
    var _b64enc = 'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/=';
    globalThis.btoa = function(input) {
      var str = String(input);
      var output = '';
      for (var block = 0, charCode, idx = 0, map = _b64enc; str.charAt(idx | 0) || (map = '=', idx % 1); output += map.charAt(63 & block >> 8 - idx % 1 * 8)) {
        charCode = str.charCodeAt(idx += 3 / 4);
        block = block << 8 | charCode;
      }
      return output;
    };
  }
})();
''';
}
