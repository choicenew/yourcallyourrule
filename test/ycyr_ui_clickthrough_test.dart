import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pyro_cloud_drive_ui/pyro_cloud_drive_ui.dart' as cloud_ui;
import 'package:pyro_device_primary_secondary_ui/pyro_device_primary_secondary_ui.dart' as device_ui;
import 'package:pyro_phone_call_interception_policy_ui/pyro_phone_call_interception_policy_ui.dart' as policy_ui;
import 'package:pyro_sms_ui/pyro_sms_ui.dart' show SmsLocalizations;
import 'package:yourcallyourrule/features/cloud_drive/pages/backup_restore_page.dart';
import 'package:yourcallyourrule/features/cloud_drive/pages/cloud_settings_page.dart';
import 'package:yourcallyourrule/features/phone_history/pages/call_history_page.dart';
import 'package:yourcallyourrule/features/phone_rules/pages/rule_management_page.dart';
import 'package:yourcallyourrule/features/settings/pages/settings_page.dart';
import 'package:yourcallyourrule/generated/app_localizations.dart';
import 'package:yourcallyourrule/theme/app_theme.dart';

Widget _wrapPage(Widget page) {
  return ProviderScope(
    child: MaterialApp(
      theme: AppTheme.buildLightTheme(),
      darkTheme: AppTheme.buildDarkTheme(),
      themeMode: ThemeMode.dark,
      locale: const Locale('en'),
      localizationsDelegates: [
        AppLocalizations.delegate,
        SmsLocalizations.delegate,
        policy_ui.AppLocalizations.delegate,
        cloud_ui.AppLocalizations.delegate,
        device_ui.AppLocalizations.delegate,
        ...GlobalMaterialLocalizations.delegates,
      ],
      supportedLocales: AppLocalizations.supportedLocales,
      home: page,
    ),
  );
}

void main() {
  late Directory tmpDir;

  setUp(() {
    tmpDir = Directory.systemTemp.createTempSync('ycyr_ui_click_');
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
      const MethodChannel('plugins.flutter.io/path_provider'),
      (MethodCall call) async => tmpDir.path,
    );
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
      const MethodChannel('plugins.flutter.io/shared_preferences'),
      (MethodCall call) async => call.method == 'getAll' ? <String, Object>{} : true,
    );
  });

  tearDown(() {
    try {
      tmpDir.deleteSync(recursive: true);
    } catch (_) {}
  });

  Future<void> pumpAndVerify(WidgetTester tester, Widget page, String name) async {
    tester.view.physicalSize = const Size(430, 932);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final errors = <String>[];
    final prevOnError = FlutterError.onError;
    FlutterError.onError = (FlutterErrorDetails details) {
      errors.add(details.exceptionAsString());
    };

    try {
      await tester.pumpWidget(_wrapPage(page));
      await tester.pump(const Duration(milliseconds: 300));
      await tester.pump(const Duration(milliseconds: 300));

      final thrown = tester.takeException();
      if (thrown != null) errors.add('takeException: $thrown');
    } finally {
      FlutterError.onError = prevOnError;
    }

    expect(
      errors,
      isEmpty,
      reason: '$name rendered with errors:\n${errors.join('\n')}',
    );
  }

  testWidgets('CloudSettingsPage renders without errors', (tester) async {
    await pumpAndVerify(tester, const CloudSettingsPage(), 'CloudSettingsPage');
  });

  testWidgets('BackupRestorePage renders without errors', (tester) async {
    await pumpAndVerify(tester, const BackupRestorePage(), 'BackupRestorePage');
  });

  testWidgets('SettingsPage renders without errors', (tester) async {
    await pumpAndVerify(tester, const SettingsPage(), 'SettingsPage');
  });

  testWidgets('RuleManagementPage renders without errors', (tester) async {
    await pumpAndVerify(tester, const RuleManagementPage(), 'RuleManagementPage');
  });

  testWidgets('CallHistoryPage renders without errors', (tester) async {
    await pumpAndVerify(tester, const CallHistoryPage(), 'CallHistoryPage');
  });
}
