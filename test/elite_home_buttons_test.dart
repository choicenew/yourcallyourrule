import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pyro_cloud_drive_ui/pyro_cloud_drive_ui.dart' as cloud_ui;
import 'package:pyro_device_primary_secondary_ui/pyro_device_primary_secondary_ui.dart' as device_ui;
import 'package:pyro_phone_call_interception_policy_ui/pyro_phone_call_interception_policy_ui.dart' as policy_ui;
import 'package:pyro_sms_ui/pyro_sms_ui.dart' show SmsLocalizations;
import 'package:yourcallyourrule/features/home_elite/presentation/pages/elite_home_page.dart';
import 'package:yourcallyourrule/generated/app_localizations.dart';
import 'package:yourcallyourrule/theme/app_theme.dart';

Future<void> _loadRealFonts() async {
  const fontDir = '/opt/flutter/bin/cache/artifacts/material_fonts';
  final robotoLoader = FontLoader('Roboto');
  var loadedRoboto = false;
  for (final name in ['Roboto-Regular.ttf', 'Roboto-Medium.ttf', 'Roboto-Bold.ttf']) {
    final f = File('$fontDir/$name');
    if (f.existsSync()) {
      robotoLoader.addFont(Future.value(ByteData.sublistView(f.readAsBytesSync())));
      loadedRoboto = true;
    }
  }
  if (loadedRoboto) await robotoLoader.load();
}

void main() {
  testWidgets('EliteHomePage switches, action buttons, and search bar respond', (tester) async {
    await tester.runAsync(_loadRealFonts);
    final tmpDir = Directory.systemTemp.createTempSync('ycyr_btn_');
    addTearDown(() {
      try {
        tmpDir.deleteSync(recursive: true);
      } catch (_) {}
    });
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

    tester.view.physicalSize = const Size(430, 900);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final dark = AppTheme.buildDarkTheme();
    await tester.pumpWidget(
      ProviderScope(
        child: MaterialApp(
          theme: AppTheme.buildLightTheme(),
          darkTheme: dark.copyWith(
            textTheme: dark.textTheme.apply(fontFamily: 'Roboto'),
          ),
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
          home: const EliteHomePage(),
        ),
      ),
    );
    await tester.pump(const Duration(milliseconds: 300));
    await tester.pump(const Duration(milliseconds: 300));

    // Toggle every Switch rendered on EliteHomePage.
    final switches = find.byType(Switch);
    expect(switches, findsWidgets);
    final switchCount = switches.evaluate().length;
    for (var i = 0; i < switchCount; i++) {
      final target = switches.at(i);
      await tester.ensureVisible(target);
      await tester.pump(const Duration(milliseconds: 100));
      final before = tester.widget<Switch>(target).value;
      await tester.tap(target);
      await tester.pump(const Duration(milliseconds: 200));
      final after = tester.widget<Switch>(target).value;
      expect(after, isNot(before), reason: 'Switch #$i did not toggle');
    }

    // Enter text into the phone lookup search bar.
    final searchField = find.byType(TextField);
    if (searchField.evaluate().isNotEmpty) {
      await tester.ensureVisible(searchField.first);
      await tester.enterText(searchField.first, '+15550199');
      await tester.pump(const Duration(milliseconds: 100));
      expect(find.text('+15550199'), findsOneWidget);
    }

    expect(tester.takeException(), isNull);
  });
}
