import 'dart:convert';
import 'dart:io';

import 'package:crypto/crypto.dart';
import 'package:flutter/foundation.dart';
import 'package:pyro_phone_lookup_plugin_protocol/pyro_phone_lookup_plugin_protocol.dart';

/// 插件清单格式或结构非法异常
class PhoneLookupManifestException implements Exception {
  const PhoneLookupManifestException(this.message);
  final String message;

  @override
  String toString() => 'PhoneLookupManifestException: $message';
}

/// 插件脚本 SHA-256 校验失败异常
class PhoneLookupChecksumException implements Exception {
  const PhoneLookupChecksumException(this.message);
  final String message;

  @override
  String toString() => 'PhoneLookupChecksumException: $message';
}

/// 标准查号插件目录与旧版单文件 `.js` 加载器 (PhoneLookupPluginLoader)
///
/// 支持两种加载方式：
/// 1. 标准目录：`manifest.json` + 入口脚本（默认 `source.js`）+ SHA-256 完整性校验；
/// 2. 旧版单文件 `.js`：自动提取源码中的 `PLUGIN_CONFIG` 合成标准 [PhoneLookupPluginManifest]。
class PhoneLookupPluginLoader {
  const PhoneLookupPluginLoader();

  /// 计算脚本内容的 SHA-256 十六进制摘要（小写）
  static String computeSha256(String content) {
    return sha256.convert(utf8.encode(content)).toString();
  }

  /// 校验 [scriptContent] 的 SHA-256 是否与 [expectedSha256] 一致（兼容 UTF-8 BOM）
  static bool verifyChecksum(String scriptContent, String expectedSha256) {
    final normalizedExpected = expectedSha256.trim().toLowerCase();
    if (normalizedExpected.isEmpty) {
      return false;
    }
    if (computeSha256(scriptContent).toLowerCase() == normalizedExpected) {
      return true;
    }
    if (!scriptContent.startsWith('\uFEFF') &&
        computeSha256('\uFEFF$scriptContent').toLowerCase() == normalizedExpected) {
      return true;
    }
    return false;
  }

  /// 从标准插件目录加载 `manifest.json` 与入口 `.js`，并执行可选 SHA-256 校验
  Future<PhoneLookupPluginPackage> loadFromDirectory(
    String directoryPath, {
    bool verifyChecksum = true,
    String manifestFileName = 'manifest.json',
  }) async {
    final dir = Directory(directoryPath);
    if (!dir.existsSync()) {
      throw PhoneLookupManifestException('Plugin directory does not exist: $directoryPath');
    }

    final separator = Platform.pathSeparator;
    final manifestFile = File('${dir.path}$separator$manifestFileName');
    if (!manifestFile.existsSync()) {
      throw PhoneLookupManifestException('Missing $manifestFileName in $directoryPath');
    }

    final Map<String, dynamic> manifestMap;
    try {
      final decoded = jsonDecode(await manifestFile.readAsString());
      if (decoded is! Map) {
        throw const FormatException('Manifest root must be a JSON object');
      }
      manifestMap = Map<String, dynamic>.from(decoded);
    } catch (e) {
      throw PhoneLookupManifestException('Invalid JSON in ${manifestFile.path}: $e');
    }

    final PhoneLookupPluginManifest manifest;
    try {
      manifest = PhoneLookupPluginManifest.fromJson(manifestMap);
    } on FormatException catch (e) {
      throw PhoneLookupManifestException(e.message);
    }

    final validationErrors = manifest.validate();
    if (validationErrors.isNotEmpty) {
      throw PhoneLookupManifestException(
        'Invalid manifest (${manifest.id}): ${validationErrors.join('; ')}',
      );
    }

    final entryFile = _resolveSafeEntryFile(dir, manifest.entry);
    if (!entryFile.existsSync()) {
      throw PhoneLookupManifestException(
        'Entry script "${manifest.entry}" not found in $directoryPath',
      );
    }

    final rawBytes = await entryFile.readAsBytes();
    if (verifyChecksum) {
      if (manifest.checksumSha256.trim().isEmpty) {
        throw PhoneLookupChecksumException(
          'Missing checksumSha256 in manifest for plugin "${manifest.id}"',
        );
      }
      final actual = sha256.convert(rawBytes).toString();
      if (actual.toLowerCase() != manifest.checksumSha256.trim().toLowerCase()) {
        throw PhoneLookupChecksumException(
          'SHA-256 mismatch for "${manifest.id}": expected ${manifest.checksumSha256}, actual $actual',
        );
      }
    }

    var scriptContent = utf8.decode(rawBytes);
    if (scriptContent.startsWith('\uFEFF')) {
      scriptContent = scriptContent.substring(1);
    }

    debugPrint('[PhoneLookupPluginLoader] 已加载标准插件目录: ${manifest.id} v${manifest.version}');
    return PhoneLookupPluginPackage(
      manifest: manifest,
      scriptContent: scriptContent,
      sourceDirectory: dir.path,
      pluginConfig: manifest.config,
    );
  }

  /// 从单文件（`manifest.json` 或旧版 `.js`）加载插件包
  Future<PhoneLookupPluginPackage> loadFromFile(
    String filePath, {
    bool verifyChecksum = true,
  }) async {
    final file = File(filePath);
    if (!file.existsSync()) {
      throw PhoneLookupManifestException('Plugin file does not exist: $filePath');
    }

    if (filePath.toLowerCase().endsWith('.json')) {
      return loadFromDirectory(
        file.parent.path,
        verifyChecksum: verifyChecksum,
        manifestFileName: file.uri.pathSegments.last,
      );
    }

    final scriptContent = await file.readAsString();
    final fileName = file.uri.pathSegments.isNotEmpty ? file.uri.pathSegments.last : null;
    return loadFromLegacyScript(scriptContent, fileName: fileName);
  }

  /// 兼容旧版单文件 `.js`：自动提取 `PLUGIN_CONFIG` 并合成标准 [PhoneLookupPluginManifest]
  PhoneLookupPluginPackage loadFromLegacyScript(
    String scriptContent, {
    String? fileName,
    bool computeChecksum = true,
  }) {
    final configBlock = _extractPluginConfigBlock(scriptContent);
    final sha256Hex = computeChecksum ? computeSha256(scriptContent) : '';

    final rawId = _extractStringField(configBlock, 'id');
    final fallbackSlug = _sanitizeFileName(fileName) ?? 'legacy_${sha256Hex.isNotEmpty ? sha256Hex.substring(0, 8) : 'plugin'}';
    final id = (rawId != null && rawId.isNotEmpty) ? rawId : fallbackSlug;

    final rawName = _extractStringField(configBlock, 'name');
    final name = (rawName != null && rawName.isNotEmpty) ? rawName : id;

    final version = _extractStringField(configBlock, 'version') ?? '1.0.0';
    final description = _extractStringField(configBlock, 'description') ?? '';
    final strategy = _extractStringField(configBlock, 'strategy') ?? 'direct';
    final rawCountry = _extractStringField(configBlock, 'countryCode') ??
        _extractStringField(configBlock, 'country_code') ??
        _extractStringField(configBlock, 'country') ??
        'GLOBAL';
    final countryCode = rawCountry.toUpperCase();

    final channels = _detectChannels(scriptContent);
    final requiresApiKey = _detectRequiresApiKey(configBlock, scriptContent);
    final extractedConfig = _extractInnerConfigMap(configBlock);

    final manifest = PhoneLookupPluginManifest(
      schemaVersion: '1.0.0',
      id: id,
      name: name,
      version: version,
      protocol: 'phone_lookup_js',
      contentType: 'phone_lookup',
      entry: fileName ?? 'source.js',
      countryCode: countryCode,
      supportedCountries: <String>[countryCode],
      strategy: strategy,
      channels: channels,
      requiresApiKey: requiresApiKey,
      checksumSha256: sha256Hex,
      description: description,
      isEnabled: true,
      originalFile: fileName,
      config: extractedConfig,
    );

    debugPrint('[PhoneLookupPluginLoader] 兼容合成旧版插件清单: ${manifest.id} v${manifest.version} (strategy: ${manifest.strategy})');
    return PhoneLookupPluginPackage(
      manifest: manifest,
      scriptContent: scriptContent,
      pluginConfig: extractedConfig,
    );
  }

  File _resolveSafeEntryFile(Directory rootDir, String entry) {
    final normalizedEntry = entry.trim();
    if (normalizedEntry.isEmpty ||
        normalizedEntry.contains('..') ||
        normalizedEntry.startsWith('/') ||
        normalizedEntry.startsWith(r'\')) {
      throw PhoneLookupManifestException('Unsafe plugin entry path: $entry');
    }
    final rootCanonical = rootDir.absolute.uri.normalizePath();
    final target = File('${rootDir.path}${Platform.pathSeparator}$normalizedEntry');
    final targetCanonical = target.absolute.uri.normalizePath();
    if (!targetCanonical.path.startsWith(rootCanonical.path)) {
      throw PhoneLookupManifestException('Plugin entry escapes plugin directory: $entry');
    }
    return target;
  }

  String _extractPluginConfigBlock(String scriptContent) {
    final match = RegExp(
      r'(?:const|let|var)\s+PLUGIN_CONFIG\s*=\s*\{',
      multiLine: true,
    ).firstMatch(scriptContent);
    if (match == null) {
      return '';
    }
    final startBrace = scriptContent.indexOf('{', match.start);
    if (startBrace < 0) return '';

    var depth = 0;
    var inSingleQuote = false;
    var inDoubleQuote = false;
    var inBacktick = false;
    var escaped = false;

    for (var i = startBrace; i < scriptContent.length; i++) {
      final ch = scriptContent[i];
      if (escaped) {
        escaped = false;
        continue;
      }
      if (ch == r'\') {
        escaped = true;
        continue;
      }
      if (!inDoubleQuote && !inBacktick && ch == "'") {
        inSingleQuote = !inSingleQuote;
        continue;
      }
      if (!inSingleQuote && !inBacktick && ch == '"') {
        inDoubleQuote = !inDoubleQuote;
        continue;
      }
      if (!inSingleQuote && !inDoubleQuote && ch == '`') {
        inBacktick = !inBacktick;
        continue;
      }
      if (inSingleQuote || inDoubleQuote || inBacktick) {
        continue;
      }
      if (ch == '{') {
        depth++;
      } else if (ch == '}') {
        depth--;
        if (depth == 0) {
          return scriptContent.substring(startBrace, i + 1);
        }
      }
    }
    return '';
  }

  String? _extractStringField(String source, String key) {
    if (source.isEmpty) return null;
    final m1 = RegExp("\\b$key\\s*:\\s*'((?:\\\\'|[^'])*)'").firstMatch(source);
    if (m1 != null) {
      return m1.group(1)?.replaceAll(r"\'", "'").trim();
    }
    final m2 = RegExp('\\b$key\\s*:\\s*"((?:\\\\"|[^"])*)"').firstMatch(source);
    if (m2 != null) {
      return m2.group(1)?.replaceAll(r'\"', '"').trim();
    }
    return null;
  }

  Map<String, dynamic> _extractInnerConfigMap(String configBlock) {
    if (configBlock.isEmpty) return const {};
    final configMatch = RegExp(r'\bconfig\s*:\s*\{([^}]*)\}').firstMatch(configBlock);
    if (configMatch == null) return const {};
    final body = configMatch.group(1) ?? '';
    final result = <String, dynamic>{};
    final entryRegex = RegExp('''([a-zA-Z0-9_]+)\\s*:\\s*(?:'([^']*)'|"([^"]*)")''');
    for (final m in entryRegex.allMatches(body)) {
      final key = m.group(1);
      final value = m.group(2) ?? m.group(3);
      if (key != null && value != null) {
        result[key] = value;
      }
    }
    return Map<String, dynamic>.unmodifiable(result);
  }

  List<String> _detectChannels(String scriptContent) {
    const knownChannels = <String>[
      'httpFetch',
      'RequestChannel',
      'PluginResultChannel',
      'TestPageChannel',
      'Log',
    ];
    final found = <String>[];
    for (final channel in knownChannels) {
      if (scriptContent.contains("'$channel'") || scriptContent.contains('"$channel"')) {
        found.add(channel);
      }
    }
    if (found.isEmpty) {
      return const ['httpFetch', 'PluginResultChannel', 'TestPageChannel', 'Log'];
    }
    return List<String>.unmodifiable(found);
  }

  bool _detectRequiresApiKey(String configBlock, String scriptContent) {
    final target = configBlock.isNotEmpty ? configBlock : scriptContent;
    final hasKeySetting = RegExp(
      r'''key\s*:\s*['"](?:api_?key|auth_?token|token)['"]''',
      caseSensitive: false,
    ).hasMatch(target);
    if (!hasKeySetting) return false;
    final requiredTrue = RegExp(r'required\s*:\s*true').hasMatch(target);
    return requiredTrue;
  }

  String? _sanitizeFileName(String? fileName) {
    if (fileName == null || fileName.trim().isEmpty) return null;
    var base = fileName.trim();
    if (base.toLowerCase().endsWith('.js')) {
      base = base.substring(0, base.length - 3);
    }
    final sanitized = base
        .replaceAll(RegExp(r'[^a-zA-Z0-9_]+'), '_')
        .replaceAll(RegExp(r'^_+|_+$'), '');
    return sanitized.isEmpty ? null : sanitized;
  }
}
