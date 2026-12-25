import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/rendering.dart';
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

  final cjkFile = File('/usr/share/fonts/opentype/noto/NotoSansCJK-Regular.ttc');
  if (cjkFile.existsSync()) {
    final cjkLoader = FontLoader('NotoSansCJK');
    cjkLoader.addFont(Future.value(ByteData.sublistView(cjkFile.readAsBytesSync())));
    await cjkLoader.load();
  }

  final iconFile = File('$fontDir/MaterialIcons-Regular.otf');
  if (iconFile.existsSync()) {
    final iconLoader = FontLoader('MaterialIcons');
    iconLoader.addFont(Future.value(ByteData.sublistView(iconFile.readAsBytesSync())));
    await iconLoader.load();
  }
}

ThemeData _withTestFonts(ThemeData base) {
  return base.copyWith(
    textTheme: base.textTheme.apply(
      fontFamily: 'Roboto',
      fontFamilyFallback: const ['NotoSansCJK'],
    ),
    appBarTheme: base.appBarTheme.copyWith(
      titleTextStyle: (base.appBarTheme.titleTextStyle ?? const TextStyle(fontSize: 20, fontWeight: FontWeight.w600))
          .copyWith(
        fontFamily: 'Roboto',
        fontFamilyFallback: const ['NotoSansCJK'],
        color: base.colorScheme.onSurface,
      ),
    ),
  );
}

Future<void> _savePng(WidgetTester tester, GlobalKey key, String path) async {
  await tester.pump(const Duration(milliseconds: 250));
  await tester.pump(const Duration(milliseconds: 250));
  await tester.runAsync(() async {
    final boundary = key.currentContext!.findRenderObject()! as RenderRepaintBoundary;
    final image = await boundary.toImage(pixelRatio: 2.0);
    final byteData = await image.toByteData(format: ui.ImageByteFormat.png);
    final file = File(path);
    file.parent.createSync(recursive: true);
    file.writeAsBytesSync(byteData!.buffer.asUint8List());
    image.dispose();
  });
}

void main() {
  testWidgets('render real main YourCallYourRule EliteHomePage (dark & light)', (tester) async {
    await tester.runAsync(_loadRealFonts);
    final tmpDir = Directory.systemTemp.createTempSync('ycyr_shot_');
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

    final outDir = '${Directory.current.path}/docs/screenshots';
    final key = GlobalKey();
    final delegates = <LocalizationsDelegate<dynamic>>[
      AppLocalizations.delegate,
      SmsLocalizations.delegate,
      policy_ui.AppLocalizations.delegate,
      cloud_ui.AppLocalizations.delegate,
      device_ui.AppLocalizations.delegate,
      ...GlobalMaterialLocalizations.delegates,
    ];

    // 1. Dark EliteHomePage
    await tester.pumpWidget(
      ProviderScope(
        child: RepaintBoundary(
          key: key,
          child: MaterialApp(
            title: 'Your Call Your Rule',
            debugShowCheckedModeBanner: false,
            themeMode: ThemeMode.dark,
            theme: _withTestFonts(AppTheme.buildLightTheme()),
            darkTheme: _withTestFonts(AppTheme.buildDarkTheme()),
            localizationsDelegates: delegates,
            supportedLocales: AppLocalizations.supportedLocales,
            locale: const Locale('en'),
            home: const EliteHomePage(key: ValueKey('elite_dark')),
          ),
        ),
      ),
    );
    await _savePng(tester, key, '$outDir/ycyr_elite_home_dark.png');

    // 2. Light EliteHomePage
    await tester.pumpWidget(
      ProviderScope(
        child: RepaintBoundary(
          key: key,
          child: MaterialApp(
            title: 'Your Call Your Rule',
            debugShowCheckedModeBanner: false,
            themeMode: ThemeMode.light,
            theme: _withTestFonts(AppTheme.buildLightTheme()),
            darkTheme: _withTestFonts(AppTheme.buildDarkTheme()),
            localizationsDelegates: delegates,
            supportedLocales: AppLocalizations.supportedLocales,
            locale: const Locale('en'),
            home: const EliteHomePage(key: ValueKey('elite_light')),
          ),
        ),
      ),
    );
    await _savePng(tester, key, '$outDir/ycyr_elite_home_light.png');

    // 3. Chinese EliteHomePage (Dark)
    await tester.pumpWidget(
      ProviderScope(
        child: RepaintBoundary(
          key: key,
          child: MaterialApp(
            title: 'Your Call Your Rule',
            debugShowCheckedModeBanner: false,
            themeMode: ThemeMode.dark,
            theme: _withTestFonts(AppTheme.buildLightTheme()),
            darkTheme: _withTestFonts(AppTheme.buildDarkTheme()),
            localizationsDelegates: delegates,
            supportedLocales: AppLocalizations.supportedLocales,
            locale: const Locale('zh'),
            home: const EliteHomePage(key: ValueKey('elite_zh')),
          ),
        ),
      ),
    );
    await _savePng(tester, key, '$outDir/ycyr_elite_home_zh.png');

    for (final name in [
      'ycyr_elite_home_dark.png',
      'ycyr_elite_home_light.png',
      'ycyr_elite_home_zh.png',
    ]) {
      final f = File('$outDir/$name');
      expect(f.existsSync(), isTrue, reason: 'missing $name');
      expect(f.lengthSync(), greaterThan(1024), reason: '$name too small');
    }
  }, skip: Platform.environment['CAPTURE_SCREENSHOTS'] != '1');
}
