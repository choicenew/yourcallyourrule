import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:pyro_phone_lookup_plugin_driver/pyro_phone_lookup_plugin_driver.dart';
import 'package:pyro_phone_lookup_plugin_protocol/pyro_phone_lookup_plugin_protocol.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const pluginsHtmlDir = '/home/antigravity/choicenew/yourcallrule/plugins html';
  const pluginsStdDir = '/home/antigravity/choicenew/yourcallrule/plugins_standard';

  group('PhoneLookupJsModule payload normalization', () {
    test('normalizes JSON string, single-element List, and Map payloads', () {
      expect(
        PhoneLookupJsModule.normalizePayload('{"url":"https://example.com","method":"GET"}'),
        {'url': 'https://example.com', 'method': 'GET'},
      );
      expect(
        PhoneLookupJsModule.normalizePayload(['{"requestId":"r1","success":true}']),
        {'requestId': 'r1', 'success': true},
      );
      expect(
        PhoneLookupJsModule.normalizePayload({'pluginId': 'p1'}),
        {'pluginId': 'p1'},
      );
      expect(
        PhoneLookupJsModule.normalizeLogMessage('"[test] hello"'),
        '[test] hello',
      );
    });
  });

  group('PhoneLookupPluginLoader & Manifest / SHA-256 verification', () {
    test('loads standard manifest.json + source.js directory and verifies SHA-256', () async {
      final tempDir = await Directory.systemTemp.createTemp('phone_lookup_std_');
      addTearDown(() => tempDir.delete(recursive: true));

      final sourceFile = File('$pluginsHtmlDir/callfilter.js');
      expect(sourceFile.existsSync(), isTrue);
      final script = await sourceFile.readAsString();
      final digest = PhoneLookupPluginLoader.computeSha256(script);

      await File('${tempDir.path}/source.js').writeAsString(script);
      await File('${tempDir.path}/manifest.json').writeAsString(
        jsonEncode({
          'schemaVersion': '1.0.0',
          'id': 'callfilterPlugin',
          'name': 'Call Filter (Regex)',
          'version': '6.1.6',
          'protocol': 'phone_lookup_js',
          'contentType': 'phone_lookup',
          'entry': 'source.js',
          'countryCode': 'GLOBAL',
          'strategy': 'direct',
          'channels': ['httpFetch', 'PluginResultChannel', 'TestPageChannel', 'Log'],
          'requiresApiKey': false,
          'checksumSha256': digest,
          'description': 'CallFilter test package',
          'isEnabled': true,
        }),
      );

      const loader = PhoneLookupPluginLoader();
      final pkg = await loader.loadFromDirectory(tempDir.path);
      expect(pkg.id, 'callfilterPlugin');
      expect(pkg.manifest.checksumSha256, digest);
      expect(pkg.scriptContent, script);
    });

    test('throws PhoneLookupChecksumException when source.js is tampered', () async {
      final tempDir = await Directory.systemTemp.createTemp('phone_lookup_tampered_');
      addTearDown(() => tempDir.delete(recursive: true));

      const originalScript = '// original';
      final validSha = PhoneLookupPluginLoader.computeSha256(originalScript);

      await File('${tempDir.path}/source.js').writeAsString('// tampered script');
      await File('${tempDir.path}/manifest.json').writeAsString(
        jsonEncode({
          'schemaVersion': '1.0.0',
          'id': 'tamperedPlugin',
          'name': 'Tampered Plugin',
          'version': '1.0.0',
          'protocol': 'phone_lookup_js',
          'contentType': 'phone_lookup',
          'entry': 'source.js',
          'checksumSha256': validSha,
        }),
      );

      const loader = PhoneLookupPluginLoader();
      await expectLater(
        () => loader.loadFromDirectory(tempDir.path),
        throwsA(isA<PhoneLookupChecksumException>()),
      );
    });

    test('throws PhoneLookupManifestException on invalid manifest or path traversal entry', () async {
      final tempDir = await Directory.systemTemp.createTemp('phone_lookup_bad_manifest_');
      addTearDown(() => tempDir.delete(recursive: true));

      await File('${tempDir.path}/manifest.json').writeAsString(
        jsonEncode({
          'id': 'evilPlugin',
          'name': 'Evil Plugin',
          'entry': '../../etc/passwd',
          'protocol': 'phone_lookup_js',
          'contentType': 'phone_lookup',
        }),
      );

      const loader = PhoneLookupPluginLoader();
      await expectLater(
        () => loader.loadFromDirectory(tempDir.path),
        throwsA(isA<PhoneLookupManifestException>()),
      );
    });

    test('synthesizes manifest from legacy single-file .js plugins', () async {
      const loader = PhoneLookupPluginLoader();

      final slicklyFile = File('$pluginsHtmlDir/slickly CN.js');
      expect(slicklyFile.existsSync(), isTrue);
      final slicklyPkg = await loader.loadFromFile(slicklyFile.path);
      expect(slicklyPkg.manifest.id, 'slicklyCnPhoneNumberPlugin');
      expect(slicklyPkg.manifest.countryCode, 'CN');
      expect(slicklyPkg.manifest.strategy, 'direct');
      expect(slicklyPkg.manifest.requiresApiKey, isFalse);
      expect(slicklyPkg.manifest.channels, containsAll(['httpFetch', 'PluginResultChannel', 'TestPageChannel', 'Log']));
      expect(slicklyPkg.manifest.checksumSha256.length, 64);

      final tellowsFile = File('$pluginsHtmlDir/tellows_api.js');
      expect(tellowsFile.existsSync(), isTrue);
      final tellowsPkg = await loader.loadFromFile(tellowsFile.path);
      expect(tellowsPkg.manifest.id, 'tellowsPlugin');
      expect(tellowsPkg.manifest.requiresApiKey, isTrue);
      expect(tellowsPkg.manifest.channels, contains('RequestChannel'));
    });
  });

  group('Real QuickJS Integration Tests (yourcallrule/plugins html)', () {
    test('executes standard directory (callfilter.js + manifest.json + SHA-256) and cleans up runtime', () async {
      final tempDir = await Directory.systemTemp.createTemp('qjs_callfilter_');
      addTearDown(() => tempDir.delete(recursive: true));

      final script = await File('$pluginsHtmlDir/callfilter.js').readAsString();
      final sha = PhoneLookupPluginLoader.computeSha256(script);

      await File('${tempDir.path}/source.js').writeAsString(script);
      await File('${tempDir.path}/manifest.json').writeAsString(
        jsonEncode({
          'schemaVersion': '1.0.0',
          'id': 'callfilterPlugin',
          'name': 'Call Filter (Regex)',
          'version': '6.1.6',
          'protocol': 'phone_lookup_js',
          'contentType': 'phone_lookup',
          'entry': 'source.js',
          'countryCode': 'GLOBAL',
          'strategy': 'direct',
          'channels': ['httpFetch', 'PluginResultChannel', 'TestPageChannel', 'Log'],
          'requiresApiKey': false,
          'checksumSha256': sha,
          'description': 'Queries callfilter.app',
          'isEnabled': true,
        }),
      );

      final capturedLogs = <String>[];
      final driver = JsPhoneLookupPluginDriver(
        onLog: capturedLogs.add,
        httpFetcher: (request) async {
          expect(request.url, 'https://callfilter.app/18005550199');
          return const PhoneLookupHttpResponse(
            statusCode: 200,
            body: '''
              <html><body>
                <span style="color:#000">Report, Scam call</span>
                <span id="region">California</span>
                <ul><li class="active">12x</li></ul>
              </body></html>
            ''',
          );
        },
      );

      final result = await driver.executePluginDirectory(
        tempDir.path,
        '18005550199',
      );

      expect(result, isNotNull);
      expect(result!.phoneNumber, '18005550199');
      expect(result.sourceLabel, 'Scam call');
      expect(result.predefinedLabel, 'Fraud Scam Likely');
      expect(result.province, 'California');
      expect(result.count, 12);
      expect(result.actionName, 'block');
      expect(capturedLogs, isNotEmpty);
      expect(driver.activeRuntimeCount, 0);
    });

    test('executes legacy slickly CN.js via executePluginPackageDetailed and captures all 4 channels', () async {
      final script = await File('$pluginsHtmlDir/slickly CN.js').readAsString();
      const loader = PhoneLookupPluginLoader();
      final pkg = loader.loadFromLegacyScript(script, fileName: 'slickly CN.js');

      final driver = JsPhoneLookupPluginDriver(
        httpFetcher: (request) async {
          expect(request.url, 'https://slick.ly/cn/13800138000');
          return const PhoneLookupHttpResponse(
            statusCode: 200,
            body: '''
              <html><body>
                <span class="summary-result">危险</span>
                <div class="keywords"><span>诈骗</span></div>
                <div>注释 (25)</div>
                <div class="basic"><span>广东省深圳市 (中国)</span></div>
                <span class="negative-count">18</span>
                <span class="positive-count">1</span>
                <div class="content"><p>注意防骗</p></div>
              </body></html>
            ''',
          );
        },
      );

      final detailed = await driver.executePluginPackageDetailed(pkg, '13800138000');

      expect(detailed.resolvedPluginId, 'slicklyCnPhoneNumberPlugin');
      expect(detailed.testPageEvents, isNotEmpty);
      expect(detailed.testPageEvents.first['type'], 'pluginLoaded');
      expect(detailed.testPageEvents.first['pluginId'], 'slicklyCnPhoneNumberPlugin');
      expect(detailed.httpRequests, hasLength(1));
      expect(detailed.logs, isNotEmpty);
      expect(detailed.data, isNotNull);
      expect(detailed.data!.predefinedLabel, 'Risk');
      expect(detailed.data!.count, 25);
      expect(detailed.data!.province, '广东省');
      expect(detailed.data!.city, '深圳市');
      expect(detailed.data!.actionName, 'block');
      expect(driver.activeRuntimeCount, 0);
    });

    test('executes legacy bd action.js via PhoneLookupPluginDriver.executePluginScript', () async {
      final script = await File('$pluginsHtmlDir/bd action.js').readAsString();
      final driver = JsPhoneLookupPluginDriver(
        httpFetcher: (request) async {
          expect(request.url, contains('baidu.com/s?wd=10086'));
          return const PhoneLookupHttpResponse(
            statusCode: 200,
            body: '''
              <html><body>
                <div class="op_mobilephone_label_box">
                  <div class="op_mobilephone_label">标记：客服热线</div>
                  <div>归属地：北京 北京 移动</div>
                </div>
              </body></html>
            ''',
          );
        },
      );

      final data = await driver.executePluginScript(script, '10086');
      expect(data, isNotNull);
      expect(data!.sourceLabel, '客服热线');
      expect(data.predefinedLabel, 'Customer Service');
      expect(data.province, '北京');
      expect(data.city, '北京');
      expect(data.carrier, '移动');
      expect(data.actionName, 'allow');
      expect(driver.activeRuntimeCount, 0);
    });

    test('executes legacy tellows_api.js (RequestChannel alias + URLSearchParams shim + XML parsing)', () async {
      final script = await File('$pluginsHtmlDir/tellows_api.js').readAsString();
      const loader = PhoneLookupPluginLoader();
      final pkg = loader.loadFromLegacyScript(script, fileName: 'tellows_api.js');

      final driver = JsPhoneLookupPluginDriver(
        httpFetcher: (request) async {
          expect(request.url, contains('tellows.de/basic/num/'));
          expect(request.url, contains('apikey=test_key_123'));
          expect(request.url, contains('country=de'));
          return const PhoneLookupHttpResponse(
            statusCode: 200,
            body: '<tellows><score>8</score><caller>Spam Bot</caller><num>030123456</num></tellows>',
          );
        },
      );

      final data = await driver.executePluginPackage(
        pkg,
        '030123456',
        configOverride: {'api_key': 'test_key_123', 'country': 'de'},
      );

      expect(data, isNotNull);
      expect(data!.name, 'Spam Bot');
      expect(data.phoneNumber, '030123456');
      expect(data.count, 8);
      expect(data.predefinedLabel, 'Spam Likely');
      expect(data.actionName, 'block');
      expect(driver.activeRuntimeCount, 0);
    });

    test('executes standardized plugin from yourcallrule/plugins_standard if available', () async {
      final sooDir = Directory('$pluginsStdDir/sooPhoneNumberPlugin');
      if (!sooDir.existsSync()) return;

      final driver = JsPhoneLookupPluginDriver(
        httpFetcher: (request) async {
          expect(request.url, contains('so.com/s?q=4008001234'));
          return const PhoneLookupHttpResponse(
            statusCode: 200,
            body: '<div>疑似为骚扰电话！被<b>9</b>位用户标记</div>',
          );
        },
      );

      final data = await driver.executePluginDirectory(sooDir.path, '4008001234');
      expect(data, isNotNull);
      expect(data!.sourceLabel, '骚扰');
      expect(data.count, 9);
      expect(driver.activeRuntimeCount, 0);
    });

    test('ensures runtime isolation and disposal even on SHA-256 mismatch or JS runtime error', () async {
      final driver = JsPhoneLookupPluginDriver();

      const badChecksumPkg = PhoneLookupPluginPackage(
        manifest: PhoneLookupPluginManifest(
          id: 'badChecksum',
          name: 'Bad Checksum',
          checksumSha256: '0000000000000000000000000000000000000000000000000000000000000000',
        ),
        scriptContent: 'console.log("hi");',
      );
      await expectLater(
        () => driver.executePluginPackage(badChecksumPkg, '10086'),
        throwsA(isA<PhoneLookupChecksumException>()),
      );
      expect(driver.activeRuntimeCount, 0);

      const brokenJsPkg = PhoneLookupPluginPackage(
        manifest: PhoneLookupPluginManifest(
          id: 'brokenJs',
          name: 'Broken JS',
        ),
        scriptContent: 'function broken( {',
      );
      await expectLater(
        () => driver.executePluginPackage(brokenJsPkg, '10086', verifyChecksum: false),
        throwsStateError,
      );
      expect(driver.activeRuntimeCount, 0);
    });

    test('backward compatibility: MemoryPhoneLookupPluginDriver remains operational', () async {
      final PhoneLookupPluginDriver driver = MemoryPhoneLookupPluginDriver();
      final res = await driver.executePluginScript('', '10010');
      expect(res, isNotNull);
      expect(res!.phoneNumber, '10010');
    });
  });
}
