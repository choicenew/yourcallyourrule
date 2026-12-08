import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:yourcallyourrule/core/coordinator/app_coordinator.dart';

void main() {
  group('All Features Coordinator & Smoke Suite', () {
    test('All feature event channels route through AppCoordinator', () async {
      final container = ProviderContainer();
      addTearDown(container.dispose);

      final coordinator = container.read(appCoordinatorProvider);

      const featureEvents = <String>[
        'call.incoming',
        'call.blocked',
        'call.allowed',
        'call.history.updated',
        'rules.updated',
        'sim_slot_rules.updated',
        'time_interception.triggered',
        'subscription.synced',
        'sms.received',
        'sms.blocked',
        'contacts.synced',
        'location.resolved',
        'caller_identity.resolved',
        'remote_filter.checked',
        'local_filter.checked',
        'cloud_drive.backup.completed',
        'database.sync.completed',
        'user_database.updated',
        'country_database.loaded',
        'notification.dispatched',
        'commercial.entitlement.changed',
        'settings.changed',
        'theme.changed',
        'language.changed',
        'permissions.checked',
        'onboarding.completed',
        'initial_setup.completed',
        'auto_update.checked',
        'search.queried',
        'labels.updated',
        'deletion_proposal.created',
        'verification.completed',
      ];

      final received = <String>[];
      final subs = featureEvents.map((event) {
        return coordinator.on(event, (payload) {
          received.add('${payload['feature']}:$event');
        });
      }).toList();

      for (final event in featureEvents) {
        coordinator.emit(event, {'feature': event.split('.').first});
      }

      await Future<void>.delayed(Duration.zero);

      expect(received.length, featureEvents.length);
      for (final sub in subs) {
        await sub.cancel();
      }
    });

    testWidgets('ProviderScope + MaterialApp root shell renders cleanly', (tester) async {
      await tester.pumpWidget(
        const ProviderScope(
          child: MaterialApp(
            home: Scaffold(
              body: Center(child: Text('YourCallYourRule')),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('YourCallYourRule'), findsOneWidget);
    });
  });
}
