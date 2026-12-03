// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'time_interceptor_service.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(TimeInterceptorConfigNotifier)
final timeInterceptorConfigProvider =
    TimeInterceptorConfigNotifierProvider._();

final class TimeInterceptorConfigNotifierProvider
    extends
        $AsyncNotifierProvider<
          TimeInterceptorConfigNotifier,
          TimeInterceptorConfig
        > {
  TimeInterceptorConfigNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'timeInterceptorConfigProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$timeInterceptorConfigNotifierHash();

  @$internal
  @override
  TimeInterceptorConfigNotifier create() => TimeInterceptorConfigNotifier();
}

String _$timeInterceptorConfigNotifierHash() =>
    r'879201f8d9f1092e0766a502a9b2b513';

abstract class _$TimeInterceptorConfigNotifier
    extends $AsyncNotifier<TimeInterceptorConfig> {
  FutureOr<TimeInterceptorConfig> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref
            as $Ref<AsyncValue<TimeInterceptorConfig>, TimeInterceptorConfig>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<TimeInterceptorConfig>,
                TimeInterceptorConfig
              >,
              AsyncValue<TimeInterceptorConfig>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

@ProviderFor(timeInterceptorService)
final timeInterceptorServiceProvider = TimeInterceptorServiceProvider._();

final class TimeInterceptorServiceProvider
    extends
        $FunctionalProvider<
          TimeInterceptorService,
          TimeInterceptorService,
          TimeInterceptorService
        >
    with $Provider<TimeInterceptorService> {
  TimeInterceptorServiceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'timeInterceptorServiceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$timeInterceptorServiceHash();

  @$internal
  @override
  $ProviderElement<TimeInterceptorService> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  TimeInterceptorService create(Ref ref) {
    return timeInterceptorService(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(TimeInterceptorService value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<TimeInterceptorService>(value),
    );
  }
}

String _$timeInterceptorServiceHash() =>
    r'b536cbeb2a78ef7d80777896ed886db3383c5509';
