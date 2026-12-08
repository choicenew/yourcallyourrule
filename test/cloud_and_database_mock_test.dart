import 'dart:io';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pyro_central_database_hub/pyro_central_database_hub.dart';
import 'package:pyro_cloud_drive_hub/pyro_cloud_drive_hub.dart';
import 'package:pyro_device_primary_secondary_hub/pyro_device_primary_secondary_hub.dart';
import 'package:pyro_sync_hub/pyro_sync_hub.dart';
import 'package:pyro_user_database_hub/pyro_user_database_hub.dart';
import 'package:yourcallyourrule/core/coordinator/app_coordinator.dart';
import 'package:yourcallyourrule/core/coordinator/app_hub_exchange_connector.dart';
import 'package:yourcallyourrule/features/cloud_drive/providers/cloud_sync_provider.dart';
import 'package:yourcallyourrule/features/notifications/providers/notification_providers.dart';
import 'package:yourcallyourrule/features/notifications/service/notification_service.dart';

class _FakeNotificationService extends Fake implements NotificationService {
  @override
  Future<void> initialize() async {}
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    final tempDir = Directory.systemTemp.createTempSync('ycyr_cloud_db_test_');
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
  });

  test('CloudDrive, CentralDatabase, UserDatabase, DeviceCluster, and SyncHub wire and route events with mocks', () async {
    final container = ProviderContainer(
      overrides: [
        notificationServiceProvider.overrideWithValue(_FakeNotificationService()),
      ],
    );
    addTearDown(container.dispose);

    // 1. Wire all connectors (registers GoogleDrive, OneDrive, WebDAV, CloudflareCentralDbAdapter, SyncHub)
    final bridge = container.read(appHubExchangeConnectorProvider);
    expect(bridge, isNotNull);

    // 2. Verify all CloudDrive & Database hubs are resolved
    final cloudDriveHub = container.read(cloudDriveHubProvider);
    final userDbHub = container.read(userDatabaseHubProvider);
    final centralDbHub = container.read(centralDatabaseHubProvider);
    final deviceClusterHub = container.read(deviceClusterHubProvider);
    final syncHub = container.read(syncHubProvider);

    expect(cloudDriveHub, isNotNull);
    expect(userDbHub, isNotNull);
    expect(centralDbHub, isNotNull);
    expect(deviceClusterHub, isNotNull);
    expect(syncHub, isNotNull);

    // 3. Verify coordinator event routing for cloud & database sync
    final coordinator = container.read(appCoordinatorProvider);
    final events = <String>[];
    final sub1 = coordinator.on('cloud_drive.sync.requested', (p) => events.add('cloud:${p['provider']}'));
    final sub2 = coordinator.on('database.sync.completed', (p) => events.add('db:${p['status']}'));

    coordinator.emit('cloud_drive.sync.requested', {'provider': 'GoogleDrive'});
    coordinator.emit('database.sync.completed', {'status': 'ok'});
    await Future<void>.delayed(Duration.zero);

    expect(events, ['cloud:GoogleDrive', 'db:ok']);

    await sub1.cancel();
    await sub2.cancel();
  });
}
