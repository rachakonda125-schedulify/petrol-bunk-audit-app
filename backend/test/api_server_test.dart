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

  Future<Map<String, dynamic>> jsonOf(HttpClientResponse response) async {
    return jsonDecode(await utf8.decoder.bind(response).join())
        as Map<String, dynamic>;
  }

  Future<String> enroll({
    required String outletId,
    required String accountId,
    required String mobile,
  }) async {
    final response = await send(
      'POST',
      '/api/v1/auth/register',
      body: {
        'outletId': outletId,
        'accountId': accountId,
        'mobileNumber': mobile,
        'password': 'OwnerSecret1!',
        'displayName': 'Owner',
      },
    );
    expect(response.statusCode, 200);
    return '${(await jsonOf(response))['token']}';
  }

  test('health endpoint is versioned', () async {
    final response = await send('GET', '/api/v1/health');
    expect(response.statusCode, 200);
    final body = await jsonOf(response);
    expect(body['version'], 'v1');
  });

  test('unauthenticated order creation is rejected', () async {
    final created = await send(
      'POST',
      '/api/v1/payments/orders',
      headers: {'idempotency-key': 'k1'},
      body: {'planId': 'plan_monthly', 'outletId': 'outlet-1'},
    );
    expect(created.statusCode, 401);
  });

  test('order creation is bound to the authenticated outlet', () async {
    final token = await enroll(
      outletId: 'outlet-1',
      accountId: 'owner-1',
      mobile: '9000000001',
    );
    final other = await enroll(
      outletId: 'outlet-2',
      accountId: 'owner-2',
      mobile: '9000000002',
    );

    final mismatch = await send(
      'POST',
      '/api/v1/payments/orders',
      headers: {
        'authorization': 'Bearer $token',
        'idempotency-key': 'k-mismatch',
      },
      body: {'planId': 'plan_monthly', 'outletId': 'outlet-2'},
    );
    expect(mismatch.statusCode, 403);

    final created = await send(
      'POST',
      '/api/v1/payments/orders',
      headers: {'authorization': 'Bearer $token', 'idempotency-key': 'k1'},
      body: {'planId': 'plan_monthly'},
    );
    expect(created.statusCode, 201);
    final first = await jsonOf(created);
    expect(first['amountPaise'], 50000);
    expect(first.containsKey('keySecret'), isFalse);

    final replay = await send(
      'POST',
      '/api/v1/payments/orders',
      headers: {'authorization': 'Bearer $token', 'idempotency-key': 'k1'},
      body: {'planId': 'plan_monthly'},
    );
    final second = await jsonOf(replay);
    expect(second['orderId'], first['orderId']);

    final stolen = await send(
      'GET',
      '/api/v1/payments/orders/${first['orderId']}',
      headers: {'authorization': 'Bearer $other'},
    );
    expect(stolen.statusCode, 404);

    final bad = await send(
      'POST',
      '/api/v1/payments/verify',
      headers: {'authorization': 'Bearer $token'},
      body: {
        'orderId': first['orderId'],
        'paymentId': 'pay_1',
        'signature': '00',
      },
    );
    expect(bad.statusCode, 401);

    final cross = await send(
      'POST',
      '/api/v1/payments/verify',
      headers: {'authorization': 'Bearer $other'},
      body: {
        'orderId': first['orderId'],
        'paymentId': 'pay_cross',
        'signature': '00',
      },
    );
    expect(cross.statusCode, 404);

    final signature = Hmac(sha256, utf8.encode('sandbox_secret'))
        .convert(utf8.encode('${first['razorpayOrderId']}|pay_1'))
        .toString();
    final good = await send(
      'POST',
      '/api/v1/payments/verify',
      headers: {'authorization': 'Bearer $token'},
      body: {
        'orderId': first['orderId'],
        'paymentId': 'pay_1',
        'signature': signature,
      },
    );
    expect(good.statusCode, 200);

    final duplicate = await send(
      'POST',
      '/api/v1/payments/verify',
      headers: {'authorization': 'Bearer $token'},
      body: {
        'orderId': first['orderId'],
        'paymentId': 'pay_1',
        'signature': signature,
      },
    );
    expect(duplicate.statusCode, 409);

    final status = await send(
      'GET',
      '/api/v1/payments/orders/${first['orderId']}',
      headers: {'authorization': 'Bearer $token'},
    );
    expect(status.statusCode, 200);
    final recovered = await jsonOf(status);
    expect(recovered['status'], 'PAID');
    expect(recovered['paymentId'], 'pay_1');

    final unauthStatus = await send(
      'GET',
      '/api/v1/payments/orders/${first['orderId']}',
    );
    expect(unauthStatus.statusCode, 401);
  });

  test('sandbox complete requires auth and webhook processing is idempotent', () async {
    final token = await enroll(
      outletId: 'outlet-1',
      accountId: 'owner-1',
      mobile: '9000000001',
    );
    final created = await send(
      'POST',
      '/api/v1/payments/orders',
      headers: {'authorization': 'Bearer $token', 'idempotency-key': 'sand-1'},
      body: {'planId': 'plan_yearly'},
    );
    final order = await jsonOf(created);

    final unauth = await send(
      'POST',
      '/api/v1/payments/sandbox/complete',
      body: {'orderId': order['orderId']},
    );
    expect(unauth.statusCode, 401);

    final completed = await send(
      'POST',
      '/api/v1/payments/sandbox/complete',
      headers: {'authorization': 'Bearer $token'},
      body: {'orderId': order['orderId']},
    );
    expect(completed.statusCode, 200);
    final paid = await jsonOf(completed);
    expect(paid['verified'], isTrue);

    final webhookBody = jsonEncode({
      'eventId': 'evt_1',
      'orderId': order['orderId'],
      'paymentId': paid['paymentId'],
    });
    final signature = Hmac(sha256, utf8.encode('sandbox_webhook'))
        .convert(utf8.encode(webhookBody))
        .toString();
    final webhook = await send(
      'POST',
      '/api/v1/payments/webhook',
      headers: {'x-razorpay-signature': signature},
      body: jsonDecode(webhookBody),
    );
    expect(webhook.statusCode, 200);

    final duplicate = await send(
      'POST',
      '/api/v1/payments/webhook',
      headers: {'x-razorpay-signature': signature},
      body: jsonDecode(webhookBody),
    );
    expect(duplicate.statusCode, 200);
    expect((await jsonOf(duplicate))['duplicate'], isTrue);

    final rejected = await send(
      'POST',
      '/api/v1/payments/webhook',
      headers: {'x-razorpay-signature': '00'},
      body: {'event': 'payment.captured'},
    );
    expect(rejected.statusCode, 401);
  });
}
