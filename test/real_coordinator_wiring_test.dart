import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:yourcallyourrule/core/coordinator/app_hub_exchange_connector.dart';
import 'package:yourcallyourrule/features/notifications/providers/notification_providers.dart';
import 'package:yourcallyourrule/features/notifications/service/notification_service.dart';

class _FakeNotificationService extends Fake implements NotificationService {
  @override
  Future<void> initialize() async {}
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('appHubExchangeConnectorProvider initializes real connectors and hubs', () async {
    final container = ProviderContainer(
      overrides: [
        notificationServiceProvider.overrideWithValue(_FakeNotificationService()),
      ],
    );
    addTearDown(container.dispose);

    final connector = container.read(appHubExchangeConnectorProvider);
    expect(connector, isNotNull);

    await Future<void>.delayed(const Duration(milliseconds: 50));
  });
}
