import 'package:flutter/services.dart';
import 'package:pyro_spam_provider_bridge_hub/pyro_spam_provider_bridge_hub.dart';
import 'package:pyro_spam_provider_bridge_protocol/pyro_spam_provider_bridge_protocol.dart';

export 'src/local_spam_http_server.dart';

/// Connects Android's exported `OmniSimSpamContentProvider` to
/// [SpamProviderBridgeHub] over a single `MethodChannel`.
class SpamProviderBridgeDriver {
  SpamProviderBridgeDriver._();

  static const MethodChannel _channel =
      MethodChannel('com.pyro.spam_provider_bridge/channel');

  static bool _initialized = false;

  /// Call once during host app startup inside `lib/core/coordinator/`.
  static void attach({SpamProviderBridgeHub? hub}) {
    if (_initialized) return;
    _initialized = true;
    final target = hub ?? SpamProviderBridgeHub.instance;
    _channel.setMethodCallHandler((MethodCall call) async {
      final args = call.arguments as Map<Object?, Object?>? ?? const {};
      switch (call.method) {
        case 'queryNumber':
          final number = args[SpamProviderContract.keyNumber]?.toString() ?? '';
          final rawSim = args[SpamProviderContract.keySimSlot];
          final simSlot = rawSim is int
              ? rawSim
              : (rawSim is String ? int.tryParse(rawSim) : null);
          final result = await target.handleQuery(
            rawNumber: number,
            simSlot: simSlot,
          );
          return result.toMap();
        case 'submitLabel':
          final submission = SpamLabelSubmission.fromMap(args);
          return target.handleLabel(submission);
        default:
          throw MissingPluginException(
            'SpamProviderBridgeDriver: unsupported method ${call.method}',
          );
      }
    });
  }
}
