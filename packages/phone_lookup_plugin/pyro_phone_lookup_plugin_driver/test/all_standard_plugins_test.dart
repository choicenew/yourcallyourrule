import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:pyro_phone_lookup_plugin_driver/pyro_phone_lookup_plugin_driver.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const pluginsStdDir = '/home/antigravity/choicenew/yourcallrule/plugins_standard';

  test('loads, verifies manifest & SHA-256, and runs all 40 standardized plugins in QuickJS', () async {
    final rootDir = Directory(pluginsStdDir);
    expect(rootDir.existsSync(), isTrue, reason: 'plugins_standard directory must exist');

    final indexFile = File('$pluginsStdDir/plugins_index.json');
    expect(indexFile.existsSync(), isTrue, reason: 'plugins_index.json must exist');
    final indexJson = jsonDecode(await indexFile.readAsString()) as Map<String, dynamic>;
    expect(indexJson['total_plugins'], 40);

    final pluginDirs = rootDir
        .listSync()
        .whereType<Directory>()
        .where((d) => File('${d.path}/manifest.json').existsSync())
        .toList()
      ..sort((a, b) => a.path.compareTo(b.path));

    expect(pluginDirs, hasLength(40), reason: 'Should discover all 40 standardized plugins');

    const loader = PhoneLookupPluginLoader();
    final driver = JsPhoneLookupPluginDriver(
      timeout: const Duration(seconds: 3),
      httpFetcher: (request) async {
        final url = request.url.toLowerCase();
        if (url.contains('tellows') && !url.contains('json')) {
          return const PhoneLookupHttpResponse(
            statusCode: 200,
            body: '<tellows><score>5</score><caller>TestCaller</caller><num>10086</num></tellows>',
          );
        }
        if (url.contains('truecaller') || url.contains('json')) {
          return const PhoneLookupHttpResponse(
            statusCode: 200,
            body: '{"data":[{"name":"TestCaller","phones":[{"e164Format":"+18005550199","carrier":"Carrier"}],"spamScore":10}]}',
          );
        }
        return const PhoneLookupHttpResponse(
          statusCode: 200,
          body: '<html><body><div>ok</div></body></html>',
        );
      },
    );

    final loadedIds = <String>[];

    for (final dir in pluginDirs) {
      final dirName = dir.uri.pathSegments.where((s) => s.isNotEmpty).last;
      final pkg = await loader.loadFromDirectory(dir.path, verifyChecksum: true);
      expect(pkg.manifest.id, isNotEmpty, reason: '$dirName manifest id must be non-empty');
      expect(pkg.manifest.isValid, isTrue, reason: '$dirName manifest must pass validate()');
      expect(pkg.manifest.checksumSha256, hasLength(64), reason: '$dirName must have SHA-256');
      expect(
        PhoneLookupPluginLoader.verifyChecksum(pkg.scriptContent, pkg.manifest.checksumSha256),
        isTrue,
        reason: '$dirName SHA-256 must match source.js',
      );
      loadedIds.add(pkg.manifest.id);

      final execution = await driver.executePluginPackageDetailed(
        pkg,
        '18005550199',
        nationalNumber: '8005550199',
        e164Number: '+18005550199',
        configOverride: const <String, dynamic>{
          'api_key': 'test_api_key',
          'auth_token': 'test_auth_token',
          'country_code': 'US',
          'country': 'de',
        },
        verifyChecksum: true,
      );

      expect(
        execution.resolvedPluginId,
        isNotEmpty,
        reason: '$dirName must register plugin object in QuickJS',
      );
      expect(
        execution.logs.isNotEmpty || execution.testPageEvents.isNotEmpty,
        isTrue,
        reason: '$dirName must emit initialization/execution logs or TestPageChannel events',
      );
      expect(
        execution.rawResult != null || execution.httpRequests.isNotEmpty,
        isTrue,
        reason: '$dirName must emit PluginResultChannel or httpFetch/RequestChannel',
      );
      expect(
        driver.activeRuntimeCount,
        0,
        reason: '$dirName must dispose QuickJS runtime after execution',
      );
    }

    expect(loadedIds.toSet(), hasLength(40), reason: 'All 40 plugin IDs must be unique');
  });
}
