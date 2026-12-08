import 'dart:async';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:yourcallyourrule/features/config/data/repositories/config_repository.dart';
import 'package:yourcallyourrule/features/phone_time_interception/time_interceptor_config.dart';
import 'package:yourcallyourrule/features/phone_history/repositories/call_log_repository.dart';
import 'package:yourcallyourrule/features/phone_history/data/repositories/call_log_repository_impl.dart';

part 'time_interceptor_service.g.dart';

@riverpod
class TimeInterceptorConfigNotifier extends _$TimeInterceptorConfigNotifier {
  static const String _configKey = 'config_time_interceptor';

  ConfigRepository get _configRepo => ref.read(configRepositoryProvider);

  @override
  Future<TimeInterceptorConfig> build() async {
    final configMap = await _configRepo.getConfig(_configKey);
    if (configMap != null) {
      return TimeInterceptorConfig.fromMap(configMap);
    }
    return const TimeInterceptorConfig();
  }

  Future<void> updateShouldIntercept(bool isEnabled) async {
    final previousState = state.value ?? const TimeInterceptorConfig();
    final newState = previousState.copyWith(shouldIntercept: isEnabled);

    state = AsyncValue.data(newState);
    try {
      await _configRepo.saveConfig(_configKey, newState.toMap());
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  Future<void> updateDuration(int minutes) async {
    final previousState = state.value ?? const TimeInterceptorConfig();
    final newState = previousState.copyWith(duration: Duration(minutes: minutes));

    state = AsyncValue.data(newState);
    try {
      await _configRepo.saveConfig(_configKey, newState.toMap());
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }
}

/// 时间段拦截服务
class TimeInterceptorService {
  final Ref _ref;

  CallLogRepository get _callLogRepository => _ref.read(callLogRepositoryProvider);

  TimeInterceptorService(this._ref);

  Future<bool> shouldIntercept(String phoneNumber) async {
    final config = await _ref.read(timeInterceptorConfigProvider.future);

    if (!config.shouldIntercept) return false;

    final now = DateTime.now();
    final startDate = now.subtract(config.duration);

    final logs = await _callLogRepository.getLogsByDateRange(startDate, now);
    final entries = logs.where((log) => log.phoneNumber == phoneNumber).toList();

    return entries.isNotEmpty;
  }
}

@riverpod
TimeInterceptorService timeInterceptorService(Ref ref) {
  ref.keepAlive();
  return TimeInterceptorService(ref);
}
