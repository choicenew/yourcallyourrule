import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:pyro_js_plugin_core/pyro_js_plugin_core.dart';
import 'package:pyro_phone_lookup_plugin_protocol/pyro_phone_lookup_plugin_protocol.dart';

import 'phone_lookup_js_module.dart';
import 'phone_lookup_plugin_loader.dart';

/// 查号插件发起的 HTTP 请求描述符
@immutable
class PhoneLookupHttpRequest {
  const PhoneLookupHttpRequest({
    required this.url,
    this.method = 'GET',
    this.headers = const {},
    this.body,
    this.pluginId,
    this.requestId,
    this.strategy = 'direct',
    this.successMarker,
    this.rawPayload = const {},
  });

  final String url;
  final String method;
  final Map<String, String> headers;
  final dynamic body;
  final String? pluginId;
  final String? requestId;
  final String strategy;
  final String? successMarker;
  final Map<String, dynamic> rawPayload;

  factory PhoneLookupHttpRequest.fromMap(Map<String, dynamic> map) {
    final headersMap = <String, String>{};
    final rawHeaders = map['headers'];
    if (rawHeaders is Map) {
      rawHeaders.forEach((k, v) {
        if (v != null) {
          headersMap[k.toString()] = v.toString();
        }
      });
    }
    return PhoneLookupHttpRequest(
      url: map['url']?.toString() ?? '',
      method: (map['method']?.toString() ?? 'GET').toUpperCase(),
      headers: Map<String, String>.unmodifiable(headersMap),
      body: map['body'],
      pluginId: map['pluginId']?.toString(),
      requestId: (map['phoneRequestId'] ?? map['requestId'] ?? map['externalRequestId'])?.toString(),
      strategy: map['strategy']?.toString() ?? 'direct',
      successMarker: map['successMarker']?.toString(),
      rawPayload: Map<String, dynamic>.unmodifiable(map),
    );
  }
}

/// 宿主返回给查号插件的 HTTP 响应对象
@immutable
class PhoneLookupHttpResponse {
  const PhoneLookupHttpResponse({
    this.statusCode = 200,
    this.body = '',
    this.headers = const {},
    this.success = true,
    this.error,
  });

  final int statusCode;
  final String body;
  final Map<String, dynamic> headers;
  final bool success;
  final String? error;
}

/// 宿主网络请求回调签名（彻底解耦具体 HTTP 客户端实现）
typedef PhoneLookupHttpFetcher = Future<PhoneLookupHttpResponse> Function(
  PhoneLookupHttpRequest request,
);

/// 单次查号插件执行的完整明细结果
@immutable
class PhoneLookupExecutionResult {
  const PhoneLookupExecutionResult({
    required this.manifest,
    required this.resolvedPluginId,
    this.data,
    this.rawResult,
    this.logs = const [],
    this.testPageEvents = const [],
    this.httpRequests = const [],
  });

  final PhoneLookupPluginManifest manifest;
  final String resolvedPluginId;
  final PluginSourceData? data;
  final Map<String, dynamic>? rawResult;
  final List<String> logs;
  final List<Map<String, dynamic>> testPageEvents;
  final List<PhoneLookupHttpRequest> httpRequests;
}

/// 基于 `pyro_js_plugin_core` ([JsRuntimeCore] + [PhoneLookupJsModule]) 的查号插件驱动实现
///
/// - 每次执行创建独立隔离的 [JsRuntimeCore] 沙盒并在 `finally` 中彻底释放；
/// - 支持标准目录（`manifest.json` + `source.js` + SHA-256 校验）；
/// - 100% 兼容旧版单文件 `.js`（通过 [PhoneLookupPluginLoader.loadFromLegacyScript] 自动合成清单）。
class JsPhoneLookupPluginDriver implements ManifestPhoneLookupPluginDriver {
  JsPhoneLookupPluginDriver({
    PhoneLookupHttpFetcher? httpFetcher,
    JsRuntimeCore Function()? runtimeFactory,
    List<JsBridgeModule> extraModules = const [],
    void Function(String message)? onLog,
    Duration timeout = const Duration(seconds: 15),
    bool verifyChecksumByDefault = true,
    PhoneLookupPluginLoader loader = const PhoneLookupPluginLoader(),
  })  : _httpFetcher = httpFetcher,
        _runtimeFactory = runtimeFactory,
        _extraModules = List<JsBridgeModule>.unmodifiable(extraModules),
        _onLog = onLog,
        _timeout = timeout,
        _verifyChecksumByDefault = verifyChecksumByDefault,
        _loader = loader;

  final PhoneLookupHttpFetcher? _httpFetcher;
  final JsRuntimeCore Function()? _runtimeFactory;
  final List<JsBridgeModule> _extraModules;
  final void Function(String message)? _onLog;
  final Duration _timeout;
  final bool _verifyChecksumByDefault;
  final PhoneLookupPluginLoader _loader;

  int _activeRuntimeCount = 0;

  /// 当前活跃（未释放）的 QuickJS 运行时实例数量，用于隔离释放观测与测试断言
  int get activeRuntimeCount => _activeRuntimeCount;

  PhoneLookupPluginLoader get loader => _loader;

  @override
  Future<PluginSourceData?> executePluginScript(
    String scriptContent,
    String phoneNumber,
  ) async {
    final package = _loader.loadFromLegacyScript(scriptContent);
    return executePluginPackage(
      package,
      phoneNumber,
      verifyChecksum: false,
    );
  }

  @override
  Future<PluginSourceData?> executePluginPackage(
    PhoneLookupPluginPackage package,
    String phoneNumber, {
    String? nationalNumber,
    String? e164Number,
    Map<String, dynamic>? configOverride,
    bool verifyChecksum = true,
  }) async {
    final detailed = await executePluginPackageDetailed(
      package,
      phoneNumber,
      nationalNumber: nationalNumber,
      e164Number: e164Number,
      configOverride: configOverride,
      verifyChecksum: verifyChecksum,
    );
    return detailed.data;
  }

  @override
  Future<PluginSourceData?> executePluginDirectory(
    String directoryPath,
    String phoneNumber, {
    String? nationalNumber,
    String? e164Number,
    Map<String, dynamic>? configOverride,
    bool verifyChecksum = true,
  }) async {
    final package = await _loader.loadFromDirectory(
      directoryPath,
      verifyChecksum: verifyChecksum,
    );
    return executePluginPackage(
      package,
      phoneNumber,
      nationalNumber: nationalNumber,
      e164Number: e164Number,
      configOverride: configOverride,
      verifyChecksum: verifyChecksum,
    );
  }

  /// 执行标准插件包并返回含通道事件、日志与 HTTP 请求明细的完整结果
  Future<PhoneLookupExecutionResult> executePluginPackageDetailed(
    PhoneLookupPluginPackage package,
    String phoneNumber, {
    String? nationalNumber,
    String? e164Number,
    Map<String, dynamic>? configOverride,
    bool? verifyChecksum,
  }) async {
    final manifest = package.manifest;
    final errors = manifest.validate();
    if (errors.isNotEmpty) {
      throw PhoneLookupManifestException(
        'Invalid manifest (${manifest.id}): ${errors.join('; ')}',
      );
    }

    final shouldVerify = verifyChecksum ?? _verifyChecksumByDefault;
    if (shouldVerify && manifest.checksumSha256.trim().isNotEmpty) {
      if (!PhoneLookupPluginLoader.verifyChecksum(
        package.scriptContent,
        manifest.checksumSha256,
      )) {
        throw PhoneLookupChecksumException(
          'SHA-256 checksum verification failed for plugin "${manifest.id}"',
        );
      }
    }

    final logs = <String>[];
    final testPageEvents = <Map<String, dynamic>>[];
    final httpRequests = <PhoneLookupHttpRequest>[];
    final resultCompleter = Completer<Map<String, dynamic>?>();
    final pendingHttpFutures = <Future<void>>[];

    final runtime = _runtimeFactory?.call() ?? JsRuntimeCore();
    _activeRuntimeCount++;
    var runtimeDisposed = false;
    var resolvedPluginId = manifest.id;

    try {
      runtime.registerModule(
        ConsoleJsModule(
          onLog: (level, message) {
            final formatted = '[$level] $message';
            logs.add(formatted);
            _onLog?.call(formatted);
          },
        ),
      );

      runtime.registerModule(
        PhoneLookupJsModule(
          onLog: (message) {
            logs.add(message);
            _onLog?.call(message);
          },
          onTestPageEvent: (event) {
            testPageEvents.add(event);
          },
          onPluginResult: (result) {
            if (!resultCompleter.isCompleted) {
              resultCompleter.complete(result);
            }
          },
          onHttpFetch: (rawRequest) {
            final req = PhoneLookupHttpRequest.fromMap(rawRequest);
            httpRequests.add(req);

            final reqFuture = Future<void>(() async {
              PhoneLookupHttpResponse resp;
              if (_httpFetcher != null) {
                try {
                  resp = await _httpFetcher(req);
                } catch (e) {
                  resp = PhoneLookupHttpResponse(
                    statusCode: 500,
                    success: false,
                    error: e.toString(),
                  );
                }
              } else {
                resp = const PhoneLookupHttpResponse(
                  statusCode: 503,
                  success: false,
                  error: 'No PhoneLookupHttpFetcher configured',
                );
              }

              if (runtimeDisposed || !runtime.isInitialized) {
                return;
              }

              final targetPluginId = req.pluginId != null && req.pluginId!.isNotEmpty
                  ? req.pluginId!
                  : resolvedPluginId;
              final reqId = req.requestId ?? '';

              final responsePayload = <String, dynamic>{
                'success': resp.success,
                'status': resp.statusCode,
                'responseText': resp.body,
                'headers': resp.headers,
                'requestId': reqId,
                'phoneRequestId': reqId,
                'externalRequestId': reqId,
                'phoneNumber': phoneNumber,
                if (resp.error != null) 'error': resp.error,
              };

              final callbackScript = '''
                if (globalThis.plugin && globalThis.plugin[${jsonEncode(targetPluginId)}] && typeof globalThis.plugin[${jsonEncode(targetPluginId)}].handleResponse === 'function') {
                  globalThis.plugin[${jsonEncode(targetPluginId)}].handleResponse(${jsonEncode(responsePayload)});
                }
              ''';
              final cbEval = runtime.evaluate(callbackScript);
              if (cbEval.isError) {
                debugPrint('[JsPhoneLookupPluginDriver] handleResponse error: ${cbEval.stringResult}');
              }
            });
            pendingHttpFutures.add(reqFuture);
            return null;
          },
        ),
      );

      for (final extra in _extraModules) {
        runtime.registerModule(extra);
      }

      await runtime.init();

      final loadResult = runtime.evaluate(package.scriptContent);
      if (loadResult.isError) {
        throw StateError('Failed to evaluate plugin "${manifest.id}": ${loadResult.stringResult}');
      }

      resolvedPluginId = _resolveRegisteredPluginId(runtime, manifest.id);

      final mergedConfig = <String, dynamic>{
        ...manifest.config,
        ...package.pluginConfig,
        ...?configOverride,
      };
      if (mergedConfig.isNotEmpty) {
        final configJs = '''
          if (globalThis.plugin && globalThis.plugin[${jsonEncode(resolvedPluginId)}]) {
            globalThis.plugin[${jsonEncode(resolvedPluginId)}].config = ${jsonEncode(mergedConfig)};
          }
        ''';
        runtime.evaluate(configJs);
      }

      final requestId = 'req_${DateTime.now().microsecondsSinceEpoch}';
      final invokeJs = '''
        (function() {
          var plugins = globalThis.plugin || {};
          var p = plugins[${jsonEncode(resolvedPluginId)}];
          if (!p || typeof p.generateOutput !== 'function') {
            return JSON.stringify({ ok: false, error: 'generateOutput not found for ${manifest.id}' });
          }
          p.generateOutput(
            ${jsonEncode(phoneNumber)},
            ${jsonEncode(nationalNumber ?? phoneNumber)},
            ${jsonEncode(e164Number ?? phoneNumber)},
            ${jsonEncode(requestId)}
          );
          return JSON.stringify({ ok: true });
        })();
      ''';

      final invokeResult = runtime.evaluate(invokeJs);
      if (invokeResult.isError) {
        throw StateError('generateOutput failed for "$resolvedPluginId": ${invokeResult.stringResult}');
      }

      final rawResult = await resultCompleter.future.timeout(
        _timeout,
        onTimeout: () => null,
      );

      if (pendingHttpFutures.isNotEmpty) {
        await Future.wait(pendingHttpFutures).timeout(
          const Duration(seconds: 1),
          onTimeout: () => const <void>[],
        );
      }

      final data = rawResult != null ? _mapResultToPluginSourceData(rawResult, phoneNumber) : null;

      return PhoneLookupExecutionResult(
        manifest: manifest,
        resolvedPluginId: resolvedPluginId,
        data: data,
        rawResult: rawResult,
        logs: List<String>.unmodifiable(logs),
        testPageEvents: List<Map<String, dynamic>>.unmodifiable(testPageEvents),
        httpRequests: List<PhoneLookupHttpRequest>.unmodifiable(httpRequests),
      );
    } finally {
      runtimeDisposed = true;
      await runtime.dispose();
      _activeRuntimeCount--;
    }
  }

  String _resolveRegisteredPluginId(JsRuntimeCore runtime, String preferredId) {
    final probe = runtime.evaluate('''
      (function() {
        var plugins = globalThis.plugin || {};
        if (plugins[${jsonEncode(preferredId)}]) {
          return ${jsonEncode(preferredId)};
        }
        var keys = Object.keys(plugins);
        return keys.length > 0 ? keys[0] : '';
      })();
    ''');
    if (probe.isError) {
      return preferredId;
    }
    var raw = probe.stringResult.trim();
    if (raw.startsWith('"') && raw.endsWith('"') && raw.length >= 2) {
      try {
        final decoded = jsonDecode(raw);
        if (decoded is String && decoded.isNotEmpty) {
          return decoded;
        }
      } catch (_) {}
    }
    if (raw.isNotEmpty && raw != 'null' && raw != 'undefined') {
      return raw;
    }
    return preferredId;
  }

  PluginSourceData? _mapResultToPluginSourceData(
    Map<String, dynamic> raw,
    String fallbackPhoneNumber,
  ) {
    final success = raw['success'] == true;
    final name = _nonEmpty(raw['name']);
    final sourceLabel = _nonEmpty(raw['sourceLabel']);
    final predefinedLabel = _nonEmpty(raw['predefinedLabel']);
    final province = _nonEmpty(raw['province']);
    final city = _nonEmpty(raw['city']);
    final carrier = _nonEmpty(raw['carrier']);
    final avatar = _nonEmpty(raw['avatar']);
    final count = _parseInt(raw['count']);
    final actionName = _nonEmpty(raw['action'] ?? raw['actionName']) ?? 'none';

    final hasPayload = name != null ||
        sourceLabel != null ||
        predefinedLabel != null ||
        province != null ||
        city != null ||
        carrier != null ||
        (count != null && count > 0);

    if (!success && !hasPayload) {
      return null;
    }

    return PluginSourceData(
      phoneNumber: _nonEmpty(raw['phoneNumber']) ?? fallbackPhoneNumber,
      name: name,
      sourceLabel: sourceLabel,
      predefinedLabel: predefinedLabel,
      avatar: avatar,
      count: count,
      province: province,
      city: city,
      carrier: carrier,
      actionName: actionName,
    );
  }

  String? _nonEmpty(dynamic value) {
    if (value == null) return null;
    final str = value.toString().trim();
    return str.isEmpty ? null : str;
  }

  int? _parseInt(dynamic value) {
    if (value == null) return null;
    if (value is int) return value;
    if (value is num) return value.toInt();
    return int.tryParse(value.toString().trim());
  }
}
