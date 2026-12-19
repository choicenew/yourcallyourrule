import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:yourcallyourrule/apps/callshield/callshield_app.dart';
import 'package:yourcallyourrule/features/notifications/providers/notification_providers.dart';
import 'package:yourcallyourrule/features/notifications/service/notification_service.dart';

class _FakeNotificationService extends Fake implements NotificationService {
  @override
  Future<void> initialize() async {}
}

void main() {
  testWidgets('CallShieldApp renders, switches tabs, and enforces monthly subscription for Cloud Sync & ad removal', (tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          notificationServiceProvider.overrideWithValue(_FakeNotificationService()),
        ],
        child: const CallShieldApp(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Pyro Call Shield'), findsOneWidget);
    expect(find.text('Protection Active'), findsOneWidget);
    // Free tier shows ad banner
    expect(find.textContaining('Ad · Subscribe monthly'), findsOneWidget);

    // Toggle protection switch off (core protection works without subscription)
    await tester.tap(find.byType(Switch).first);
    await tester.pumpAndSettle();
    expect(find.text('Protection Paused'), findsOneWidget);

    // Switch to History tab
    await tester.tap(find.text('History'));
    await tester.pumpAndSettle();
    expect(find.text('No recent blocked calls'), findsOneWidget);

    // Switch to Settings tab: Cloud Sync is locked
    await tester.tap(find.text('Settings'));
    await tester.pumpAndSettle();
    expect(find.text('Caller ID Overlay'), findsOneWidget);
    expect(find.text('Monthly subscription required'), findsOneWidget);

    // Tap Upgrade / Subscribe Monthly
    await tester.tap(find.text('Upgrade'));
    await tester.pumpAndSettle();
    expect(find.text('Pyro Call Shield Pro'), findsOneWidget);
    await tester.tap(find.text('Subscribe Monthly'));
    await tester.pumpAndSettle();

    // After monthly subscription: ad banner gone, Cloud Sync unlocked
    expect(find.textContaining('Ad · Subscribe monthly'), findsNothing);
    expect(find.text('Shared database & backup active'), findsOneWidget);
  });
}
