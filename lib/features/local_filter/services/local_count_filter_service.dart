import 'dart:async';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:pyro_phone_lookup_plugin_protocol/pyro_phone_lookup_plugin_protocol.dart';
import 'package:pyro_phone_call_filter_protocol/pyro_phone_call_filter_protocol.dart';
import 'package:yourcallyourrule/features/common/value_objects/phone_number.dart';
import 'package:yourcallyourrule/features/config/data/repositories/config_repository.dart';
import 'package:yourcallyourrule/features/phone_caller_identity/services/caller_identity_service.dart';
import 'package:yourcallyourrule/features/local_filter/config/local_count_filter_config.dart';

part 'local_count_filter_service.g.dart';

@riverpod
class LocalCountFilterConfigNotifier extends _$LocalCountFilterConfigNotifier {
  static const String _configKey = 'config_local_count_filter';

  ConfigRepository get _configRepo => ref.read(configRepositoryProvider);

  @override
  Future<LocalCountFilterConfig> build() async {
    final configMap = await _configRepo.getConfig(_configKey);
    if (configMap != null) {
      return LocalCountFilterConfig.fromMap(configMap);
    }
    return LocalCountFilterConfig();
  }

  Future<void> updateConfig(LocalCountFilterConfig newConfig) async {
    state = AsyncValue.data(newConfig);
    try {
      await _configRepo.saveConfig(_configKey, newConfig.toMap());
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }
}

@riverpod
LocalCountFilterService localCountFilterService(Ref ref) {
  final service = LocalCountFilterService(
    callerIdentityService: ref.watch(callerIdentityServiceProvider),
    getConfig: () async => await ref.read(localCountFilterConfigProvider.future),
  );
  service.initialize();
  ref.onDispose(() => service.dispose());
  return service;
}

class LocalCountFilterService implements CallFilterInterface {
  final CallerIdentityService _callerIdentityService;
  final Future<LocalCountFilterConfig> Function() _getConfig;

  PluginSourceData? _latestPluginData;
  bool _isDisposed = false;

  StreamSubscription<PluginSourceData>? _pluginDataSubscription;

  LocalCountFilterService({
    required CallerIdentityService callerIdentityService,
    required Future<LocalCountFilterConfig> Function() getConfig,
  })  : _callerIdentityService = callerIdentityService,
        _getConfig = getConfig;

  @override
  CallFilterType get filterType => CallFilterType.localCount;

  @override
  Future<bool> shouldAcceptCall(String phoneNumberStr, {dynamic simInfo}) async {
    try {
      if (_isDisposed) {
        return true;
      }
      final config = await _getConfig();
      if (!config.enableLocalCountFilter) {
        return true;
      }

      final phoneNumber = PhoneNumber.fromString(phoneNumberStr);

      if (_latestPluginData != null && _latestPluginData!.phoneNumber == phoneNumber.value && _latestPluginData!.count != null) {
        final count = _latestPluginData!.count!;
        final isExceeded = count >= config.countThreshold;
        if (isExceeded && config.rejectExceededNumbers) {
          return false;
        }
        if (!isExceeded && config.allowNonExceededNumbers) {
          return true;
        }
      }
      return true;
    } catch (_) {
      return true;
    }
  }

  @override
  Future<void> initialize() async {
    _pluginDataSubscription ??= _callerIdentityService.pluginDataStream.listen((pluginSourceData) {
      _latestPluginData = pluginSourceData;
    });
  }

  void dispose() {
    _isDisposed = true;
    _pluginDataSubscription?.cancel();
  }
}
