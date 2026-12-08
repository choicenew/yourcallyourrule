import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:yourcallyourrule/core/coordinator/app_coordinator.dart';

void main() {
  group('AppCoordinator Data Interaction Tests', () {
    test('emit and on route payloads between features without cross-imports', () async {
      final container = ProviderContainer();
      addTearDown(container.dispose);

      final coordinator = container.read(appCoordinatorProvider);

      final receivedCallEvents = <Map<String, dynamic>>[];
      final receivedSmsEvents = <Map<String, dynamic>>[];

      final callSub = coordinator.on('call.blocked', (payload) {
        receivedCallEvents.add(payload);
      });
      final smsSub = coordinator.on('sms.blocked', (payload) {
        receivedSmsEvents.add(payload);
      });

      coordinator.emit('call.blocked', {
        'phoneNumber': '+18005550199',
        'reason': 'regex_rule',
        'ruleId': 'rule_1',
      });
      coordinator.emit('sms.blocked', {
        'sender': '+18005550100',
        'matchedKeyword': 'spam',
      });

      await Future<void>.delayed(Duration.zero);

      expect(receivedCallEvents.length, 1);
      expect(receivedCallEvents.first['phoneNumber'], '+18005550199');
      expect(receivedCallEvents.first['reason'], 'regex_rule');

      expect(receivedSmsEvents.length, 1);
      expect(receivedSmsEvents.first['sender'], '+18005550100');

      await callSub.cancel();
      await smsSub.cancel();
    });

    test('default empty payload when emit is called without payload', () async {
      final container = ProviderContainer();
      addTearDown(container.dispose);

      final coordinator = container.read(appCoordinatorProvider);
      Map<String, dynamic>? received;

      final sub = coordinator.on('sync.completed', (payload) {
        received = payload;
      });

      coordinator.emit('sync.completed');
      await Future<void>.delayed(Duration.zero);

      expect(received, isNotNull);
      expect(received, isEmpty);

      await sub.cancel();
    });

    test('multiple listeners on same event all receive payload', () async {
      final container = ProviderContainer();
      addTearDown(container.dispose);

      final coordinator = container.read(appCoordinatorProvider);
      var countA = 0;
      var countB = 0;

      final subA = coordinator.on('db.updated', (_) => countA++);
      final subB = coordinator.on('db.updated', (_) => countB++);

      coordinator.emit('db.updated', {'table': 'rules'});
      await Future<void>.delayed(Duration.zero);

      expect(countA, 1);
      expect(countB, 1);

      await subA.cancel();
      await subB.cancel();
    });
  });
}
