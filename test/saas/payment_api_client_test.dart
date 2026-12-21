import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:petrol_bunk_audit_app/saas/payment_api_client.dart';

void main() {
  late HttpServer server;
  late PaymentApiClient client;
  String? lastAuth;
  String? lastOutletHeader;
  Map<String, dynamic>? lastOrderBody;

  setUp(() async {
    lastAuth = null;
    lastOutletHeader = null;
    lastOrderBody = null;
    server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
    server.listen((request) async {
      final raw = await utf8.decoder.bind(request).join();
      final body = raw.isEmpty
          ? <String, dynamic>{}
          : jsonDecode(raw) as Map<String, dynamic>;
      request.response.headers.contentType = ContentType.json;
      if (request.uri.path == '/api/v1/auth/login') {
        request.response.write(
          jsonEncode({
            'token': 'tok_owner_1',
            'accountId': 'owner-1',
            'outletId': 'outlet-1',
            'role': 'OWNER',
          }),
        );
      } else if (request.uri.path == '/api/v1/payments/orders') {
        lastAuth = request.headers.value('authorization');
        lastOutletHeader = request.headers.value('idempotency-key');
        lastOrderBody = body;
        if (lastAuth != 'Bearer tok_owner_1') {
          request.response.statusCode = 401;
          request.response.write(
            jsonEncode({'error': 'Authenticated outlet session is required.'}),
          );
        } else {
          request.response.statusCode = 201;
          request.response.write(
            jsonEncode({
              'orderId': 'order_sandbox_1',
              'razorpayOrderId': 'order_sandbox_1',
              'planId': body['planId'],
              'amountPaise': 50000,
              'status': 'CREATED',
              'keyId': 'rzp_test_sandbox',
              'sandbox': true,
            }),
          );
        }
      } else if (request.method == 'GET' &&
          request.uri.path == '/api/v1/payments/orders/order_sandbox_1') {
        request.response.write(
          jsonEncode({
            'orderId': 'order_sandbox_1',
            'razorpayOrderId': 'order_sandbox_1',
            'planId': 'plan_monthly',
            'amountPaise': 50000,
            'status': 'PAID',
            'paymentId': 'pay_sandbox_1',
            'keyId': 'rzp_test_sandbox',
            'sandbox': true,
          }),
        );
      } else if (request.uri.path == '/api/v1/payments/sandbox/complete') {
        request.response.write(
          jsonEncode({
            'verified': true,
            'activateSubscription': true,
            'paymentId': 'pay_sandbox_1',
            'orderId': body['orderId'],
          }),
        );
      } else {
        request.response.statusCode = 404;
        request.response.write(jsonEncode({'error': 'Not found.'}));
      }
      await request.response.close();
    });
    client = PaymentApiClient(baseUrl: 'http://127.0.0.1:${server.port}');
  });

  tearDown(() async {
    await server.close(force: true);
  });

  test('order creation sends the bearer token and never a client secret', () async {
    await client.login(mobileNumber: '9000000001', password: 'OwnerSecret1!');
    final order = await client.createOrder(
      planId: 'plan_monthly',
      idempotencyKey: 'k1',
    );
    expect(order.orderId, 'order_sandbox_1');
    expect(lastAuth, 'Bearer tok_owner_1');
    expect(lastOutletHeader, 'k1');
    expect(lastOrderBody!.containsKey('outletId'), isFalse);
    expect(lastOrderBody!.containsKey('keySecret'), isFalse);
    final completed = await client.completeSandbox(order.orderId);
    expect(completed['verified'], isTrue);
    final recovered = await client.orderStatus(order.orderId);
    expect(recovered.status, 'PAID');
    expect(recovered.paymentId, 'pay_sandbox_1');
  });

  test('unauthenticated client cannot create a payment order', () async {
    await expectLater(
      client.createOrder(planId: 'plan_monthly', idempotencyKey: 'k2'),
      throwsA(isA<PaymentApiException>()),
    );
  });
}
