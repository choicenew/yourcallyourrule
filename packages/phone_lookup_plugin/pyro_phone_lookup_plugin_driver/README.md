# 🔌 Pyro Phone Lookup Plugin Driver (`pyro_phone_lookup_plugin_driver`)

电话号码查号插件脚本执行驱动适配器包，实现 `pyro_phone_lookup_plugin_protocol` 里的 `PhoneLookupPluginDriver` 与 `ManifestPhoneLookupPluginDriver` 接口，并基于 `pyro_js_plugin_core`（`JsRuntimeCore` + `JsBridgeModule`）运行 QuickJS 隔离沙盒。

## 核心组件

- [`PhoneLookupJsModule`](lib/src/phone_lookup_js_module.dart)：继承 `JsBridgeModule`，统一封装 `httpFetch`（并兼容旧版 `RequestChannel`）、`PluginResultChannel`、`TestPageChannel`、`Log` 四大通道，并自动注入 QuickJS 兼容垫片（`window`、`plugin`、`URLSearchParams`、`atob`/`btoa`）。
- [`PhoneLookupPluginLoader`](lib/src/phone_lookup_plugin_loader.dart)：
  - `loadFromDirectory(dirPath)`：加载标准 `manifest.json` + 入口 `.js` 并强制校验 SHA-256；
  - `loadFromLegacyScript(script)`：兼容旧版单文件 `.js`，自动提取 `PLUGIN_CONFIG` 合成标准 `PhoneLookupPluginManifest`。
- [`JsPhoneLookupPluginDriver`](lib/src/js_phone_lookup_plugin_driver.dart)：基于 `JsRuntimeCore` 执行标准插件包、目录或旧版单文件 `.js`，每次执行独立初始化 QuickJS 并确保在 `finally` 中释放隔离运行时（`activeRuntimeCount == 0`）。
- [`MemoryPhoneLookupPluginDriver`](lib/src/memory_phone_lookup_plugin_driver.dart)：向后兼容的轻量内存驱动。

## 用法示例

```dart
final driver = JsPhoneLookupPluginDriver(
  httpFetcher: (request) async {
    // 接入宿主网络请求实现（如 Dio）
    return const PhoneLookupHttpResponse(statusCode: 200, body: '...');
  },
);

// 1. 标准目录模式（manifest.json + source.js + SHA-256 校验）
final data = await driver.executePluginDirectory('/path/to/plugin_dir', '10086');

// 2. 兼容旧版单文件 .js 模式
final legacyData = await driver.executePluginScript(legacyJsSource, '10086');
```

## 独立校验

```bash
flutter pub get
flutter analyze
LD_LIBRARY_PATH=/home/antigravity/.pub-cache/hosted/pub.dev/flutter_js-0.8.7/linux/shared flutter test
```
