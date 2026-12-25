import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yourcallyourrule/apps/callshield/callshield_app.dart';
import 'package:yourcallyourrule/theme/app_theme.dart';

void main() {
  testWidgets('CallShieldHomePage interactive buttons, switches, dialogs & tabs work',
      (tester) async {
    tester.view.physicalSize = const Size(430, 900);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      ProviderScope(
        child: MaterialApp(
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.darkTheme,
          themeMode: ThemeMode.dark,
          home: const CallShieldHomePage(),
        ),
      ),
    );
    await tester.pumpAndSettle();

    // 1. Shield protection switch toggles on <-> off.
    expect(find.text('Protection Active'), findsOneWidget);
    await tester.tap(find.byType(Switch));
    await tester.pumpAndSettle();
    expect(find.text('Protection Paused'), findsOneWidget);
    await tester.tap(find.byType(Switch));
    await tester.pumpAndSettle();
    expect(find.text('Protection Active'), findsOneWidget);

    // 2. Verify Block List and Allow List rows are present (note: currently static ListTiles with no onTap).
    final blockListTile = tester.widget<ListTile>(find.widgetWithText(ListTile, 'Block List'));
    final allowListTile = tester.widget<ListTile>(find.widgetWithText(ListTile, 'Allow List'));
    expect(blockListTile.onTap, isNull, reason: 'Documented gap: Block List ListTile has no onTap handler yet');
    expect(allowListTile.onTap, isNull, reason: 'Documented gap: Allow List ListTile has no onTap handler yet');

    // 3. History tab switches cleanly.
    await tester.tap(find.text('History'));
    await tester.pumpAndSettle();
    expect(find.text('No recent blocked calls'), findsOneWidget);

    // 4. Settings tab: Caller ID Overlay switch toggles.
    await tester.tap(find.text('Settings'));
    await tester.pumpAndSettle();
    final overlaySwitch = find.widgetWithText(SwitchListTile, 'Caller ID Overlay');
    expect(tester.widget<SwitchListTile>(overlaySwitch).value, isTrue);
    await tester.tap(overlaySwitch);
    await tester.pumpAndSettle();
    expect(tester.widget<SwitchListTile>(overlaySwitch).value, isFalse);

    // 5. Subscribe / Upgrade dialog opens, cancels, then confirms monthly subscription.
    await tester.tap(find.text('Upgrade'));
    await tester.pumpAndSettle();
    expect(find.text('Pyro Call Shield Pro'), findsOneWidget);
    await tester.tap(find.text('Not now'));
    await tester.pumpAndSettle();
    expect(find.text('Pyro Call Shield Pro'), findsNothing);

    await tester.tap(find.text('Subscribe').first);
    await tester.pumpAndSettle();
    expect(find.text('Pyro Call Shield Pro'), findsOneWidget);
    await tester.tap(find.text('Subscribe Monthly'));
    await tester.pumpAndSettle();

    // After subscribing: ad banner disappears & Cloud Sync unlocks.
    expect(find.text('Upgrade'), findsNothing);
    expect(find.text('Shared database & backup active'), findsOneWidget);
  });
}
