import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pyro_phone_sim_slot_rules_hub/pyro_phone_sim_slot_rules_hub.dart';
import 'package:yourcallyourrule/core/coordinator/app_hub_exchange_connector.dart';
import 'package:yourcallyourrule/features/notifications/providers/notification_providers.dart';
import 'package:yourcallyourrule/features/notifications/service/notification_service.dart';
import 'package:yourcallyourrule/features/phone_coordinator/services/call_coordinator_service.dart';

class _FakeNotificationService extends Fake implements NotificationService {
  @override
  Future<void> initialize() async {}
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('CallCoordinatorService and SimSlotRuleHub mount and initialize cleanly', () async {
    final container = ProviderContainer(
      overrides: [
        notificationServiceProvider.overrideWithValue(_FakeNotificationService()),
      ],
    );
    addTearDown(container.dispose);

    // 1. Mount all domain connectors & filter hubs (including SimSlotRuleHub)
    final bridge = container.read(appHubExchangeConnectorProvider);
    expect(bridge, isNotNull);

    // 2. Start CallCoordinatorService orchestration
    final callCoordinator = container.read(callCoordinatorServiceProvider);
    expect(callCoordinator, isNotNull);

    await Future<void>.delayed(const Duration(milliseconds: 50));
  });
}
