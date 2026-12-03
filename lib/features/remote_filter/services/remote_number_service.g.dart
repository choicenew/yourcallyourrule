// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'remote_number_service.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(RemoteNumberFilterConfigNotifier)
final remoteNumberFilterConfigProvider =
    RemoteNumberFilterConfigNotifierProvider._();

final class RemoteNumberFilterConfigNotifierProvider
    extends
        $AsyncNotifierProvider<
          RemoteNumberFilterConfigNotifier,
          RemoteNumberFilterConfig
        > {
  RemoteNumberFilterConfigNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'remoteNumberFilterConfigProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() =>
      _$remoteNumberFilterConfigNotifierHash();

  @$internal
  @override
  RemoteNumberFilterConfigNotifier create() =>
      RemoteNumberFilterConfigNotifier();
}

String _$remoteNumberFilterConfigNotifierHash() =>
    r'99e1208a0d4c1b5a2e22c9e782f913d809a4d8c7';

abstract class _$RemoteNumberFilterConfigNotifier
    extends $AsyncNotifier<RemoteNumberFilterConfig> {
  FutureOr<RemoteNumberFilterConfig> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref
            as $Ref<AsyncValue<RemoteNumberFilterConfig>, RemoteNumberFilterConfig>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<RemoteNumberFilterConfig>,
                RemoteNumberFilterConfig
              >,
              AsyncValue<RemoteNumberFilterConfig>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

@ProviderFor(remoteNumberService)
final remoteNumberServiceProvider = RemoteNumberServiceProvider._();

final class RemoteNumberServiceProvider
    extends
        $FunctionalProvider<
          RemoteNumberService,
          RemoteNumberService,
          RemoteNumberService
        >
    with $Provider<RemoteNumberService> {
  RemoteNumberServiceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'remoteNumberServiceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$remoteNumberServiceHash();

  @$internal
  @override
  $ProviderElement<RemoteNumberService> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  RemoteNumberService create(Ref ref) {
    return remoteNumberService(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(RemoteNumberService value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<RemoteNumberService>(value),
    );
  }
}

String _$remoteNumberServiceHash() =>
    r'2833e235ce6910cf429a5056dac3eec239debf46';
