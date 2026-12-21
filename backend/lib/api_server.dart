import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:crypto/crypto.dart';
import 'package:sqlite3/sqlite3.dart';

class ApiServer {
  ApiServer._(this._server, this._db, this._env);

  final HttpServer _server;
  final Database _db;
  final Map<String, String> _env;
  final Map<String, List<DateTime>> _rate = {};
  int get port => _server.port;

  static Future<ApiServer> bind({
    required InternetAddress address,
    required int port,
    required String databasePath,
    Map<String, String> env = const {},
  }) async {
    final db = sqlite3.open(databasePath);
    _migrate(db);
    final http = await HttpServer.bind(address, port);
    final api = ApiServer._(http, db, env);
    http.listen(api._handle);
    return api;
  }

  Future<void> close() async {
    await _server.close(force: true);
    _db.dispose();
  }

  static void _migrate(Database db) {
    db.execute('''
      CREATE TABLE IF NOT EXISTS api_sessions (
        token TEXT PRIMARY KEY,
        subject_id TEXT NOT NULL,
        outlet_id TEXT,
        role TEXT NOT NULL,
        expires_at INTEGER NOT NULL
      )
    ''');
    db.execute('''
      CREATE TABLE IF NOT EXISTS api_audit (
        id TEXT PRIMARY KEY,
        actor_id TEXT NOT NULL,
        outlet_id TEXT,
        action TEXT NOT NULL,
        created_at INTEGER NOT NULL
      )
    ''');
    db.execute('''
      CREATE TABLE IF NOT EXISTS idempotency_keys (
        key TEXT PRIMARY KEY,
        response TEXT NOT NULL,
        created_at INTEGER NOT NULL
      )
    ''');
  }

  Future<void> _handle(HttpRequest request) async {
    try {
      if (!_allow(request)) {
        await _json(request, 429, {'error': 'Rate limit exceeded.'});
        return;
      }
      final path = request.uri.path;
      if (request.method == 'GET' && path == '/api/v1/health') {
        await _json(request, 200, {
          'status': 'ok',
          'version': 'v1',
          'sandbox': (_env['RAZORPAY_MODE'] ?? 'sandbox') != 'live',
        });
        return;
      }
      if (request.method == 'POST' && path == '/api/v1/payments/orders') {
        await _createOrder(request);
        return;
      }
      if (request.method == 'POST' && path == '/api/v1/payments/verify') {
        await _verifyPayment(request);
        return;
      }
      if (request.method == 'POST' && path == '/api/v1/payments/webhook') {
        await _webhook(request);
        return;
      }
      await _json(request, 404, {'error': 'Not found.'});
    } catch (error) {
      return _json(request, 400, {'error': error.toString()});
    }
  }

  bool _allow(HttpRequest request) {
    final key = request.connectionInfo?.remoteAddress.address ?? 'unknown';
    final now = DateTime.now();
    final window = (_rate[key] ?? [])
        .where((stamp) => now.difference(stamp) < const Duration(minutes: 1))
        .toList();
    if (window.length >= 60) {
      _rate[key] = window;
      return false;
    }
    window.add(now);
    _rate[key] = window;
    return true;
  }

  Future<void> _createOrder(HttpRequest request) async {
    final body = await _body(request);
    final idempotency = request.headers.value('idempotency-key');
    if (idempotency == null || idempotency.isEmpty) {
      return _json(request, 400, {'error': 'Idempotency-Key is required.'});
    }
    final existing = _db.select(
      'SELECT response FROM idempotency_keys WHERE key = ?',
      [idempotency],
    );
    if (existing.isNotEmpty) {
      request.response.statusCode = 200;
      request.response.headers.contentType = ContentType.json;
      request.response.write(existing.first['response']);
      await request.response.close();
      return;
    }
    final amount = body['amountPaise'];
    if (amount is! int || amount <= 0) {
      return _json(request, 400, {'error': 'amountPaise must be a positive integer.'});
    }
    final orderId = 'order_sandbox_${DateTime.now().microsecondsSinceEpoch}';
    final response = {
      'orderId': orderId,
      'amountPaise': amount,
      'currency': 'INR',
      'keyId': _env['RAZORPAY_KEY_ID'] ?? '',
      'sandbox': true,
    };
    _db.execute(
      'INSERT INTO idempotency_keys (key, response, created_at) VALUES (?, ?, ?)',
      [idempotency, jsonEncode(response), DateTime.now().millisecondsSinceEpoch],
    );
    return _json(request, 201, response);
  }

  Future<void> _verifyPayment(HttpRequest request) async {
    final body = await _body(request);
    final secret = _env['RAZORPAY_KEY_SECRET'] ?? '';
    if (secret.isEmpty) {
      return _json(request, 503, {
        'error': 'Razorpay sandbox credentials are not configured.',
      });
    }
    final orderId = '${body['orderId'] ?? ''}';
    final paymentId = '${body['paymentId'] ?? ''}';
    final signature = '${body['signature'] ?? ''}';
    final expected = Hmac(sha256, utf8.encode(secret))
        .convert(utf8.encode('$orderId|$paymentId'))
        .toString();
    if (expected != signature) {
      return _json(request, 401, {'error': 'Payment signature is invalid.'});
    }
    return _json(request, 200, {
      'verified': true,
      'paymentId': paymentId,
      'activateSubscription': true,
    });
  }

  Future<void> _webhook(HttpRequest request) async {
    final raw = await utf8.decoder.bind(request).join();
    final secret = _env['RAZORPAY_WEBHOOK_SECRET'] ?? '';
    final signature = request.headers.value('x-razorpay-signature') ?? '';
    if (secret.isEmpty) {
      return _json(request, 503, {'error': 'Webhook secret is not configured.'});
    }
    final expected = Hmac(sha256, utf8.encode(secret)).convert(utf8.encode(raw)).toString();
    if (expected != signature) {
      return _json(request, 401, {'error': 'Webhook signature is invalid.'});
    }
    return _json(request, 200, {'accepted': true});
  }

  Future<Map<String, dynamic>> _body(HttpRequest request) async {
    final raw = await utf8.decoder.bind(request).join();
    if (raw.isEmpty) return {};
    return jsonDecode(raw) as Map<String, dynamic>;
  }

  Future<void> _json(
    HttpRequest request,
    int status,
    Map<String, Object?> body,
  ) async {
    request.response.statusCode = status;
    request.response.headers.contentType = ContentType.json;
    request.response.write(jsonEncode(body));
    await request.response.close();
  }
}

String newToken() =>
    'sess_${DateTime.now().microsecondsSinceEpoch}_${Random.secure().nextInt(1 << 31)}';
