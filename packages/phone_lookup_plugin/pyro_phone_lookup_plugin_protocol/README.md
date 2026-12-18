# 🔌 Pyro Phone Lookup Plugin Protocol (`pyro_phone_lookup_plugin_protocol`)

电话号码查号与网页抓取插件纯协议与实体包，0 业务逻辑，0 假存。

## 核心导出契约

- [`PluginSourceData`](lib/src/models/plugin_source_data.dart)（含兼容别名 `PluginEntry`）：标准化查号识别结果强类型实体。
- [`PhoneLookupPluginManifest`](lib/src/models/phone_lookup_plugin_manifest.dart)：标准 `.json` 插件清单强类型实体，包含 `schemaVersion`、`id`、`name`、`version`、`protocol`、`contentType`、`entry`、`countryCode`、`supportedCountries`、`strategy`、`channels`、`requiresApiKey`、`checksumSha256`、`description`、`isEnabled`、`originalFile`、`config`、`settings` 以及 `fromJson` / `toJson` / `validate()`。
- [`PhoneLookupPluginPackage`](lib/src/models/phone_lookup_plugin_package.dart)：将 `PhoneLookupPluginManifest` 与源码 `scriptContent`、`pluginConfig` 绑定的标准插件包实体。
- [`PhoneLookupPluginDriver`](lib/src/drivers/phone_lookup_plugin_driver.dart) 与 [`ManifestPhoneLookupPluginDriver`](lib/src/drivers/phone_lookup_plugin_driver.dart)：查号插件执行驱动抽象契约（100% 向后兼容 `executePluginScript`）。

## 独立校验

```bash
flutter pub get
flutter analyze
flutter test
```
