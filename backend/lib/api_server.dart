import 'dart:convert';
import 'dart:io';
import 'dart:math';
import 'dart:typed_data';

import 'package:crypto/crypto.dart';
import 'package:sqlite3/sqlite3.dart';

const _planPrices = {
  'plan_monthly': 50000,
  'plan_quarterly': 142500,
  'plan_half_yearly': 270000,
  'plan_yearly': 500000,
};

const _planDurations = {
  'plan_monthly': 30,
  'plan_quarterly': 90,
  'plan_half_yearly': 182,
  'plan_yearly': 365,
};

class ApiServer {
  ApiServer._(this._server, this._db, this._env);

  final HttpServer _server;
  final Database _db;
  final Map<String, String> _env;
  final Map<String, List<DateTime>> _rate = {};
  int get port => _server.port;

  bool get _sandbox => (_env['RAZORPAY_MODE'] ?? 'sandbox') != 'live';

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
      CREATE TABLE IF NOT EXISTS api_accounts (
        id TEXT PRIMARY KEY,
        outlet_id TEXT NOT NULL,
        mobile_number TEXT NOT NULL UNIQUE,
        display_name TEXT NOT NULL,
        password_hash TEXT NOT NULL,
        password_salt TEXT NOT NULL,
        role TEXT NOT NULL,
        created_at INTEGER NOT NULL
      )
    ''');
    db.execute('''
      CREATE TABLE IF NOT EXISTS payment_orders (
        id TEXT PRIMARY KEY,
        outlet_id TEXT NOT NULL,
        account_id TEXT NOT NULL,
        plan_id TEXT NOT NULL,
        amount_paise INTEGER NOT NULL,
        status TEXT NOT NULL,
        razorpay_order_id TEXT NOT NULL,
        idempotency_key TEXT NOT NULL,
        created_at INTEGER NOT NULL,
        UNIQUE(outlet_id, idempotency_key)
      )
    ''');
    db.execute('''
      CREATE TABLE IF NOT EXISTS payment_transactions (
        payment_id TEXT PRIMARY KEY,
        order_id TEXT NOT NULL,
        outlet_id TEXT NOT NULL,
        status TEXT NOT NULL,
        created_at INTEGER NOT NULL
      )
    ''');
    db.execute('''
      CREATE TABLE IF NOT EXISTS outlet_subscriptions (
        outlet_id TEXT PRIMARY KEY,
        status TEXT NOT NULL,
        plan_id TEXT,
        current_period_ends_at INTEGER,
        updated_at INTEGER NOT NULL
      )
    ''');
    db.execute('''
      CREATE TABLE IF NOT EXISTS webhook_events (
        event_id TEXT PRIMARY KEY,
        payment_id TEXT,
        processed_at INTEGER NOT NULL
      )
    ''');
  }

  Future<void> _handle(HttpRequest request) async {
    _cors(request);
    if (request.method == 'OPTIONS') {
      request.response.statusCode = 204;
      await request.response.close();
      return;
    }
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
          'sandbox': _sandbox,
        });
        return;
      }
      if (request.method == 'POST' && path == '/api/v1/auth/register') {
        await _register(request);
        return;
      }
      if (request.method == 'POST' && path == '/api/v1/auth/login') {
        await _login(request);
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
      if (request.method == 'POST' &&
          path == '/api/v1/payments/sandbox/complete') {
        await _completeSandbox(request);
        return;
      }
      if (request.method == 'GET' &&
          path.startsWith('/api/v1/payments/orders/')) {
        await _orderStatus(request);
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

  void _cors(HttpRequest request) {
    final origin = request.headers.value('origin') ?? '*';
    request.response.headers.set('Access-Control-Allow-Origin', origin);
    request.response.headers.set(
      'Access-Control-Allow-Headers',
      'Content-Type, Authorization, Idempotency-Key, X-Razorpay-Signature',
    );
    request.response.headers.set(
      'Access-Control-Allow-Methods',
      'GET, POST, OPTIONS',
    );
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

  Future<void> _register(HttpRequest request) async {
    if (!_sandbox) {
      final expected = _env['SCHEDULIFY_ENROLLMENT_KEY'] ?? '';
      final provided = request.headers.value('x-schedulify-enrollment') ?? '';
      if (expected.isEmpty || !_equal(expected, provided)) {
        return _json(request, 403, {
          'error': 'Live enrollment requires an authorized enrollment key.',
        });
      }
    }
    final body = await _body(request);
    final outletId = '${body['outletId'] ?? ''}'.trim();
    final accountId = '${body['accountId'] ?? ''}'.trim();
    final mobile = '${body['mobileNumber'] ?? ''}'.trim();
    final password = '${body['password'] ?? ''}';
    final displayName = '${body['displayName'] ?? 'Owner'}'.trim();
    if (outletId.isEmpty ||
        accountId.isEmpty ||
        mobile.isEmpty ||
        password.length < 8) {
      return _json(request, 400, {'error': 'Registration details are invalid.'});
    }
    final existingOutlet = _db.select(
      'SELECT id FROM api_accounts WHERE outlet_id = ? LIMIT 1',
      [outletId],
    );
    if (existingOutlet.isNotEmpty) {
      return _json(request, 409, {
        'error': 'This outlet is already enrolled for payments.',
      });
    }
    final existingMobile = _db.select(
      'SELECT id FROM api_accounts WHERE mobile_number = ?',
      [mobile],
    );
    if (existingMobile.isNotEmpty) {
      return _json(request, 409, {
        'error': 'This mobile number is already enrolled.',
      });
    }
    final salt = _randomHex(16);
    _db.execute(
      '''
      INSERT INTO api_accounts (
        id, outlet_id, mobile_number, display_name, password_hash, password_salt, role, created_at
      ) VALUES (?, ?, ?, ?, ?, ?, 'OWNER', ?)
      ''',
      [
        accountId,
        outletId,
        mobile,
        displayName,
        _hashPassword(password, salt),
        salt,
        DateTime.now().millisecondsSinceEpoch,
      ],
    );
    _db.execute(
      '''
      INSERT OR IGNORE INTO outlet_subscriptions (outlet_id, status, updated_at)
      VALUES (?, 'TRIAL', ?)
      ''',
      [outletId, DateTime.now().millisecondsSinceEpoch],
    );
    return _issueSession(request, accountId, outletId, 'OWNER');
  }

  Future<void> _login(HttpRequest request) async {
    final body = await _body(request);
    final mobile = '${body['mobileNumber'] ?? ''}'.trim();
    final password = '${body['password'] ?? ''}';
    final rows = _db.select(
      'SELECT * FROM api_accounts WHERE mobile_number = ?',
      [mobile],
    );
    if (rows.isEmpty) {
      return _json(request, 401, {'error': 'Payment credentials are invalid.'});
    }
    final account = rows.first;
    final expected = '${account['password_hash']}';
    final actual = _hashPassword(password, '${account['password_salt']}');
    if (!_equal(expected, actual) || '${account['role']}' != 'OWNER') {
      return _json(request, 401, {'error': 'Payment credentials are invalid.'});
    }
    return _issueSession(
      request,
      '${account['id']}',
      '${account['outlet_id']}',
      '${account['role']}',
    );
  }

  Future<void> _issueSession(
    HttpRequest request,
    String accountId,
    String outletId,
    String role,
  ) async {
    final token = newToken();
    final expires = DateTime.now()
        .add(const Duration(hours: 12))
        .millisecondsSinceEpoch;
    _db.execute(
      '''
      INSERT INTO api_sessions (token, subject_id, outlet_id, role, expires_at)
      VALUES (?, ?, ?, ?, ?)
      ''',
      [token, accountId, outletId, role, expires],
    );
    return _json(request, 200, {
      'token': token,
      'accountId': accountId,
      'outletId': outletId,
      'role': role,
      'expiresAt': expires,
    });
  }

  Map<String, Object?>? _session(HttpRequest request) {
    final header = request.headers.value('authorization') ?? '';
    if (!header.startsWith('Bearer ')) return null;
    final token = header.substring(7).trim();
    if (token.isEmpty) return null;
    final rows = _db.select('SELECT * FROM api_sessions WHERE token = ?', [
      token,
    ]);
    if (rows.isEmpty) return null;
    final session = rows.first;
    final expires = session['expires_at'] as int;
    if (expires <= DateTime.now().millisecondsSinceEpoch) return null;
    return {
      'accountId': session['subject_id'],
      'outletId': session['outlet_id'],
      'role': session['role'],
    };
  }

  Future<Map<String, Object?>?> _requireOwner(HttpRequest request) async {
    final session = _session(request);
    if (session == null) {
      await _json(request, 401, {'error': 'Authenticated outlet session is required.'});
      return null;
    }
    if (session['role'] != 'OWNER' ||
        session['outletId'] == null ||
        '${session['outletId']}'.isEmpty) {
      await _json(request, 403, {'error': 'Owner payment authorization is required.'});
      return null;
    }
    return session;
  }

  Future<void> _createOrder(HttpRequest request) async {
    final session = await _requireOwner(request);
    if (session == null) return;
    final body = await _body(request);
    if (body.containsKey('outletId') &&
        '${body['outletId']}' != '${session['outletId']}') {
      return _json(request, 403, {
        'error': 'Outlet ID does not match the authenticated session.',
      });
    }
    final idempotency = request.headers.value('idempotency-key');
    if (idempotency == null || idempotency.isEmpty) {
      return _json(request, 400, {'error': 'Idempotency-Key is required.'});
    }
    final outletId = '${session['outletId']}';
    final existing = _db.select(
      '''
      SELECT * FROM payment_orders
      WHERE outlet_id = ? AND idempotency_key = ?
      ''',
      [outletId, idempotency],
    );
    if (existing.isNotEmpty) {
      return _json(request, 200, _orderResponse(existing.first));
    }
    final planId = '${body['planId'] ?? ''}';
    final amount = _planPrices[planId];
    if (amount == null) {
      return _json(request, 400, {'error': 'Subscription plan is invalid.'});
    }
    if (body['amountPaise'] != null && body['amountPaise'] != amount) {
      return _json(request, 400, {
        'error': 'Order amount does not match the authorized plan price.',
      });
    }
    final orderId = 'order_sandbox_${DateTime.now().microsecondsSinceEpoch}';
    _db.execute(
      '''
      INSERT INTO payment_orders (
        id, outlet_id, account_id, plan_id, amount_paise, status,
        razorpay_order_id, idempotency_key, created_at
      ) VALUES (?, ?, ?, ?, ?, 'CREATED', ?, ?, ?)
      ''',
      [
        orderId,
        outletId,
        session['accountId'],
        planId,
        amount,
        orderId,
        idempotency,
        DateTime.now().millisecondsSinceEpoch,
      ],
    );
    _audit('${session['accountId']}', outletId, 'CREATE_ORDER');
    final created = _db.select('SELECT * FROM payment_orders WHERE id = ?', [
      orderId,
    ]).first;
    return _json(request, 201, _orderResponse(created));
  }

  Map<String, Object?> _orderResponse(Row order) {
    final payments = _db.select(
      '''
      SELECT payment_id FROM payment_transactions
      WHERE order_id = ? AND status = 'VERIFIED'
      ORDER BY created_at DESC LIMIT 1
      ''',
      [order['id']],
    );
    return {
      'orderId': order['id'],
      'razorpayOrderId': order['razorpay_order_id'],
      'planId': order['plan_id'],
      'amountPaise': order['amount_paise'],
      'currency': 'INR',
      'status': order['status'],
      'paymentId': payments.isEmpty ? null : payments.first['payment_id'],
      'keyId': _env['RAZORPAY_KEY_ID'] ?? '',
      'sandbox': _sandbox,
    };
  }

  Future<void> _orderStatus(HttpRequest request) async {
    final session = await _requireOwner(request);
    if (session == null) return;
    final orderId = request.uri.path.split('/').last;
    final order = _ownedOrder(orderId, '${session['outletId']}');
    if (order == null) {
      return _json(request, 404, {'error': 'Payment order was not found.'});
    }
    return _json(request, 200, _orderResponse(order));
  }

  Row? _ownedOrder(String orderId, String outletId) {
    final rows = _db.select(
      'SELECT * FROM payment_orders WHERE id = ? OR razorpay_order_id = ?',
      [orderId, orderId],
    );
    if (rows.isEmpty) return null;
    if ('${rows.first['outlet_id']}' != outletId) return null;
    return rows.first;
  }

  Future<void> _verifyPayment(HttpRequest request) async {
    final session = await _requireOwner(request);
    if (session == null) return;
    final secret = _env['RAZORPAY_KEY_SECRET'] ?? '';
    if (secret.isEmpty) {
      return _json(request, 503, {
        'error': 'Razorpay sandbox credentials are not configured.',
      });
    }
    final body = await _body(request);
    final orderId = '${body['orderId'] ?? ''}';
    final paymentId = '${body['paymentId'] ?? ''}';
    final signature = '${body['signature'] ?? ''}';
    final order = _ownedOrder(orderId, '${session['outletId']}');
    if (order == null) {
      return _json(request, 404, {'error': 'Payment order was not found.'});
    }
    return _activate(
      request,
      order: order,
      paymentId: paymentId,
      signature: signature,
      secret: secret,
      requireSignature: true,
    );
  }

  Future<void> _completeSandbox(HttpRequest request) async {
    if (!_sandbox) {
      return _json(request, 403, {
        'error': 'Sandbox checkout is disabled in live mode.',
      });
    }
    final session = await _requireOwner(request);
    if (session == null) return;
    final body = await _body(request);
    final orderId = '${body['orderId'] ?? ''}';
    final order = _ownedOrder(orderId, '${session['outletId']}');
    if (order == null) {
      return _json(request, 404, {'error': 'Payment order was not found.'});
    }
    final paymentId =
        'pay_sandbox_${DateTime.now().microsecondsSinceEpoch}_${Random.secure().nextInt(1 << 31)}';
    return _activate(
      request,
      order: order,
      paymentId: paymentId,
      signature: 'sandbox',
      secret: _env['RAZORPAY_KEY_SECRET'] ?? 'sandbox',
      requireSignature: false,
    );
  }

  Future<void> _activate(
    HttpRequest request, {
    required Row order,
    required String paymentId,
    required String signature,
    required String secret,
    required bool requireSignature,
  }) async {
    if (paymentId.isEmpty) {
      return _json(request, 400, {'error': 'Payment ID is required.'});
    }
    final replay = _db.select(
      'SELECT payment_id, order_id FROM payment_transactions WHERE payment_id = ?',
      [paymentId],
    );
    if (replay.isNotEmpty) {
      return _json(request, 409, {
        'error': 'This payment has already been processed.',
      });
    }
    if ('${order['status']}' == 'PAID') {
      return _json(request, 409, {
        'error': 'This order has already been paid.',
      });
    }
    if ('${order['status']}' != 'CREATED') {
      return _json(request, 409, {
        'error': 'This order cannot accept a payment in its current status.',
      });
    }
    if (requireSignature) {
      final expected = Hmac(sha256, utf8.encode(secret))
          .convert(utf8.encode('${order['razorpay_order_id']}|$paymentId'))
          .toString();
      if (!_equal(expected, signature.toLowerCase())) {
        _audit('${order['account_id']}', '${order['outlet_id']}', 'INVALID_SIGNATURE');
        return _json(request, 401, {'error': 'Payment signature is invalid.'});
      }
    }
    final now = DateTime.now();
    _db.execute(
      '''
      INSERT INTO payment_transactions (payment_id, order_id, outlet_id, status, created_at)
      VALUES (?, ?, ?, 'VERIFIED', ?)
      ''',
      [paymentId, order['id'], order['outlet_id'], now.millisecondsSinceEpoch],
    );
    _db.execute(
      'UPDATE payment_orders SET status = ? WHERE id = ?',
      ['PAID', order['id']],
    );
    final planId = '${order['plan_id']}';
    final ends = now
        .add(Duration(days: _planDurations[planId] ?? 30))
        .millisecondsSinceEpoch;
    _db.execute(
      '''
      INSERT INTO outlet_subscriptions (outlet_id, status, plan_id, current_period_ends_at, updated_at)
      VALUES (?, 'ACTIVE', ?, ?, ?)
      ON CONFLICT(outlet_id) DO UPDATE SET
        status = 'ACTIVE',
        plan_id = excluded.plan_id,
        current_period_ends_at = excluded.current_period_ends_at,
        updated_at = excluded.updated_at
      ''',
      [order['outlet_id'], planId, ends, now.millisecondsSinceEpoch],
    );
    _audit('${order['account_id']}', '${order['outlet_id']}', 'ACTIVATE_SUBSCRIPTION');
    return _json(request, 200, {
      'verified': true,
      'paymentId': paymentId,
      'orderId': order['id'],
      'planId': planId,
      'amountPaise': order['amount_paise'],
      'activateSubscription': true,
      'status': 'PAID',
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
    if (!_equal(expected, signature.toLowerCase())) {
      return _json(request, 401, {'error': 'Webhook signature is invalid.'});
    }
    final body = raw.isEmpty ? <String, dynamic>{} : jsonDecode(raw) as Map<String, dynamic>;
    final eventId = '${body['eventId'] ?? body['id'] ?? ''}';
    final payment = _webhookPayment(body);
    final paymentId = payment['paymentId'] ?? '';
    final orderId = payment['orderId'] ?? '';
    if (eventId.isEmpty || paymentId.isEmpty || orderId.isEmpty) {
      return _json(request, 400, {'error': 'Webhook payload is incomplete.'});
    }
    final seen = _db.select(
      'SELECT event_id FROM webhook_events WHERE event_id = ?',
      [eventId],
    );
    if (seen.isNotEmpty) {
      return _json(request, 200, {'accepted': true, 'duplicate': true});
    }
    final orders = _db.select(
      'SELECT * FROM payment_orders WHERE id = ? OR razorpay_order_id = ?',
      [orderId, orderId],
    );
    if (orders.isEmpty) {
      return _json(request, 404, {'error': 'Payment order was not found.'});
    }
    final order = orders.first;
    final replay = _db.select(
      'SELECT payment_id FROM payment_transactions WHERE payment_id = ?',
      [paymentId],
    );
    if (replay.isEmpty && '${order['status']}' == 'CREATED') {
      final now = DateTime.now().millisecondsSinceEpoch;
      _db.execute(
        '''
        INSERT INTO payment_transactions (payment_id, order_id, outlet_id, status, created_at)
        VALUES (?, ?, ?, 'VERIFIED', ?)
        ''',
        [paymentId, order['id'], order['outlet_id'], now],
      );
      _db.execute(
        'UPDATE payment_orders SET status = ? WHERE id = ?',
        ['PAID', order['id']],
      );
      final planId = '${order['plan_id']}';
      final ends = DateTime.now()
          .add(Duration(days: _planDurations[planId] ?? 30))
          .millisecondsSinceEpoch;
      _db.execute(
        '''
        INSERT INTO outlet_subscriptions (outlet_id, status, plan_id, current_period_ends_at, updated_at)
        VALUES (?, 'ACTIVE', ?, ?, ?)
        ON CONFLICT(outlet_id) DO UPDATE SET
          status = 'ACTIVE',
          plan_id = excluded.plan_id,
          current_period_ends_at = excluded.current_period_ends_at,
          updated_at = excluded.updated_at
        ''',
        [order['outlet_id'], planId, ends, now],
      );
    }
    _db.execute(
      'INSERT INTO webhook_events (event_id, payment_id, processed_at) VALUES (?, ?, ?)',
      [eventId, paymentId, DateTime.now().millisecondsSinceEpoch],
    );
    return _json(request, 200, {
      'accepted': true,
      'outletId': order['outlet_id'],
      'orderId': order['id'],
    });
  }

  Map<String, String> _webhookPayment(Map<String, dynamic> body) {
    if (body['paymentId'] != null && body['orderId'] != null) {
      return {
        'paymentId': '${body['paymentId']}',
        'orderId': '${body['orderId']}',
      };
    }
    final payload = body['payload'];
    if (payload is Map && payload['payment'] is Map) {
      final entity = (payload['payment'] as Map)['entity'];
      if (entity is Map) {
        return {
          'paymentId': '${entity['id'] ?? ''}',
          'orderId': '${entity['order_id'] ?? ''}',
        };
      }
    }
    return {'paymentId': '', 'orderId': ''};
  }

  void _audit(String actorId, String outletId, String action) {
    _db.execute(
      '''
      INSERT INTO api_audit (id, actor_id, outlet_id, action, created_at)
      VALUES (?, ?, ?, ?, ?)
      ''',
      [
        'audit_${DateTime.now().microsecondsSinceEpoch}',
        actorId,
        outletId,
        action,
        DateTime.now().millisecondsSinceEpoch,
      ],
    );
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

String _hashPassword(String password, String salt) {
  var block = Hmac(sha256, utf8.encode(salt)).convert(utf8.encode(password)).bytes;
  for (var i = 0; i < 20000; i++) {
    block = Hmac(sha256, utf8.encode(salt)).convert(block).bytes;
  }
  return block.map((b) => b.toRadixString(16).padLeft(2, '0')).join();
}

String _randomHex(int length) {
  final random = Random.secure();
  final bytes = Uint8List.fromList(
    List<int>.generate(length, (_) => random.nextInt(256)),
  );
  return bytes.map((b) => b.toRadixString(16).padLeft(2, '0')).join();
}

bool _equal(String a, String b) {
  if (a.length != b.length) return false;
  var difference = 0;
  for (var i = 0; i < a.length; i++) {
    difference |= a.codeUnitAt(i) ^ b.codeUnitAt(i);
  }
  return difference == 0;
}
