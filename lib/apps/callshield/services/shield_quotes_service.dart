import 'dart:convert';
import 'dart:math';

import 'package:firebase_remote_config/firebase_remote_config.dart';
import 'package:http/http.dart' as http;
import 'package:material_ui/material_ui.dart';
import 'package:yourcallyourrule/features/config/data/repositories/config_repository.dart';

/// Localized achievement badge computed from real Call Shield telemetry.
@immutable
class ShieldPersona {
  final String title;
  final String tagline;

  const ShieldPersona({
    required this.title,
    required this.tagline,
  });

  static ShieldPersona fromStats({
    required int weeklyBlocked,
    required int score,
    required String languageCode,
  }) {
    final lang = languageCode.toLowerCase().split('_').first;
    final tier = _tierFor(weeklyBlocked: weeklyBlocked, score: score);
    switch (lang) {
      case 'zh':
        return switch (tier) {
          3 => const ShieldPersona(title: '电销终结者', tagline: '噪音退散，时间归你'),
          2 => const ShieldPersona(title: '骚扰绝缘体', tagline: '从容拦截每一次打扰'),
          1 => const ShieldPersona(title: '静音掌控者', tagline: '清醒而克制的来电秩序'),
          _ => const ShieldPersona(title: '宁静守护者', tagline: '此刻风平浪静'),
        };
      case 'ja':
        return switch (tier) {
          3 => const ShieldPersona(title: 'スパム撃退王', tagline: '静寂を守り抜きました'),
          2 => const ShieldPersona(title: '静寂の盾', tagline: '大切な時間だけをあなたへ'),
          1 => const ShieldPersona(title: 'スマート防衛者', tagline: '穏やかな着信リズム'),
          _ => const ShieldPersona(title: '静けさの守護者', tagline: '今日も安心のひととき'),
        };
      case 'es':
        return switch (tier) {
          3 => const ShieldPersona(title: 'Defensor Supremo', tagline: 'Cero interrupciones innecesarias'),
          2 => const ShieldPersona(title: 'Escudo Antispam', tagline: 'Tu calma es prioridad'),
          1 => const ShieldPersona(title: 'Estratega del Silencio', tagline: 'Solo pasan las llamadas que importan'),
          _ => const ShieldPersona(title: 'Guardián Sereno', tagline: 'Todo tranquilo por aquí'),
        };
      case 'fr':
        return switch (tier) {
          3 => const ShieldPersona(title: 'Défenseur d’Élite', tagline: 'Le calme avant tout'),
          2 => const ShieldPersona(title: 'Bouclier Antispam', tagline: 'Vos moments préservés'),
          1 => const ShieldPersona(title: 'Stratège du Silence', tagline: 'Un filtrage tout en finesse'),
          _ => const ShieldPersona(title: 'Gardien Serein', tagline: 'Une semaine paisible'),
        };
      case 'de':
        return switch (tier) {
          3 => const ShieldPersona(title: 'Spitzen-Wächter', tagline: 'Maximale Ruhe im Alltag'),
          2 => const ShieldPersona(title: 'Spam-Schild', tagline: 'Ihre Zeit bleibt geschützt'),
          1 => const ShieldPersona(title: 'Stille-Stratege', tagline: 'Präziser Schutz ohne Mühe'),
          _ => const ShieldPersona(title: 'Ruhiger Hüter', tagline: 'Alles angenehm still'),
        };
      default:
        return switch (tier) {
          3 => const ShieldPersona(title: 'Peak Defender', tagline: 'Unbreakable calm, zero noise'),
          2 => const ShieldPersona(title: 'Spam Shield', tagline: 'Protecting your focus daily'),
          1 => const ShieldPersona(title: 'Quiet Strategist', tagline: 'Only the calls that matter'),
          _ => const ShieldPersona(title: 'Serene Guardian', tagline: 'All quiet on your line'),
        };
    }
  }

  static int _tierFor({required int weeklyBlocked, required int score}) {
    if (weeklyBlocked >= 15 || (weeklyBlocked >= 10 && score >= 90)) return 3;
    if (weeklyBlocked >= 7) return 2;
    if (weeklyBlocked >= 3 || score >= 85) return 1;
    return 0;
  }
}

/// Curated + remote-updatable Golden Quotes service for Pyro Call Shield receipts.
class ShieldQuotesService {
  static const String remoteConfigKey = 'callshield_shield_quotes_json';
  static const String cacheConfigKey = 'config_callshield_remote_quotes';

  static final ShieldQuotesService instance = ShieldQuotesService._();

  ShieldQuotesService._();

  final Random _random = Random();
  Map<String, List<String>> _remoteQuotes = {};

  static const Map<String, List<String>> _builtInQuotes = {
    'en': [
      'Your silence is a luxury — we guarded every minute of it.',
      'Not every ring deserves your voice. Enjoy the calm.',
      'Fewer interruptions, deeper conversations.',
      'Time saved from spam is time given back to real life.',
      'Quietly effective protection, so your day stays uninterrupted.',
      'Your phone works for you again — never the other way around.',
      'Good callers get through. Noise stays outside the gate.',
    ],
    'zh': [
      '安静是一种奢侈，我们为你守住了每一分钟。',
      '并非每一次响铃，都值得你的回应。',
      '少一点无关打扰，多一点真正重要的对话。',
      '替你挡下的不是来电，是原本会被浪费的时间。',
      '真正高级的防护，是在你毫无察觉时已然完成。',
      '让手机重新服务于你，而不是消耗你的专注。',
      '把清净还给生活，把喧嚣留在门外。',
    ],
    'ja': [
      '静けさは最高の贅沢。その一分一秒を守り抜きました。',
      'すべての着信に、あなたの大切な時間を渡す必要はありません。',
      '不要なノイズを遮り、本当に大切な会話だけを。',
      '守られた静寂が、心地よい一日をつくります。',
    ],
    'es': [
      'El silencio es un lujo: protegimos cada minuto de tu semana.',
      'No cada llamada merece interrumpir tu tranquilidad.',
      'Menos ruido, más conversaciones que realmente importan.',
      'Tu tiempo es valioso; el spam se queda afuera.',
    ],
    'fr': [
      'Le silence est un luxe — nous en avons protégé chaque instant.',
      'Chaque sonnerie ne mérite pas de troubler votre calme.',
      'Moins de bruit, plus de moments qui comptent vraiment.',
      'Votre temps vous appartient de nouveau.',
    ],
    'de': [
      'Stille ist ein Luxus — wir haben jede Minute davon bewahrt.',
      'Nicht jedes Klingeln verdient Ihre Aufmerksamkeit.',
      'Weniger Störungen, mehr Raum für das Wesentliche.',
      'Ihre Zeit gehört wieder ganz Ihnen.',
    ],
  };

  /// Loads cached remote quotes from [ConfigRepository] without throwing.
  Future<void> loadCachedQuotes(ConfigRepository repo) async {
    try {
      final map = await repo.getConfig(cacheConfigKey);
      if (map == null) return;
      final parsed = _parseQuotesMap(map);
      if (parsed.isNotEmpty) {
        _remoteQuotes = parsed;
      }
    } catch (e) {
      debugPrint('CallShield quotes cache read skipped: $e');
    }
  }

  /// Fetches updated quotes JSON from Firebase Remote Config or optional [endpointUrl].
  /// Always fails softly in offline or headless test environments.
  Future<bool> refreshRemoteQuotes({
    ConfigRepository? repo,
    String? endpointUrl,
  }) async {
    try {
      String rawJson = '';
      if (endpointUrl != null && endpointUrl.trim().isNotEmpty) {
        final response = await http
            .get(Uri.parse(endpointUrl.trim()))
            .timeout(const Duration(seconds: 4));
        if (response.statusCode == 200) {
          rawJson = response.body;
        }
      } else {
        rawJson = FirebaseRemoteConfig.instance.getString(remoteConfigKey);
      }

      if (rawJson.trim().isEmpty) return false;
      final decoded = jsonDecode(rawJson);
      if (decoded is! Map) return false;
      final parsed = _parseQuotesMap(Map<String, dynamic>.from(decoded));
      if (parsed.isEmpty) return false;

      _remoteQuotes = parsed;
      if (repo != null) {
        await repo.saveConfig(cacheConfigKey, parsed);
      }
      return true;
    } catch (e) {
      debugPrint('CallShield remote quotes refresh skipped: $e');
      return false;
    }
  }

  Map<String, List<String>> _parseQuotesMap(Map<String, dynamic> raw) {
    final result = <String, List<String>>{};
    raw.forEach((key, value) {
      if (value is List) {
        final items = value
            .whereType<String>()
            .map((e) => e.trim())
            .where((e) => e.isNotEmpty)
            .toList();
        if (items.isNotEmpty) {
          result[key.toLowerCase()] = items;
        }
      }
    });
    return result;
  }

  /// Returns a localized quote list (remote override merged ahead of built-in).
  List<String> quotesForLanguage(String languageCode) {
    final lang = languageCode.toLowerCase().split('_').first;
    final remote = _remoteQuotes[lang];
    if (remote != null && remote.isNotEmpty) return remote;
    return _builtInQuotes[lang] ?? _builtInQuotes['en']!;
  }

  /// Picks a quote for [languageCode] avoiding [exclude] when multiple exist.
  String pickRandom({
    required String languageCode,
    String? exclude,
  }) {
    final pool = quotesForLanguage(languageCode);
    if (pool.length <= 1) return pool.first;
    final candidates = exclude == null
        ? pool
        : pool.where((q) => q != exclude).toList();
    if (candidates.isEmpty) return pool.first;
    return candidates[_random.nextInt(candidates.length)];
  }
}
