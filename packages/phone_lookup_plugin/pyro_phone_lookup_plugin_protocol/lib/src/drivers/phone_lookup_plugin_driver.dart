import 'package:pyro_phone_lookup_plugin_protocol/src/models/phone_lookup_plugin_package.dart';
import 'package:pyro_phone_lookup_plugin_protocol/src/models/plugin_source_data.dart';

/// 查号插件执行 Driver 抽象接口契约 (PhoneLookupPluginDriver)
abstract class PhoneLookupPluginDriver {
  Future<PluginSourceData?> executePluginScript(String scriptContent, String phoneNumber);
}

/// 支持标准 Manifest + JS 插件包及目录加载的扩展驱动契约 (ManifestPhoneLookupPluginDriver)
abstract interface class ManifestPhoneLookupPluginDriver implements PhoneLookupPluginDriver {
  /// 执行已绑定清单与脚本的插件包
  Future<PluginSourceData?> executePluginPackage(
    PhoneLookupPluginPackage package,
    String phoneNumber, {
    String? nationalNumber,
    String? e164Number,
    Map<String, dynamic>? configOverride,
    bool verifyChecksum = true,
  });

  /// 从标准插件目录（含 `manifest.json` + 入口 `.js`）加载、校验并执行查号
  Future<PluginSourceData?> executePluginDirectory(
    String directoryPath,
    String phoneNumber, {
    String? nationalNumber,
    String? e164Number,
    Map<String, dynamic>? configOverride,
    bool verifyChecksum = true,
  });
}
