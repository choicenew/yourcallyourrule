import 'package:flutter/foundation.dart';

import 'phone_lookup_plugin_manifest.dart';

/// 绑定标准清单 [manifest] 与真实 JS 源码 [scriptContent] 的插件包实体 (PhoneLookupPluginPackage)
@immutable
class PhoneLookupPluginPackage {
  const PhoneLookupPluginPackage({
    required this.manifest,
    required this.scriptContent,
    this.sourceDirectory,
    this.pluginConfig = const {},
  });

  final PhoneLookupPluginManifest manifest;
  final String scriptContent;
  final String? sourceDirectory;
  final Map<String, dynamic> pluginConfig;

  String get id => manifest.id;
  String get name => manifest.name;
  bool get isEnabled => manifest.isEnabled;

  factory PhoneLookupPluginPackage.fromJson(Map<String, dynamic> json) {
    final manifestJson = json['manifest'];
    if (manifestJson is! Map) {
      throw const FormatException('PhoneLookupPluginPackage missing manifest object');
    }
    final script = json['scriptContent']?.toString() ?? '';
    final sourceDirRaw = json['sourceDirectory'];
    final rawConfig = json['pluginConfig'];

    return PhoneLookupPluginPackage(
      manifest: PhoneLookupPluginManifest.fromJson(
        Map<String, dynamic>.from(manifestJson),
      ),
      scriptContent: script,
      sourceDirectory: sourceDirRaw?.toString(),
      pluginConfig: rawConfig is Map
          ? Map<String, dynamic>.unmodifiable(Map<String, dynamic>.from(rawConfig))
          : const <String, dynamic>{},
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'manifest': manifest.toJson(),
      'scriptContent': scriptContent,
      if (sourceDirectory != null) 'sourceDirectory': sourceDirectory,
      if (pluginConfig.isNotEmpty) 'pluginConfig': pluginConfig,
    };
  }

  PhoneLookupPluginPackage copyWith({
    PhoneLookupPluginManifest? manifest,
    String? scriptContent,
    String? sourceDirectory,
    Map<String, dynamic>? pluginConfig,
  }) {
    return PhoneLookupPluginPackage(
      manifest: manifest ?? this.manifest,
      scriptContent: scriptContent ?? this.scriptContent,
      sourceDirectory: sourceDirectory ?? this.sourceDirectory,
      pluginConfig: pluginConfig ?? this.pluginConfig,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is PhoneLookupPluginPackage &&
        other.manifest == manifest &&
        other.scriptContent == scriptContent &&
        other.sourceDirectory == sourceDirectory &&
        mapEquals(other.pluginConfig, pluginConfig);
  }

  @override
  int get hashCode => Object.hash(
        manifest,
        scriptContent,
        sourceDirectory,
        Object.hashAll(pluginConfig.entries.map((e) => Object.hash(e.key, e.value))),
      );

  @override
  String toString() {
    return 'PhoneLookupPluginPackage(id: ${manifest.id}, version: ${manifest.version}, scriptLength: ${scriptContent.length})';
  }
}
