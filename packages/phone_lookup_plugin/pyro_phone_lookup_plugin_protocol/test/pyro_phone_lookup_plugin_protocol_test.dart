import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:pyro_phone_lookup_plugin_protocol/pyro_phone_lookup_plugin_protocol.dart';

void main() {
  group('PhoneLookupPluginManifest', () {
    test('fromJson / toJson round-trip preserves all fields', () {
      const json = {
        'schemaVersion': '1.0.0',
        'id': 'callfilterPlugin',
        'name': 'Call Filter (Regex)',
        'version': '6.1.6',
        'protocol': 'phone_lookup_js',
        'contentType': 'phone_lookup',
        'entry': 'source.js',
        'countryCode': 'GLOBAL',
        'supportedCountries': ['GLOBAL', 'US'],
        'strategy': 'direct',
        'channels': [
          'httpFetch',
          'PluginResultChannel',
          'TestPageChannel',
          'Log',
        ],
        'requiresApiKey': false,
        'checksumSha256':
            'f9e2f4b60bb7a65462267f99f1ef3e0520dc40bebc6c51ce496301cde9e3c1d0',
        'description': 'Queries callfilter.app for phone number information.',
        'isEnabled': true,
        'originalFile': 'callfilter.js',
      };

      final manifest = PhoneLookupPluginManifest.fromJson(json);
      expect(manifest.schemaVersion, '1.0.0');
      expect(manifest.id, 'callfilterPlugin');
      expect(manifest.name, 'Call Filter (Regex)');
      expect(manifest.version, '6.1.6');
      expect(manifest.protocol, 'phone_lookup_js');
      expect(manifest.contentType, 'phone_lookup');
      expect(manifest.entry, 'source.js');
      expect(manifest.countryCode, 'GLOBAL');
      expect(manifest.supportedCountries, ['GLOBAL', 'US']);
      expect(manifest.strategy, 'direct');
      expect(manifest.channels, [
        'httpFetch',
        'PluginResultChannel',
        'TestPageChannel',
        'Log',
      ]);
      expect(manifest.requiresApiKey, isFalse);
      expect(
        manifest.checksumSha256,
        'f9e2f4b60bb7a65462267f99f1ef3e0520dc40bebc6c51ce496301cde9e3c1d0',
      );
      expect(
        manifest.description,
        'Queries callfilter.app for phone number information.',
      );
      expect(manifest.isEnabled, isTrue);
      expect(manifest.originalFile, 'callfilter.js');
      expect(manifest.isValid, isTrue);

      final roundTripped = PhoneLookupPluginManifest.fromJson(manifest.toJson());
      expect(roundTripped, equals(manifest));
    });

    test('supports snake_case fallback fields and validation errors', () {
      final manifest = PhoneLookupPluginManifest.fromJson({
        'source_id': 'tellows_api',
        'name': 'Tellows API',
        'schema_version': '1.0.0',
        'content_type': 'phone_lookup',
        'country_code': 'DE',
        'requires_api_key': 'true',
        'is_enabled': false,
        'checksum_sha256': 'invalid_hex',
        'entry': '../evil.js',
      });

      expect(manifest.id, 'tellows_api');
      expect(manifest.countryCode, 'DE');
      expect(manifest.requiresApiKey, isTrue);
      expect(manifest.isEnabled, isFalse);
      expect(manifest.isValid, isFalse);
      final errors = manifest.validate();
      expect(errors.any((e) => e.contains('entry')), isTrue);
      expect(errors.any((e) => e.contains('checksumSha256')), isTrue);
    });

    test('throws FormatException when id or name is missing', () {
      expect(
        () => PhoneLookupPluginManifest.fromJson({'name': 'No ID'}),
        throwsFormatException,
      );
      expect(
        () => PhoneLookupPluginManifest.fromJson({'id': 'no_name'}),
        throwsFormatException,
      );
    });

    test('parses real standardized manifest from yourcallrule/plugins_standard if present', () {
      final sample = File(
        '/home/antigravity/choicenew/yourcallrule/plugins_standard/callfilterPlugin/manifest.json',
      );
      if (!sample.existsSync()) return;

      final decoded = jsonDecode(sample.readAsStringSync()) as Map<String, dynamic>;
      final manifest = PhoneLookupPluginManifest.fromJson(decoded);
      expect(manifest.id, 'callfilterPlugin');
      expect(manifest.isValid, isTrue);
    });
  });

  group('PhoneLookupPluginPackage', () {
    test('binds manifest and scriptContent with JSON round-trip', () {
      const manifest = PhoneLookupPluginManifest(
        id: 'samplePlugin',
        name: 'Sample Plugin',
        version: '1.2.3',
        countryCode: 'CN',
        strategy: 'api',
        requiresApiKey: true,
      );
      const package = PhoneLookupPluginPackage(
        manifest: manifest,
        scriptContent: 'console.log("hello");',
        sourceDirectory: '/tmp/samplePlugin',
        pluginConfig: {'api_key': 'secret'},
      );

      expect(package.id, 'samplePlugin');
      expect(package.name, 'Sample Plugin');
      expect(package.isEnabled, isTrue);

      final restored = PhoneLookupPluginPackage.fromJson(package.toJson());
      expect(restored, equals(package));
    });
  });

  group('Backward compatibility: PluginSourceData & PluginEntry', () {
    test('PluginEntry typedef and PluginSourceData remain intact', () {
      const PluginEntry entry = PluginSourceData(
        phoneNumber: '10086',
        name: 'China Mobile',
        count: 5,
        sourceLabel: 'Customer Service',
        predefinedLabel: 'Customer Service',
        actionName: 'allow',
      );
      expect(entry.id, '10086');
      expect(entry.isEnabled, isTrue);
      final restored = PluginSourceData.fromMap(entry.toMap());
      expect(restored, equals(entry));
    });
  });
}
