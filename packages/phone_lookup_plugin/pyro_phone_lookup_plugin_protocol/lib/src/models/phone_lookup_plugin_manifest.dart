import 'package:flutter/foundation.dart';

/// 标准电话查号插件清单强类型实体 (PhoneLookupPluginManifest)
///
/// 对齐 `plugins_standard/*/manifest.json` 标准规范，支持 `fromJson` / `toJson`、
/// 不可变值语义与完整结构校验，零硬编码业务规则。
@immutable
class PhoneLookupPluginManifest {
  const PhoneLookupPluginManifest({
    this.schemaVersion = '1.0.0',
    required this.id,
    required this.name,
    this.version = '1.0.0',
    this.protocol = 'phone_lookup_js',
    this.contentType = 'phone_lookup',
    this.entry = 'source.js',
    this.countryCode = 'GLOBAL',
    this.supportedCountries = const ['GLOBAL'],
    this.strategy = 'direct',
    this.channels = const [
      'httpFetch',
      'PluginResultChannel',
      'TestPageChannel',
      'Log',
    ],
    this.requiresApiKey = false,
    this.checksumSha256 = '',
    this.description = '',
    this.isEnabled = true,
    this.originalFile,
    this.config = const {},
    this.settings = const [],
  });

  final String schemaVersion;
  final String id;
  final String name;
  final String version;
  final String protocol;
  final String contentType;
  final String entry;
  final String countryCode;
  final List<String> supportedCountries;
  final String strategy;
  final List<String> channels;
  final bool requiresApiKey;
  final String checksumSha256;
  final String description;
  final bool isEnabled;
  final String? originalFile;
  final Map<String, dynamic> config;
  final List<Map<String, dynamic>> settings;

  factory PhoneLookupPluginManifest.fromJson(Map<String, dynamic> json) {
    final id = _readString(json, const ['id', 'source_id', 'pluginId']);
    final name = _readString(json, const ['name']);
    if (id.isEmpty) {
      throw const FormatException('Manifest missing required field: id');
    }
    if (name.isEmpty) {
      throw const FormatException('Manifest missing required field: name');
    }

    final countryCode = _readString(
      json,
      const ['countryCode', 'country_code'],
      fallback: 'GLOBAL',
    );
    final rawSupported = json['supportedCountries'] ?? json['supported_countries'];
    final supportedCountries = rawSupported is List
        ? List<String>.unmodifiable(
            rawSupported.map((e) => e.toString().trim()).where((e) => e.isNotEmpty),
          )
        : List<String>.unmodifiable(<String>[countryCode]);

    final rawChannels = json['channels'];
    final channels = rawChannels is List
        ? List<String>.unmodifiable(
            rawChannels.map((e) => e.toString().trim()).where((e) => e.isNotEmpty),
          )
        : const <String>[
            'httpFetch',
            'PluginResultChannel',
            'TestPageChannel',
            'Log',
          ];

    final rawConfig = json['config'];
    final config = rawConfig is Map
        ? Map<String, dynamic>.unmodifiable(Map<String, dynamic>.from(rawConfig))
        : const <String, dynamic>{};

    final rawSettings = json['settings'];
    final settings = rawSettings is List
        ? List<Map<String, dynamic>>.unmodifiable(
            rawSettings
                .whereType<Map>()
                .map((e) => Map<String, dynamic>.unmodifiable(Map<String, dynamic>.from(e))),
          )
        : const <Map<String, dynamic>>[];

    final originalFileRaw = json['originalFile'] ?? json['original_file'];
    final originalFile = originalFileRaw == null || originalFileRaw.toString().trim().isEmpty
        ? null
        : originalFileRaw.toString().trim();

    return PhoneLookupPluginManifest(
      schemaVersion: _readString(
        json,
        const ['schemaVersion', 'schema_version'],
        fallback: '1.0.0',
      ),
      id: id,
      name: name,
      version: _readString(json, const ['version'], fallback: '1.0.0'),
      protocol: _readString(json, const ['protocol'], fallback: 'phone_lookup_js'),
      contentType: _readString(
        json,
        const ['contentType', 'content_type'],
        fallback: 'phone_lookup',
      ),
      entry: _readString(json, const ['entry'], fallback: 'source.js'),
      countryCode: countryCode,
      supportedCountries: supportedCountries.isEmpty ? <String>[countryCode] : supportedCountries,
      strategy: _readString(json, const ['strategy'], fallback: 'direct'),
      channels: channels,
      requiresApiKey: _readBool(
        json,
        const ['requiresApiKey', 'requires_api_key'],
        fallback: false,
      ),
      checksumSha256: _readString(
        json,
        const ['checksumSha256', 'checksum_sha256'],
        fallback: '',
      ),
      description: _readString(json, const ['description'], fallback: ''),
      isEnabled: _readBool(
        json,
        const ['isEnabled', 'is_enabled'],
        fallback: true,
      ),
      originalFile: originalFile,
      config: config,
      settings: settings,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'schemaVersion': schemaVersion,
      'id': id,
      'name': name,
      'version': version,
      'protocol': protocol,
      'contentType': contentType,
      'entry': entry,
      'countryCode': countryCode,
      'supportedCountries': supportedCountries,
      'strategy': strategy,
      'channels': channels,
      'requiresApiKey': requiresApiKey,
      'checksumSha256': checksumSha256,
      'description': description,
      'isEnabled': isEnabled,
      if (originalFile != null) 'originalFile': originalFile,
      if (config.isNotEmpty) 'config': config,
      if (settings.isNotEmpty) 'settings': settings,
    };
  }

  /// 校验清单核心字段合法性，返回错误信息列表（为空代表合法）。
  List<String> validate() {
    final errors = <String>[];
    if (schemaVersion.trim().isEmpty) {
      errors.add('schemaVersion must not be empty');
    }
    if (id.trim().isEmpty) {
      errors.add('id must not be empty');
    }
    if (name.trim().isEmpty) {
      errors.add('name must not be empty');
    }
    if (version.trim().isEmpty) {
      errors.add('version must not be empty');
    }
    if (protocol != 'phone_lookup_js' && protocol != 'js') {
      errors.add('unsupported protocol: $protocol');
    }
    if (contentType != 'phone_lookup') {
      errors.add('unsupported contentType: $contentType');
    }
    final trimmedEntry = entry.trim();
    if (trimmedEntry.isEmpty) {
      errors.add('entry must not be empty');
    } else if (trimmedEntry.contains('..') ||
        trimmedEntry.startsWith('/') ||
        trimmedEntry.startsWith(r'\')) {
      errors.add('entry must be a safe relative file path: $entry');
    }
    if (strategy.trim().isEmpty) {
      errors.add('strategy must not be empty');
    }
    if (checksumSha256.isNotEmpty &&
        !RegExp(r'^[a-fA-F0-9]{64}$').hasMatch(checksumSha256)) {
      errors.add('checksumSha256 must be a valid 64-character hex SHA-256 digest');
    }
    return errors;
  }

  bool get isValid => validate().isEmpty;

  PhoneLookupPluginManifest copyWith({
    String? schemaVersion,
    String? id,
    String? name,
    String? version,
    String? protocol,
    String? contentType,
    String? entry,
    String? countryCode,
    List<String>? supportedCountries,
    String? strategy,
    List<String>? channels,
    bool? requiresApiKey,
    String? checksumSha256,
    String? description,
    bool? isEnabled,
    String? originalFile,
    Map<String, dynamic>? config,
    List<Map<String, dynamic>>? settings,
  }) {
    return PhoneLookupPluginManifest(
      schemaVersion: schemaVersion ?? this.schemaVersion,
      id: id ?? this.id,
      name: name ?? this.name,
      version: version ?? this.version,
      protocol: protocol ?? this.protocol,
      contentType: contentType ?? this.contentType,
      entry: entry ?? this.entry,
      countryCode: countryCode ?? this.countryCode,
      supportedCountries: supportedCountries ?? this.supportedCountries,
      strategy: strategy ?? this.strategy,
      channels: channels ?? this.channels,
      requiresApiKey: requiresApiKey ?? this.requiresApiKey,
      checksumSha256: checksumSha256 ?? this.checksumSha256,
      description: description ?? this.description,
      isEnabled: isEnabled ?? this.isEnabled,
      originalFile: originalFile ?? this.originalFile,
      config: config ?? this.config,
      settings: settings ?? this.settings,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is PhoneLookupPluginManifest &&
        other.schemaVersion == schemaVersion &&
        other.id == id &&
        other.name == name &&
        other.version == version &&
        other.protocol == protocol &&
        other.contentType == contentType &&
        other.entry == entry &&
        other.countryCode == countryCode &&
        listEquals(other.supportedCountries, supportedCountries) &&
        other.strategy == strategy &&
        listEquals(other.channels, channels) &&
        other.requiresApiKey == requiresApiKey &&
        other.checksumSha256 == checksumSha256 &&
        other.description == description &&
        other.isEnabled == isEnabled &&
        other.originalFile == originalFile &&
        mapEquals(other.config, config) &&
        _settingsEquals(other.settings, settings);
  }

  @override
  int get hashCode => Object.hash(
        schemaVersion,
        id,
        name,
        version,
        protocol,
        contentType,
        entry,
        countryCode,
        Object.hashAll(supportedCountries),
        strategy,
        Object.hashAll(channels),
        requiresApiKey,
        checksumSha256,
        description,
        isEnabled,
        originalFile,
        Object.hashAll(config.entries.map((e) => Object.hash(e.key, e.value))),
        settings.length,
      );

  @override
  String toString() {
    return 'PhoneLookupPluginManifest(id: $id, name: $name, version: $version, protocol: $protocol, strategy: $strategy, countryCode: $countryCode, isEnabled: $isEnabled)';
  }

  static String _readString(
    Map<String, dynamic> json,
    List<String> keys, {
    String fallback = '',
  }) {
    for (final key in keys) {
      final value = json[key];
      if (value != null) {
        final str = value.toString().trim();
        if (str.isNotEmpty) return str;
      }
    }
    return fallback;
  }

  static bool _readBool(
    Map<String, dynamic> json,
    List<String> keys, {
    required bool fallback,
  }) {
    for (final key in keys) {
      final value = json[key];
      if (value is bool) return value;
      if (value is String) {
        final lower = value.trim().toLowerCase();
        if (lower == 'true') return true;
        if (lower == 'false') return false;
      }
    }
    return fallback;
  }

  static bool _settingsEquals(
    List<Map<String, dynamic>> a,
    List<Map<String, dynamic>> b,
  ) {
    if (a.length != b.length) return false;
    for (var i = 0; i < a.length; i++) {
      if (!mapEquals(a[i], b[i])) return false;
    }
    return true;
  }
}
