import 'dart:convert';
import 'dart:io';

import 'package:crypto/crypto.dart';
import 'package:schedulify_backend/api_server.dart';
import 'package:test/test.dart';

void main() {
  late ApiServer server;
  late Directory temp;

  setUp(() async {
    temp = await Directory.systemTemp.createTemp('schedulify-api');
    server = await ApiServer.bind(
      address: InternetAddress.loopbackIPv4,
      port: 0,
      databasePath: '${temp.path}/api.sqlite',
      env: {
        'RAZORPAY_KEY_ID': 'rzp_test_sandbox',
        'RAZORPAY_KEY_SECRET': 'sandbox_secret',
        'RAZORPAY_WEBHOOK_SECRET': 'sandbox_webhook',
        'RAZORPAY_MODE': 'sandbox',
      },
    );
  });

  tearDown(() async {
    await server.close();
    await temp.delete(recursive: true);
  });

  Future<HttpClientResponse> send(
    String method,
    String path, {
    Map<String, String>? headers,
    Object? body,
  }) async {
    final client = HttpClient();
    final request = await client.openUrl(
      method,
      Uri.parse('http://127.0.0.1:${server.port}$path'),
    );
    headers?.forEach(request.headers.set);
    if (body != null) {
      request.headers.contentType = ContentType.json;
      request.write(jsonEncode(body));
    }
    return request.close();
  }

  test('health endpoint is versioned', () async {
    final response = await send('GET', '/api/v1/health');
    expect(response.statusCode, 200);
    final body = jsonDecode(await utf8.decoder.bind(response).join()) as Map;
    expect(body['version'], 'v1');
  });

  test('order creation is idempotent and verification rejects bad signatures', () async {
    final created = await send(
      'POST',
      '/api/v1/payments/orders',
      headers: {'idempotency-key': 'k1'},
      body: {'amountPaise': 50000},
    );
    expect(created.statusCode, 201);
    final first = jsonDecode(await utf8.decoder.bind(created).join()) as Map;
    final replay = await send(
      'POST',
      '/api/v1/payments/orders',
      headers: {'idempotency-key': 'k1'},
      body: {'amountPaise': 50000},
    );
    final second = jsonDecode(await utf8.decoder.bind(replay).join()) as Map;
    expect(second['orderId'], first['orderId']);

    final bad = await send(
      'POST',
      '/api/v1/payments/verify',
      body: {
        'orderId': first['orderId'],
        'paymentId': 'pay_1',
        'signature': '00',
      },
    );
    expect(bad.statusCode, 401);

    final signature = Hmac(sha256, utf8.encode('sandbox_secret'))
        .convert(utf8.encode('${first['orderId']}|pay_1'))
        .toString();
    final good = await send(
      'POST',
      '/api/v1/payments/verify',
      body: {
        'orderId': first['orderId'],
        'paymentId': 'pay_1',
        'signature': signature,
      },
    );
    expect(good.statusCode, 200);
  });

  test('webhook signature is required', () async {
    final rejected = await send(
      'POST',
      '/api/v1/payments/webhook',
      headers: {'x-razorpay-signature': '00'},
      body: {'event': 'payment.captured'},
    );
    expect(rejected.statusCode, 401);
  });
}
