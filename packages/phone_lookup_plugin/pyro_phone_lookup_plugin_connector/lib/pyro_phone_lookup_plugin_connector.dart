library;

import 'package:pyro_phone_lookup_plugin_protocol/pyro_phone_lookup_plugin_protocol.dart';
import 'package:pyro_phone_lookup_plugin_hub/pyro_phone_lookup_plugin_hub.dart';
import 'package:pyro_phone_lookup_plugin_driver/pyro_phone_lookup_plugin_driver.dart';

/// 查号插件外观装配线 (Facade Assembly)
class PyroPhoneLookupPluginConnector {
  static void registerAll({PhoneLookupPluginDriver? customScriptDriver}) {
    final driver = customScriptDriver ?? MemoryPhoneLookupPluginDriver();
    PhoneLookupPluginControlCenter.instance.registerScriptDriver(driver);
  }

  /// 装配并注册基于 `pyro_js_plugin_core` 的标准 QuickJS 查号驱动
  static JsPhoneLookupPluginDriver registerJsDriver({
    PhoneLookupHttpFetcher? httpFetcher,
    Duration timeout = const Duration(seconds: 15),
    bool verifyChecksumByDefault = true,
  }) {
    final driver = JsPhoneLookupPluginDriver(
      httpFetcher: httpFetcher,
      timeout: timeout,
      verifyChecksumByDefault: verifyChecksumByDefault,
    );
    PhoneLookupPluginControlCenter.instance.registerScriptDriver(driver);
    return driver;
  }
}
