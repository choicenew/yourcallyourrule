import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:pyro_spam_provider_bridge_driver/pyro_spam_provider_bridge_driver.dart';
import 'package:pyro_spam_provider_bridge_hub/pyro_spam_provider_bridge_hub.dart';
import 'package:pyro_spam_provider_bridge_protocol/pyro_spam_provider_bridge_protocol.dart';

class _InMemoryDelegate implements SpamProviderDelegate {
  final Map<String, SpamQueryResult> entries = <String, SpamQueryResult>{};

  @override
  Future<SpamQueryResult> queryNumber(SpamQueryRequest request) async {
    return entries[request.number] ?? SpamQueryResult.unknown();
  }

  @override
  Future<bool> submitLabel(SpamLabelSubmission submission) async {
    entries[submission.number] = SpamQueryResult(
      verdict: submission.verdict,
      label: submission.label,
      score: submission.verdict == SpamVerdict.block ? 95 : 0,
      source: 'yourcallyourrule',
    );
    return true;
  }
}

void main() {
  test('LocalSpamHttpServer handles auth, POST /v1/label, and GET /v1/check', () async {
    final hub = SpamProviderBridgeHub.instance;
    hub.registerDelegate(_InMemoryDelegate());
    final server = LocalSpamHttpServer(hub: hub, apiToken: 'secret-token');
    final port = await server.start(port: 0);
    final client = HttpClient();
    addTearDown(() async {
      client.close(force: true);
      await server.stop();
      hub.clearDelegate();
    });

    // Unauthorized request must return 401.
    final unauthReq = await client.get('127.0.0.1', port, '/v1/check?number=+15550100');
    final unauthRes = await unauthReq.close();
    expect(unauthRes.statusCode, HttpStatus.unauthorized);
    await unauthRes.drain<void>();

    // POST /v1/label stores annotation.
    final postReq = await client.post('127.0.0.1', port, '/v1/label');
    postReq.headers.set(HttpHeaders.authorizationHeader, 'Bearer secret-token');
    postReq.headers.contentType = ContentType.json;
    postReq.write(jsonEncode({
      'number': '+1 (555) 0100',
      'verdict': 'block',
      'label': 'Telemarketer',
      'sim_slot': 1,
      'reporter': 'omnisim',
    }));
    final postRes = await postReq.close();
    expect(postRes.statusCode, HttpStatus.created);
    await postRes.drain<void>();

    // GET /v1/check returns updated verdict (properly URL-encode '+' as '%2B').
    final getUri = Uri(
      scheme: 'http',
      host: '127.0.0.1',
      port: port,
      path: '/v1/check',
      queryParameters: const {'number': '+15550100', 'sim': '1'},
    );
    final getReq = await client.getUrl(getUri);
    getReq.headers.set(HttpHeaders.authorizationHeader, 'Bearer secret-token');
    final getRes = await getReq.close();
    expect(getRes.statusCode, HttpStatus.ok);
    final body = jsonDecode(await utf8.decoder.bind(getRes).join()) as Map<String, dynamic>;
    expect(body['verdict'], 'block');
    expect(body['label'], 'Telemarketer');
    expect(body['score'], 95);
    expect(body['source'], 'yourcallyourrule');
  });
}
