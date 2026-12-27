import 'package:dlibphonenumber/dlibphonenumber.dart' as dlib;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pyro_phone_call_history_protocol/pyro_phone_call_history_protocol.dart';
import 'package:pyro_phone_caller_identity_protocol/pyro_phone_caller_identity_protocol.dart';
import 'package:pyro_phone_lookup_plugin_protocol/pyro_phone_lookup_plugin_protocol.dart';
import 'package:pyro_phone_rules_protocol/pyro_phone_rules_protocol.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:yourcallyourrule/apps/callshield/callshield_app.dart';
import 'package:yourcallyourrule/apps/callshield/screens/activity_tab.dart';
import 'package:yourcallyourrule/apps/callshield/screens/rules_tab.dart';
import 'package:yourcallyourrule/apps/callshield/screens/settings_tab.dart';
import 'package:yourcallyourrule/apps/callshield/screens/shield_tab.dart';
import 'package:yourcallyourrule/apps/callshield/widgets/pro_subscription_sheet.dart';
import 'package:yourcallyourrule/features/cloud_drive/providers/cloud_sync_provider.dart';
import 'package:yourcallyourrule/features/config/data/repositories/config_repository.dart';
import 'package:yourcallyourrule/features/notifications/providers/notification_providers.dart';
import 'package:yourcallyourrule/features/notifications/service/notification_service.dart';
import 'package:yourcallyourrule/features/phone_caller_identity/services/caller_identity_service.dart';
import 'package:yourcallyourrule/features/phone_history/data/repositories/call_log_repository_impl.dart';
import 'package:yourcallyourrule/features/phone_history/repositories/call_log_repository.dart';
import 'package:yourcallyourrule/features/phone_plugin/data/repositories/plugin_repository_impl.dart';
import 'package:yourcallyourrule/features/phone_plugin/repositories/plugin_repository.dart';
import 'package:yourcallyourrule/features/phone_rules/repositories/rule_repository.dart';
import 'package:yourcallyourrule/features/phone_rules/repositories/rule_repository_impl.dart';

class _FakeNotificationService extends Fake implements NotificationService {
  @override
  Future<void> initialize() async {}
}

class _FakeCallerIdentityService extends CallerIdentityService {
  @override
  Future<CallerIdData> getCallerId(String phoneNumber, dlib.Locale locale) async {
    return CallerIdData(
      phoneNumber: phoneNumber,
      name: 'Suspected Spam',
    );
  }
}

class _InMemoryConfigRepository implements ConfigRepository {
  final Map<String, Map<String, dynamic>> _store = {};

  @override
  Future<Map<String, dynamic>?> getConfig(String key) async {
    final value = _store[key];
    return value == null ? null : Map<String, dynamic>.from(value);
  }

  @override
  Future<void> saveConfig(String key, Map<String, dynamic> config) async {
    _store[key] = Map<String, dynamic>.from(config);
  }

  @override
  Future<void> removeConfig(String key) async {
    _store.remove(key);
  }
}

class _InMemoryCallLogRepository extends Fake implements CallLogRepository {
  _InMemoryCallLogRepository([List<CallLogEntry>? initial])
      : _logs = List<CallLogEntry>.from(initial ?? const []);

  final List<CallLogEntry> _logs;

  @override
  Future<List<CallLogEntry>> getAll() async => List.unmodifiable(_logs);

  @override
  Future<List<CallLogEntry>> getRecentLogs() async => List.unmodifiable(_logs);

  @override
  Future<CallLogEntry> save(CallLogEntry entity) async {
    _logs.add(entity);
    return entity;
  }

  @override
  Future<CallLogEntry> update(CallLogEntry entity) async {
    final index = _logs.indexWhere((e) => e.id == entity.id);
    if (index >= 0) {
      _logs[index] = entity;
    } else {
      _logs.add(entity);
    }
    return entity;
  }

  @override
  Future<bool> deleteById(String id) async {
    final before = _logs.length;
    _logs.removeWhere((e) => e.id == id);
    return _logs.length != before;
  }
}

class _InMemoryPluginRepository extends Fake implements PluginRepository {
  final List<PluginSourceData> _plugins = [];

  @override
  Future<List<PluginSourceData>> getAll() async => List.unmodifiable(_plugins);

  @override
  Future<List<PluginSourceData>> getEnabled() async => List.unmodifiable(_plugins);

  @override
  Future<PluginSourceData> save(PluginSourceData entity) async {
    _plugins.add(entity);
    return entity;
  }

  @override
  Future<bool> deleteById(String id) async {
    final before = _plugins.length;
    _plugins.removeWhere((p) => p.name == id || p.phoneNumber == id);
    return _plugins.length != before;
  }
}

class _InMemoryRuleRepository extends Fake implements RuleRepository {
  _InMemoryRuleRepository([List<PhoneRuleEntity>? initial])
      : _rules = List<PhoneRuleEntity>.from(initial ?? const []);

  final List<PhoneRuleEntity> _rules;

  @override
  Future<List<PhoneRuleEntity>> getAll() async => List.unmodifiable(_rules);

  @override
  Future<void> saveRule(PhoneRuleEntity rule) async {
    final index = _rules.indexWhere((r) => r.id == rule.id);
    if (index >= 0) {
      _rules[index] = rule;
    } else {
      _rules.add(rule);
    }
  }

  @override
  Future<void> deleteRule(String ruleId) async {
    _rules.removeWhere((r) => r.id == ruleId);
  }
}

List<CallLogEntry> _sampleSeedLogs() {
  final now = DateTime.now().millisecondsSinceEpoch;
  return [
    CallLogEntry(
      id: 'log_1',
      phoneNumber: '+1 (415) 555-0194',
      callType: 'blocked',
      timestamp: now - 60000,
      name: 'Spam Caller',
    ),
    CallLogEntry(
      id: 'log_2',
      phoneNumber: '+1 (212) 555-0148',
      callType: 'rejected',
      timestamp: now - 120000,
      name: 'Telemarketer',
    ),
    CallLogEntry(
      id: 'log_3',
      phoneNumber: '+1 (650) 555-0122',
      callType: 'incoming',
      timestamp: now - 180000,
      name: 'Trusted Contact',
    ),
  ];
}

Future<void> _pumpApp(
  WidgetTester tester, {
  List<CallLogEntry> initialLogs = const [],
  List<PhoneRuleEntity> initialRules = const [],
}) async {
  tester.view.physicalSize = const Size(430, 932);
  tester.view.devicePixelRatio = 1.0;
  addTearDown(() {
    tester.view.resetPhysicalSize();
    tester.view.resetDevicePixelRatio();
  });

  final configRepo = _InMemoryConfigRepository();
  final callLogRepo = _InMemoryCallLogRepository(initialLogs);
  final ruleRepo = _InMemoryRuleRepository(initialRules);
  final pluginRepo = _InMemoryPluginRepository();

  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        notificationServiceProvider.overrideWithValue(_FakeNotificationService()),
        callerIdentityServiceProvider.overrideWithValue(_FakeCallerIdentityService()),
        configRepositoryProvider.overrideWithValue(configRepo),
        callLogRepositoryProvider.overrideWithValue(callLogRepo),
        ruleRepositoryProvider.overrideWithValue(ruleRepo),
        pluginRepositoryProvider.overrideWithValue(pluginRepo),
        cloudSyncStatusProvider.overrideWith(
          (ref) async => {
            'connected': true,
            'service_type': 'Google Drive',
            'auto_sync_enabled': true,
          },
        ),
      ],
      child: const CallShieldApp(),
    ),
  );
  // Use fixed pump durations because ShieldOrb runs a continuous radar animation.
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 300));
}

Future<void> _tapTab(WidgetTester tester, String label) async {
  await tester.tap(
    find.descendant(
      of: find.byType(NavigationBar),
      matching: find.text(label),
    ),
  );
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 300));
}

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('renders 4-tab layout with hero status, KPI cards, and one-tap protection toggle', (tester) async {
    await _pumpApp(tester);

    expect(find.text('Pyro Call Shield'), findsOneWidget);
    expect(find.byKey(const Key('appbar_go_pro_button')), findsOneWidget);

    // 4-tab NavigationBar
    final navBar = find.byType(NavigationBar);
    expect(find.descendant(of: navBar, matching: find.text('Shield')), findsOneWidget);
    expect(find.descendant(of: navBar, matching: find.text('Rules')), findsOneWidget);
    expect(find.descendant(of: navBar, matching: find.text('Activity')), findsOneWidget);
    expect(find.descendant(of: navBar, matching: find.text('Settings')), findsOneWidget);

    // Shield hero & KPI cards
    final shieldTab = find.byType(ShieldTab);
    expect(find.descendant(of: shieldTab, matching: find.text('Protection Active')), findsOneWidget);
    expect(find.descendant(of: shieldTab, matching: find.text('LIVE DEFENSE')), findsOneWidget);
    expect(find.descendant(of: shieldTab, matching: find.text('Blocked Today')), findsOneWidget);
    expect(find.descendant(of: shieldTab, matching: find.text('Active Rules')), findsOneWidget);
    expect(find.descendant(of: shieldTab, matching: find.text('Cloud Sync')), findsOneWidget);
    expect(find.byKey(const Key('callshield_ad_banner')), findsOneWidget);

    // One-tap toggle via master switch: Active -> Paused
    await tester.tap(find.byKey(const Key('shield_master_switch')));
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.descendant(of: shieldTab, matching: find.text('Protection Paused')), findsOneWidget);
    expect(find.descendant(of: shieldTab, matching: find.text('PAUSED')), findsWidgets);

    // One-tap toggle via ShieldOrb: Paused -> Active
    await tester.tap(find.byKey(const Key('shield_orb_button')));
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.descendant(of: shieldTab, matching: find.text('Protection Active')), findsOneWidget);
    expect(find.descendant(of: shieldTab, matching: find.text('LIVE DEFENSE')), findsOneWidget);
  });

  testWidgets('Smart Presets update shared rule providers reflected in Rules tab', (tester) async {
    await _pumpApp(tester);

    final shieldTab = find.byType(ShieldTab);
    final rulesTab = find.byType(RulesTab);

    // Switch to Strict: enables remote, time (60m), count (2), sim0+sim1 -> 4 / 4 ON
    await tester.tap(find.descendant(of: shieldTab, matching: find.text('Strict')));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));

    await _tapTab(tester, 'Rules');
    expect(find.descendant(of: rulesTab, matching: find.text('4 / 4 ON')), findsOneWidget);
    final rulesList = find.descendant(of: rulesTab, matching: find.byType(ListView));
    await tester.drag(rulesList, const Offset(0, -500));
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.descendant(of: rulesTab, matching: find.text('Preset: Strict · Adjust any rule anytime.')), findsOneWidget);

    // Switch to Quiet Focus: enables remote, time (60m), count (3), disables sim0+sim1 -> 3 / 4 ON
    await _tapTab(tester, 'Shield');
    await tester.tap(find.descendant(of: shieldTab, matching: find.text('Quiet Focus')));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));

    await _tapTab(tester, 'Rules');
    await tester.drag(rulesList, const Offset(0, 500));
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.descendant(of: rulesTab, matching: find.text('3 / 4 ON')), findsOneWidget);
    await tester.drag(rulesList, const Offset(0, -500));
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.descendant(of: rulesTab, matching: find.text('Preset: Quiet Focus · Adjust any rule anytime.')), findsOneWidget);

    // Switch to Balanced: enables remote, time (30m), disables count, enables sim0+sim1 -> 3 / 4 ON
    await _tapTab(tester, 'Shield');
    await tester.tap(find.descendant(of: shieldTab, matching: find.text('Balanced')));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));

    await _tapTab(tester, 'Rules');
    await tester.drag(rulesList, const Offset(0, 500));
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.descendant(of: rulesTab, matching: find.text('3 / 4 ON')), findsOneWidget);
    await tester.drag(rulesList, const Offset(0, -500));
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.descendant(of: rulesTab, matching: find.text('Preset: Balanced · Adjust any rule anytime.')), findsOneWidget);
  });

  testWidgets('Rules tab toggles persist through shared rule providers', (tester) async {
    await _pumpApp(tester);
    await _tapTab(tester, 'Rules');

    final rulesTab = find.byType(RulesTab);
    expect(find.descendant(of: rulesTab, matching: find.text('Screening Rules')), findsOneWidget);
    expect(find.descendant(of: rulesTab, matching: find.text('Remote Spam Lookup')), findsOneWidget);
    expect(find.descendant(of: rulesTab, matching: find.text('Time Window Filter')), findsOneWidget);
    expect(find.descendant(of: rulesTab, matching: find.text('Call Frequency Filter')), findsOneWidget);
    expect(find.descendant(of: rulesTab, matching: find.text('Dual-SIM Slot Policies')), findsOneWidget);
    final rulesScrollable = find.descendant(
      of: find.descendant(of: rulesTab, matching: find.byType(ListView)),
      matching: find.byType(Scrollable),
    );
    await tester.scrollUntilVisible(
      find.descendant(of: rulesTab, matching: find.text('Block & Allow Lists')),
      200,
      scrollable: rulesScrollable,
    );
    expect(find.descendant(of: rulesTab, matching: find.text('Block & Allow Lists')), findsOneWidget);
    await tester.drag(
      find.descendant(of: rulesTab, matching: find.byType(ListView)),
      const Offset(0, 600),
    );
    await tester.pump(const Duration(milliseconds: 200));

    final ruleSwitches = find.descendant(of: rulesTab, matching: find.byType(Switch));
    expect(ruleSwitches, findsNWidgets(4));

    // Toggle Remote Spam Lookup off -> verify badge decreases by 1
    final initialOnCount = ['0 / 4 ON', '1 / 4 ON', '2 / 4 ON', '3 / 4 ON', '4 / 4 ON']
        .indexWhere((label) => find.descendant(of: rulesTab, matching: find.text(label)).evaluate().isNotEmpty);
    expect(initialOnCount, greaterThan(0));

    await tester.tap(ruleSwitches.at(0));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    expect(
      find.descendant(of: rulesTab, matching: find.text('${initialOnCount - 1} / 4 ON')),
      findsOneWidget,
    );

    // Toggle Remote Spam Lookup back on
    await tester.tap(ruleSwitches.at(0));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    expect(
      find.descendant(of: rulesTab, matching: find.text('$initialOnCount / 4 ON')),
      findsOneWidget,
    );
  });

  testWidgets('Activity tab shows empty state when callLogsProvider is empty', (tester) async {
    await _pumpApp(tester);
    await _tapTab(tester, 'Activity');

    final activityTab = find.byType(ActivityTab);
    expect(find.descendant(of: activityTab, matching: find.text('Sample preview')), findsNothing);
    expect(find.descendant(of: activityTab, matching: find.text('No All calls yet')), findsOneWidget);

    await tester.tap(find.descendant(of: activityTab, matching: find.text('Blocked')));
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.descendant(of: activityTab, matching: find.text('No Blocked calls yet')), findsOneWidget);

    await tester.tap(find.descendant(of: activityTab, matching: find.text('Allowed')));
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.descendant(of: activityTab, matching: find.text('No Allowed calls yet')), findsOneWidget);
  });

  testWidgets('Activity tab filters real CallLogEntry records across All, Blocked, and Allowed', (tester) async {
    await _pumpApp(tester, initialLogs: _sampleSeedLogs());
    await _tapTab(tester, 'Activity');

    final activityTab = find.byType(ActivityTab);
    expect(find.descendant(of: activityTab, matching: find.text('Sample preview')), findsNothing);

    // All: 2 blocked/rejected + 1 incoming
    expect(find.descendant(of: activityTab, matching: find.text('+1 (415) 555-0194')), findsOneWidget);
    expect(find.descendant(of: activityTab, matching: find.text('+1 (212) 555-0148')), findsOneWidget);
    expect(find.descendant(of: activityTab, matching: find.text('+1 (650) 555-0122')), findsOneWidget);

    // Blocked only
    await tester.tap(find.descendant(of: activityTab, matching: find.text('Blocked')));
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.descendant(of: activityTab, matching: find.text('+1 (415) 555-0194')), findsOneWidget);
    expect(find.descendant(of: activityTab, matching: find.text('+1 (212) 555-0148')), findsOneWidget);
    expect(find.descendant(of: activityTab, matching: find.text('+1 (650) 555-0122')), findsNothing);

    // Allowed only
    await tester.tap(find.descendant(of: activityTab, matching: find.text('Allowed')));
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.descendant(of: activityTab, matching: find.text('+1 (650) 555-0122')), findsOneWidget);
    expect(find.descendant(of: activityTab, matching: find.text('+1 (415) 555-0194')), findsNothing);
    expect(find.descendant(of: activityTab, matching: find.text('+1 (212) 555-0148')), findsNothing);
  });

  testWidgets('Settings tab gates Cloud Sync and ads via commercialProvider with no lifetime buyout', (tester) async {
    await _pumpApp(tester);
    await _tapTab(tester, 'Settings');

    final settingsTab = find.byType(SettingsTab);
    final settingsList = find.descendant(
      of: find.descendant(of: settingsTab, matching: find.byType(ListView)),
      matching: find.byType(Scrollable),
    );
    expect(find.descendant(of: settingsTab, matching: find.text('Caller ID Overlay')), findsOneWidget);
    await tester.scrollUntilVisible(
      find.descendant(of: settingsTab, matching: find.text('Monthly subscription required')),
      200,
      scrollable: settingsList,
    );
    await tester.pump(const Duration(milliseconds: 200));
    expect(find.descendant(of: settingsTab, matching: find.text('Monthly subscription required')), findsOneWidget);
    expect(find.byKey(const Key('callshield_ad_banner')), findsOneWidget);

    // Ensure no lifetime buyout wording exists on Settings tab
    expect(find.textContaining('Lifetime'), findsNothing);
    expect(find.textContaining('Buyout'), findsNothing);
    expect(find.textContaining('One-time'), findsNothing);
    expect(find.text('Ad-free & Cloud Sync with Pro'), findsOneWidget);

    // Open Monthly Pro sheet via AppBar Go Pro button
    await tester.tap(find.byKey(const Key('appbar_go_pro_button')));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 600));

    expect(find.text('Simple monthly plan · \$3.99/mo'), findsOneWidget);
    expect(find.text('FEATURE'), findsOneWidget);
    expect(find.text('Free'), findsOneWidget);
    expect(find.text('Pro'), findsOneWidget);
    expect(find.textContaining('Lifetime'), findsNothing);
    expect(find.textContaining('Buyout'), findsNothing);
    expect(find.textContaining('One-time'), findsNothing);

    // Subscribe Monthly
    final subscribeBtn = find.byKey(const Key('subscribe_monthly_button'));
    await tester.ensureVisible(subscribeBtn);
    await tester.pump(const Duration(milliseconds: 200));
    await tester.tap(subscribeBtn);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 600));

    // After subscribing: ad banner removed, Cloud Sync shows live status, PRO badge shown
    expect(find.byKey(const Key('callshield_ad_banner')), findsNothing);
    expect(find.descendant(of: settingsTab, matching: find.text('Connected · Google Drive')), findsOneWidget);
    await tester.drag(
      find.descendant(of: settingsTab, matching: find.byType(ListView)),
      const Offset(0, 600),
    );
    await tester.pump(const Duration(milliseconds: 200));
    expect(find.descendant(of: settingsTab, matching: find.text('Pyro Call Shield Pro (Active)')), findsOneWidget);
    expect(find.byType(ProBadge), findsWidgets);
    expect(find.descendant(of: find.byType(AppBar), matching: find.text('PRO')), findsOneWidget);
  });

  testWidgets('Light and Dark theme switching renders cleanly without exceptions', (tester) async {
    await _pumpApp(tester);
    await _tapTab(tester, 'Settings');

    final settingsTab = find.byType(SettingsTab);
    final settingsList = find.descendant(
      of: find.descendant(of: settingsTab, matching: find.byType(ListView)),
      matching: find.byType(Scrollable),
    );

    // Switch to Light theme
    final lightFinder = find.descendant(of: settingsTab, matching: find.text('Light'));
    await tester.scrollUntilVisible(lightFinder, 200, scrollable: settingsList);
    await Scrollable.ensureVisible(tester.element(lightFinder), alignment: 0.5);
    await tester.pump(const Duration(milliseconds: 200));
    await tester.tap(lightFinder);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
    expect(tester.takeException(), isNull);
    expect(tester.widget<MaterialApp>(find.byType(MaterialApp)).themeMode, ThemeMode.light);

    // Spot-check Shield tab in Light theme
    await _tapTab(tester, 'Shield');
    await tester.pump(const Duration(milliseconds: 200));
    expect(tester.takeException(), isNull);

    // Switch to Dark theme
    await _tapTab(tester, 'Settings');
    final darkFinder = find.descendant(of: settingsTab, matching: find.text('Dark'));
    await tester.scrollUntilVisible(darkFinder, 200, scrollable: settingsList);
    await Scrollable.ensureVisible(tester.element(darkFinder), alignment: 0.5);
    await tester.pump(const Duration(milliseconds: 200));
    await tester.tap(darkFinder);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
    expect(tester.takeException(), isNull);
    expect(tester.widget<MaterialApp>(find.byType(MaterialApp)).themeMode, ThemeMode.dark);

    // Spot-check Shield, Rules, and Activity tabs in Dark theme
    await _tapTab(tester, 'Shield');
    expect(tester.takeException(), isNull);
    await _tapTab(tester, 'Rules');
    expect(tester.takeException(), isNull);
    await _tapTab(tester, 'Activity');
    expect(tester.takeException(), isNull);
  });

  testWidgets('Enriched SettingsTab sections and interactive controls work cleanly', (tester) async {
    await _pumpApp(tester);
    await _tapTab(tester, 'Settings');

    final settingsTab = find.byType(SettingsTab);
    final settingsList = find.descendant(of: settingsTab, matching: find.byType(ListView));

    // Calls & Protection
    expect(find.descendant(of: settingsTab, matching: find.text('Calls & Protection')), findsOneWidget);
    expect(find.byKey(const Key('settings_notify_blocked_switch')), findsOneWidget);

    // Scroll down to Cloud & Data and Experience
    await tester.scrollUntilVisible(
      find.byKey(const Key('settings_log_retention_tile')),
      200,
      scrollable: find.descendant(of: settingsList, matching: find.byType(Scrollable)),
    );
    await tester.pump(const Duration(milliseconds: 200));
    expect(find.text('90 days'), findsOneWidget);

    // Open Call Log Retention sheet and switch to 30 days
    await tester.tap(find.byKey(const Key('settings_log_retention_tile')));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
    await tester.tap(find.text('30 days'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.text('30 days'), findsOneWidget);

    // Haptic Feedback switch
    await tester.scrollUntilVisible(
      find.byKey(const Key('settings_haptics_switch')),
      200,
      scrollable: find.descendant(of: settingsList, matching: find.byType(Scrollable)),
    );
    await tester.pump(const Duration(milliseconds: 200));
    await tester.tap(find.byKey(const Key('settings_haptics_switch')));
    await tester.pump(const Duration(milliseconds: 200));

    // Support & About -> Privacy & Terms sheet
    await tester.scrollUntilVisible(
      find.byKey(const Key('settings_privacy_tile')),
      200,
      scrollable: find.descendant(of: settingsList, matching: find.byType(Scrollable)),
    );
    await tester.pump(const Duration(milliseconds: 200));
    expect(find.text('Restore Subscription'), findsOneWidget);
    expect(find.text('App Version'), findsOneWidget);

    await tester.tap(find.byKey(const Key('settings_privacy_tile')));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
    expect(tester.takeException(), isNull);
  });

  testWidgets('ShieldOrb cycles telemetry, handles Expecting a Call exemption, and shows Weekly Peace-of-Mind', (tester) async {
    await _pumpApp(tester, initialLogs: _sampleSeedLogs());

    final shieldTab = find.byType(ShieldTab);

    // Initial rolling metric: SCORE
    expect(find.descendant(of: shieldTab, matching: find.text('SCORE')), findsOneWidget);

    // Advance 3s -> BLOCKED
    await tester.pump(const Duration(seconds: 3));
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.descendant(of: shieldTab, matching: find.text('BLOCKED')), findsOneWidget);

    // Advance 3s -> RULES
    await tester.pump(const Duration(seconds: 3));
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.descendant(of: shieldTab, matching: find.text('RULES')), findsOneWidget);

    // Advance 3s -> ENGINE (free tier)
    await tester.pump(const Duration(seconds: 3));
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.descendant(of: shieldTab, matching: find.text('ENGINE')), findsOneWidget);

    // Weekly Peace-of-Mind card (2 blocked/rejected calls in _sampleSeedLogs)
    final weeklyCard = find.byKey(const Key('weekly_peace_of_mind_card'));
    final shieldScrollable = find.descendant(
      of: find.descendant(of: shieldTab, matching: find.byType(ListView)),
      matching: find.byType(Scrollable),
    ).first;
    await tester.scrollUntilVisible(weeklyCard, 200, scrollable: shieldScrollable);
    await Scrollable.ensureVisible(tester.element(weeklyCard), alignment: 0.5);
    await tester.pump(const Duration(milliseconds: 200));
    expect(find.descendant(of: weeklyCard, matching: find.text('Weekly Peace-of-Mind')), findsOneWidget);
    expect(find.descendant(of: weeklyCard, matching: find.text('~4 min saved')), findsOneWidget);

    // Expecting a Call temporary exemption card
    final expectedCard = find.byKey(const Key('expected_call_card'));
    await Scrollable.ensureVisible(tester.element(expectedCard), alignment: 0.5);
    await tester.pump(const Duration(milliseconds: 200));
    await tester.tap(find.byKey(const Key('exempt_30_chip')));
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.descendant(of: expectedCard, matching: find.text('Unknown calls allowed · 30m')), findsOneWidget);
    expect(find.text('EXEMPT MODE'), findsOneWidget);
    expect(find.byKey(const Key('shield_orb_readout_exempt')), findsOneWidget);

    await tester.tap(find.byKey(const Key('exempt_60_chip')));
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.descendant(of: expectedCard, matching: find.text('Unknown calls allowed · 60m')), findsOneWidget);

    await tester.tap(find.byKey(const Key('exempt_off_chip')));
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.text('LIVE DEFENSE'), findsOneWidget);
    expect(find.text('Unknown calls allowed · 60m'), findsNothing);

    // Pausing shows PAUSED readout inside orb
    await Scrollable.ensureVisible(
      tester.element(find.byKey(const Key('shield_master_switch'))),
      alignment: 0.5,
    );
    await tester.pump(const Duration(milliseconds: 200));
    await tester.tap(find.byKey(const Key('shield_master_switch')));
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.byKey(const Key('shield_orb_readout_paused')), findsOneWidget);
  });

  testWidgets('Number Lookup sheet and foolproof RulesTab presets work cleanly', (tester) async {
    await _pumpApp(tester);

    // 1. Expecting a Call card is immediately visible above the fold on 430x932
    final expectedCardRect = tester.getRect(find.byKey(const Key('expected_call_card')));
    expect(expectedCardRect.top, greaterThanOrEqualTo(0));
    expect(expectedCardRect.bottom, lessThanOrEqualTo(932));

    // 2. Open Phone Number Lookup sheet from AppBar
    await tester.tap(find.byKey(const Key('appbar_lookup_button')));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));

    await tester.enterText(find.byKey(const Key('lookup_phone_input')), '+1 415 555 0194');
    await tester.tap(find.byKey(const Key('lookup_submit_button')));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));

    expect(find.byKey(const Key('lookup_result_card')), findsOneWidget);
    expect(find.byKey(const Key('lookup_allow_button')), findsOneWidget);
    expect(find.byKey(const Key('lookup_block_button')), findsOneWidget);

    // Tap Block to save rule & close sheet
    await tester.tap(find.byKey(const Key('lookup_block_button')));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.byKey(const Key('lookup_result_card')), findsNothing);

    // 3. RulesTab foolproof controls: Time Window summary, Frequency presets, Dual-SIM hints
    await _tapTab(tester, 'Rules');
    final rulesTab = find.byType(RulesTab);

    // Enable Call Frequency Filter (3rd switch) if currently off so preset chips show
    final ruleSwitches = find.descendant(of: rulesTab, matching: find.byType(Switch));
    if (find.byKey(const Key('freq_preset_gentle')).evaluate().isEmpty) {
      await tester.tap(ruleSwitches.at(2));
      await tester.pump(const Duration(milliseconds: 300));
    }

    expect(find.descendant(of: rulesTab, matching: find.textContaining('Blocks repeat unknown calls within')), findsOneWidget);

    await Scrollable.ensureVisible(tester.element(find.byKey(const Key('freq_preset_gentle'))), alignment: 0.5);
    await tester.pump(const Duration(milliseconds: 200));
    await tester.tap(find.byKey(const Key('freq_preset_gentle')));
    await tester.pump(const Duration(milliseconds: 200));
    expect(find.descendant(of: rulesTab, matching: find.text('7 reports')), findsOneWidget);

    await tester.tap(find.byKey(const Key('freq_preset_balanced')));
    await tester.pump(const Duration(milliseconds: 200));
    expect(find.descendant(of: rulesTab, matching: find.text('5 reports')), findsOneWidget);

    await tester.tap(find.byKey(const Key('freq_preset_strict')));
    await tester.pump(const Duration(milliseconds: 200));
    expect(find.descendant(of: rulesTab, matching: find.text('2 reports')), findsOneWidget);

    // Dual-SIM Slot Policies hints (enable 4th switch if currently off)
    final sim1Pill = find.descendant(of: rulesTab, matching: find.text('SIM 1'));
    final rulesScrollable = find.descendant(
      of: find.descendant(of: rulesTab, matching: find.byType(ListView)),
      matching: find.byType(Scrollable),
    );
    await tester.scrollUntilVisible(ruleSwitches.at(3), 200, scrollable: rulesScrollable);
    await Scrollable.ensureVisible(tester.element(ruleSwitches.at(3)), alignment: 0.5);
    await tester.pump(const Duration(milliseconds: 200));
    if (sim1Pill.evaluate().isEmpty) {
      await tester.tap(ruleSwitches.at(3));
      await tester.pump(const Duration(milliseconds: 300));
    }
    await Scrollable.ensureVisible(tester.element(sim1Pill), alignment: 0.5);
    await tester.pump(const Duration(milliseconds: 200));
    await tester.tap(sim1Pill);
    await tester.pump(const Duration(milliseconds: 200));
    expect(find.descendant(of: rulesTab, matching: find.text('Only SIM 1 is screened')), findsOneWidget);
  });

  testWidgets('Country Databases, Lookup Plugins, and Community defense note render cleanly', (tester) async {
    await _pumpApp(tester);
    await _tapTab(tester, 'Settings');

    final settingsTab = find.byType(SettingsTab);
    final settingsScrollable = find.descendant(
      of: find.descendant(of: settingsTab, matching: find.byType(ListView)),
      matching: find.byType(Scrollable),
    );

    // Country Databases sheet
    final countryTile = find.byKey(const Key('settings_country_db_tile'));
    await tester.scrollUntilVisible(countryTile, 200, scrollable: settingsScrollable);
    await Scrollable.ensureVisible(tester.element(countryTile), alignment: 0.5);
    await tester.pump(const Duration(milliseconds: 200));
    await tester.tap(countryTile);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));

    expect(find.byKey(const Key('country_search_input')), findsOneWidget);
    await tester.enterText(find.byKey(const Key('country_search_input')), 'United States');
    await tester.pump(const Duration(milliseconds: 200));
    expect(find.byKey(const Key('country_row_US')), findsOneWidget);
    Navigator.of(tester.element(find.byKey(const Key('country_search_input')))).pop();
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));

    // Lookup Plugins sheet
    final pluginsTile = find.byKey(const Key('settings_plugins_tile'));
    await tester.scrollUntilVisible(pluginsTile, 200, scrollable: settingsScrollable);
    await Scrollable.ensureVisible(tester.element(pluginsTile), alignment: 0.5);
    await tester.pump(const Duration(milliseconds: 200));
    await tester.tap(pluginsTile);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));

    expect(find.byKey(const Key('plugin_url_input')), findsOneWidget);
    expect(find.byKey(const Key('plugin_add_button')), findsOneWidget);
    expect(find.text('No plugins installed yet'), findsOneWidget);
    Navigator.of(tester.element(find.byKey(const Key('plugin_url_input')))).pop();
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));

    // Community defense auto-upload transparency note (no opt-out toggle)
    final communityNote = find.text(
      'Community defense: blocked & reported numbers automatically strengthen shared protection.',
    );
    await tester.scrollUntilVisible(communityNote, 200, scrollable: settingsScrollable);
    expect(communityNote, findsOneWidget);
    expect(find.textContaining('Opt out'), findsNothing);
    expect(find.textContaining('opt-out'), findsNothing);
  });

  testWidgets('Weekly Receipt sheet switches all 4 styles, shuffles quote, and gates Champagne Gold', (tester) async {
    await _pumpApp(tester, initialLogs: _sampleSeedLogs());

    final shieldTab = find.byType(ShieldTab);
    final shieldScrollable = find.descendant(
      of: find.descendant(of: shieldTab, matching: find.byType(ListView)),
      matching: find.byType(Scrollable),
    ).first;
    final shareBtn = find.byKey(const Key('weekly_receipt_share_button'));
    await tester.scrollUntilVisible(shareBtn, 200, scrollable: shieldScrollable);
    await Scrollable.ensureVisible(tester.element(shareBtn), alignment: 0.5);
    await tester.pump(const Duration(milliseconds: 200));
    await tester.tap(shareBtn);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 600));

    // Default style controls present
    expect(find.byKey(const Key('receipt_style_thermal')), findsOneWidget);
    expect(find.byKey(const Key('receipt_style_obsidian')), findsOneWidget);
    expect(find.byKey(const Key('receipt_style_modern')), findsOneWidget);
    expect(find.byKey(const Key('receipt_style_gold')), findsOneWidget);
    expect(find.byKey(const Key('receipt_shuffle_quote')), findsOneWidget);
    expect(find.byKey(const Key('receipt_share_button')), findsOneWidget);

    // Free tier: Thermal -> Share Card
    await tester.tap(find.byKey(const Key('receipt_style_thermal')));
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.text('Share Card'), findsOneWidget);
    expect(find.text('PROTECTED'), findsOneWidget);

    // Switch through Obsidian Tech & Modern Minimal
    await Scrollable.ensureVisible(tester.element(find.byKey(const Key('receipt_style_obsidian'))), alignment: 0.5);
    await tester.pump(const Duration(milliseconds: 150));
    await tester.tap(find.byKey(const Key('receipt_style_obsidian')));
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.text('Share Card'), findsOneWidget);

    await Scrollable.ensureVisible(tester.element(find.byKey(const Key('receipt_style_modern'))), alignment: 0.5);
    await tester.pump(const Duration(milliseconds: 150));
    await tester.tap(find.byKey(const Key('receipt_style_modern')));
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.text('Share Card'), findsOneWidget);

    // Shuffle quote
    await tester.tap(find.byKey(const Key('receipt_shuffle_quote')));
    await tester.pump(const Duration(milliseconds: 300));

    // Champagne Gold is PRO exclusive on Free tier
    await Scrollable.ensureVisible(tester.element(find.byKey(const Key('receipt_style_gold'))), alignment: 0.5);
    await tester.pump(const Duration(milliseconds: 150));
    await tester.tap(find.byKey(const Key('receipt_style_gold')));
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.text('Unlock with Pro'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
