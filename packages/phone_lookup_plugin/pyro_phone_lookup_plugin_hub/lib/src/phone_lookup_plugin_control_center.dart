import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:pyro_phone_lookup_plugin_protocol/pyro_phone_lookup_plugin_protocol.dart';

part 'phone_lookup_plugin_control_center.g.dart';

@Riverpod(keepAlive: true)
PhoneLookupPluginControlCenter phoneLookupPluginControlCenter(Ref ref) {
  return PhoneLookupPluginControlCenter.instance;
}

/// 查号插件调度与广播中枢 (PhoneLookupPluginControlCenter)
class PhoneLookupPluginControlCenter {
  static final PhoneLookupPluginControlCenter instance = PhoneLookupPluginControlCenter._();

  PhoneLookupPluginControlCenter._();

  PhoneLookupPluginDriver? _scriptDriver;
  final _pluginDataController = StreamController<PluginSourceData>.broadcast();

  /// 无差别公开广播网页/API 查号数据 Delta (Delta Stream)
  Stream<PluginSourceData> get pluginDataStream => _pluginDataController.stream;

  void registerScriptDriver(PhoneLookupPluginDriver driver) {
    _scriptDriver = driver;
    debugPrint('[PhoneLookupPluginHub] 已挂载注册 JS/API 查号驱动: ${driver.runtimeType}');
  }

  PhoneLookupPluginDriver? get scriptDriver => _scriptDriver;

  /// 触发广播 PluginSourceData Delta
  void broadcastPluginData(PluginSourceData data) {
    _pluginDataController.add(data);
    debugPrint('[PhoneLookupPluginHub] 无差别广播查号数据: ${data.phoneNumber} (count: ${data.count})');
  }

  /// 批量并发号码插件查询 (executeBatchLookup)
  Future<List<PluginSourceData>> executeBatchLookup(List<String> numbers, {String scriptContent = ''}) async {
    if (_scriptDriver == null) return [];
    final futures = numbers.map((num) => _scriptDriver!.executePluginScript(scriptContent, num)).toList();
    final responses = await Future.wait<PluginSourceData?>(futures);
    final results = <PluginSourceData>[];
    for (final res in responses) {
      if (res != null) {
        results.add(res);
        broadcastPluginData(res);
      }
    }
    return results;
  }

  /// 执行标准清单插件包查号并广播 Delta（自动兼容传统 PhoneLookupPluginDriver）
  Future<PluginSourceData?> executePackageLookup(
    PhoneLookupPluginPackage package,
    String phoneNumber, {
    String? nationalNumber,
    String? e164Number,
    Map<String, dynamic>? configOverride,
    bool verifyChecksum = true,
  }) async {
    final driver = _scriptDriver;
    if (driver == null) return null;
    final PluginSourceData? result;
    if (driver is ManifestPhoneLookupPluginDriver) {
      result = await driver.executePluginPackage(
        package,
        phoneNumber,
        nationalNumber: nationalNumber,
        e164Number: e164Number,
        configOverride: configOverride,
        verifyChecksum: verifyChecksum,
      );
    } else {
      result = await driver.executePluginScript(package.scriptContent, phoneNumber);
    }
    if (result != null) {
      broadcastPluginData(result);
    }
    return result;
  }
}
