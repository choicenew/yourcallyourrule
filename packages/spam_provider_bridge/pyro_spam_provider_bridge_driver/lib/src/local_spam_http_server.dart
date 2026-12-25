import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:pyro_spam_provider_bridge_hub/pyro_spam_provider_bridge_hub.dart';
import 'package:pyro_spam_provider_bridge_protocol/pyro_spam_provider_bridge_protocol.dart';

/// Optional desktop loopback HTTP server exposing the `omnisim.spam.v1` contract
/// (`GET /v1/check?number=...&sim=...` and `POST /v1/label`) over `127.0.0.1`.
///
/// Recommended for macOS / Linux / Windows only. On Android, prefer the exported
/// `OmniSimSpamContentProvider` (OS-managed, cold-start safe, zero open ports).
class LocalSpamHttpServer {
  LocalSpamHttpServer({
    SpamProviderBridgeHub? hub,
    this.apiToken,
  }) : _hub = hub ?? SpamProviderBridgeHub.instance;

  final SpamProviderBridgeHub _hub;
  final String? apiToken;

  HttpServer? _server;

  int? get port => _server?.port;
  bool get isRunning => _server != null;

  /// Starts listening strictly on loopback (`127.0.0.1`).
  /// Pass `port: 0` to let the OS assign a free ephemeral port.
  Future<int> start({int port = 0}) async {
    if (_server != null) {
      return _server!.port;
    }
    final server = await HttpServer.bind(InternetAddress.loopbackIPv4, port);
    _server = server;
    unawaited(server.forEach(_handleRequest));
    return server.port;
  }

  Future<void> stop() async {
    final server = _server;
    _server = null;
    if (server != null) {
      await server.close(force: true);
    }
  }

  bool _isAuthorized(HttpRequest req) {
    final expected = apiToken;
    if (expected == null || expected.isEmpty) {
      return true;
    }
    final header = req.headers.value(HttpHeaders.authorizationHeader) ?? '';
    return header == 'Bearer $expected';
  }

  Future<void> _writeJson(
    HttpResponse res,
    int statusCode,
    Map<String, Object?> payload,
  ) async {
    res.statusCode = statusCode;
    res.headers.contentType = ContentType.json;
    res.write(jsonEncode(payload));
    await res.close();
  }

  Future<void> _handleRequest(HttpRequest req) async {
    if (!_isAuthorized(req)) {
      await _writeJson(req.response, HttpStatus.unauthorized, {
        'error': 'unauthorized',
      });
      return;
    }

    final path = req.uri.path;
    if (req.method == 'GET' && path == SpamProviderContract.checkPath) {
      final rawNumber = req.uri.queryParameters['number'] ?? '';
      final simSlot = int.tryParse(req.uri.queryParameters['sim'] ?? '');
      final result = await _hub.handleQuery(
        rawNumber: rawNumber,
        simSlot: simSlot,
      );
      await _writeJson(req.response, HttpStatus.ok, result.toMap());
      return;
    }

    if (req.method == 'POST' && path == SpamProviderContract.labelPath) {
      try {
        final rawBody = await utf8.decoder.bind(req).join();
        final decoded = jsonDecode(rawBody);
        if (decoded is! Map<Object?, Object?>) {
          await _writeJson(req.response, HttpStatus.badRequest, {
            'error': 'expected JSON object',
          });
          return;
        }
        final submission = SpamLabelSubmission.fromMap(decoded);
        final ok = await _hub.handleLabel(submission);
        await _writeJson(
          req.response,
          ok ? HttpStatus.created : HttpStatus.unprocessableEntity,
          {'ok': ok},
        );
      } catch (_) {
        await _writeJson(req.response, HttpStatus.badRequest, {
          'error': 'invalid JSON body',
        });
      }
      return;
    }

    await _writeJson(req.response, HttpStatus.notFound, {
      'error': 'not_found',
    });
  }
}
