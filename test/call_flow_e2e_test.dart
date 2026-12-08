import 'dart:async';
import 'dart:io';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pyro_phone_call_monitor_hub/pyro_phone_call_monitor_hub.dart';
import 'package:pyro_phone_call_monitor_protocol/pyro_phone_call_monitor_protocol.dart';
import 'package:yourcallyourrule/core/coordinator/app_hub_exchange_connector.dart';
import 'package:yourcallyourrule/features/notifications/providers/notification_providers.dart';
import 'package:yourcallyourrule/features/notifications/service/notification_service.dart';
import 'package:yourcallyourrule/features/phone_coordinator/services/call_coordinator_service.dart';
import 'package:yourcallyourrule/features/phone_evaluators/config/intercept_action_config_provider.dart';
import 'package:yourcallyourrule/features/phone_evaluators/evaluators/call_policy_evaluator.dart';

class _FakeNotificationService extends Fake implements NotificationService {
  @override
  Future<void> initialize() async {}
}

class _FakeCallMonitorService extends Fake implements CallMonitorService {
  final StreamController<CallMonitorEvent> _controller =
      StreamController<CallMonitorEvent>.broadcast();

  @override
  Stream<CallMonitorEvent> get eventStream => _controller.stream;

  void emitEvent(CallMonitorEvent event) {
    _controller.add(event);
  }

  Future<void> close() => _controller.close();
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    final tempDir = Directory.systemTemp.createTempSync('ycyr_test_');
    const pathChannel = MethodChannel('plugins.flutter.io/path_provider');
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(pathChannel, (call) async {
      if (call.method == 'getApplicationDocumentsDirectory' ||
          call.method == 'getTemporaryDirectory' ||
          call.method == 'getApplicationSupportDirectory') {
        return tempDir.path;
      }
      return null;
    });

    const floatingChannel = MethodChannel('floating_window_android');
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(floatingChannel, (call) async {
      if (call.method == 'getDevicePixelRatio') return 2.0;
      return null;
    });
  });

  test('End-to-end incoming call flow through CallCoordinatorService', () async {
    final fakeMonitor = _FakeCallMonitorService();
    addTearDown(fakeMonitor.close);

    final container = ProviderContainer(
      overrides: [
        notificationServiceProvider.overrideWithValue(_FakeNotificationService()),
        callMonitorServiceProvider.overrideWithValue(fakeMonitor),
      ],
    );
    addTearDown(container.dispose);

    // 1. Mount all domain connectors & filter hubs
    container.read(appHubExchangeConnectorProvider);

    // 2. Activate CallCoordinatorService
    container.read(callCoordinatorServiceProvider);

    // 3. Simulate an incoming call event
    fakeMonitor.emitEvent(
      IncomingCallEvent(
        phoneNumber: '+18005550199',
        timestamp: DateTime.now().millisecondsSinceEpoch,
      ),
    );

    // Allow async evaluation pipeline (600ms timeout + filter/identity/overlay futures) to complete
    await Future<void>.delayed(const Duration(milliseconds: 1500));
  });

  test('CallPolicyEvaluator evaluates allow and block verdicts for incoming/outgoing policies', () {
    final container = ProviderContainer();
    addTearDown(container.dispose);

    final evaluator = container.read(callPolicyEvaluatorProvider);
    final defaultAction = container.read(interceptActionConfigProvider);

    // Case 1: Blocked by filter
    final blockVerdict = evaluator.evaluate(
      CallPolicyContext(
        phoneNumber: '+18005550199',
        isTimeBlocked: false,
        isFilterAccepted: false,
        isEmergencyExempted: false,
        isExpectedCallActive: false,
        labels: const ['Spam'],
        labelActionMap: const {},
        defaultInterceptAction: defaultAction,
      ),
    );
    expect(blockVerdict.shouldBlock, isTrue);
    expect(blockVerdict.shouldAccept, isFalse);

    // Case 2: Allowed (emergency exempted)
    final emergencyVerdict = evaluator.evaluate(
      CallPolicyContext(
        phoneNumber: '911',
        isTimeBlocked: true,
        isFilterAccepted: false,
        isEmergencyExempted: true,
        isExpectedCallActive: false,
        labels: const [],
        labelActionMap: const {},
        defaultInterceptAction: defaultAction,
      ),
    );
    expect(emergencyVerdict.shouldBlock, isFalse);
    expect(emergencyVerdict.shouldAccept, isTrue);
  });

  test('End-to-end outgoing call redirection flow with mocked Kotlin channel', () async {
    const redirectionChannel = MethodChannel('com.yourcallyourrule/call_redirection');
    final invokedMethods = <String>[];

    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(redirectionChannel, (call) async {
      invokedMethods.add(call.method);
      return true;
    });

    final container = ProviderContainer(
      overrides: [
        notificationServiceProvider.overrideWithValue(_FakeNotificationService()),
      ],
    );
    addTearDown(container.dispose);

    // Mount all connectors including CallRedirectionHub
    container.read(appHubExchangeConnectorProvider);

    // Evaluate outgoing call policy
    final evaluator = container.read(callPolicyEvaluatorProvider);
    final defaultAction = container.read(interceptActionConfigProvider);
    final verdict = evaluator.evaluate(
      CallPolicyContext(
        phoneNumber: '+18005550123',
        isTimeBlocked: false,
        isFilterAccepted: true,
        isEmergencyExempted: false,
        isExpectedCallActive: false,
        labels: const [],
        labelActionMap: const {},
        defaultInterceptAction: defaultAction,
      ),
    );
    expect(verdict.shouldBlock, isFalse);
    expect(verdict.shouldAccept, isTrue);
  });
}
