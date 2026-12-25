import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yourcallyourrule/apps/callshield/callshield_app.dart';
import 'package:yourcallyourrule/theme/app_theme.dart';
import 'package:yourcallyourrule/theme/theme_provider.dart';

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

Future<void> _savePng(WidgetTester tester, GlobalKey key, String path) async {
  await tester.pumpAndSettle();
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

void main() {
  testWidgets('capture real YourCallYourRule CallShield UI screenshots', (tester) async {
    await tester.runAsync(_loadRealFonts);
    tester.view.physicalSize = const Size(430, 900);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final outDir = '${Directory.current.path}/docs/screenshots';
    final key = GlobalKey();

    // 1. Dark Shield, History, Settings
    await tester.pumpWidget(
      ProviderScope(
        child: RepaintBoundary(
          key: key,
          child: MaterialApp(
            title: 'Pyro Call Shield',
            debugShowCheckedModeBanner: false,
            themeMode: ThemeMode.dark,
            theme: _withTestFonts(AppTheme.lightTheme),
            darkTheme: _withTestFonts(AppTheme.darkTheme),
            home: const CallShieldHomePage(),
          ),
        ),
      ),
    );
    await _savePng(tester, key, '$outDir/callshield_shield_dark.png');

    await tester.tap(find.text('History'));
    await _savePng(tester, key, '$outDir/callshield_history_dark.png');

    await tester.tap(find.text('Settings'));
    await _savePng(tester, key, '$outDir/callshield_settings_dark.png');

    // 2. Light Shield
    await tester.pumpWidget(
      ProviderScope(
        child: RepaintBoundary(
          key: key,
          child: MaterialApp(
            title: 'Pyro Call Shield',
            debugShowCheckedModeBanner: false,
            themeMode: ThemeMode.light,
            theme: _withTestFonts(AppTheme.lightTheme),
            darkTheme: _withTestFonts(AppTheme.darkTheme),
            home: const CallShieldHomePage(key: ValueKey('light')),
          ),
        ),
      ),
    );
    await _savePng(tester, key, '$outDir/callshield_shield_light.png');

    for (final name in [
      'callshield_shield_dark.png',
      'callshield_history_dark.png',
      'callshield_settings_dark.png',
      'callshield_shield_light.png',
    ]) {
      final f = File('$outDir/$name');
      expect(f.existsSync(), isTrue, reason: 'missing $name');
      expect(f.lengthSync(), greaterThan(1024), reason: '$name too small');
    }
  }, skip: Platform.environment['CAPTURE_SCREENSHOTS'] != '1');
}
