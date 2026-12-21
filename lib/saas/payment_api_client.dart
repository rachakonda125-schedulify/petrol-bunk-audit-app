import 'payment_http.dart';

class PaymentApiException implements Exception {
  PaymentApiException(this.message, {this.statusCode});

  final String message;
  final int? statusCode;

  @override
  String toString() => message;
}

class PaymentApiSession {
  const PaymentApiSession({
    required this.token,
    required this.accountId,
    required this.outletId,
    required this.role,
  });

  final String token;
  final String accountId;
  final String outletId;
  final String role;
}

class PaymentApiOrder {
  const PaymentApiOrder({
    required this.orderId,
    required this.razorpayOrderId,
    required this.planId,
    required this.amountPaise,
    required this.status,
    required this.keyId,
    required this.sandbox,
    this.paymentId,
  });

  final String orderId;
  final String razorpayOrderId;
  final String planId;
  final int amountPaise;
  final String status;
  final String keyId;
  final bool sandbox;
  final String? paymentId;
}

class PaymentApiClient {
  PaymentApiClient({String? baseUrl})
    : baseUrl =
          baseUrl ??
          const String.fromEnvironment(
            'SCHEDULIFY_API_BASE',
            defaultValue: 'http://127.0.0.1:8080',
          );

  final String baseUrl;
  PaymentApiSession? session;

  Future<PaymentApiSession> ensureOwnerSession({
    required String mobileNumber,
    required String password,
    required String outletId,
    required String accountId,
    required String displayName,
  }) async {
    PaymentApiSession established;
    try {
      established = await login(mobileNumber: mobileNumber, password: password);
    } on PaymentApiException catch (error) {
      if (error.statusCode != 401) rethrow;
      established = await register(
        mobileNumber: mobileNumber,
        password: password,
        outletId: outletId,
        accountId: accountId,
        displayName: displayName,
      );
    }
    if (established.outletId != outletId) {
      session = null;
      throw PaymentApiException(
        'The payment session does not belong to this outlet.',
      );
    }
    return established;
  }

  Future<PaymentApiSession> login({
    required String mobileNumber,
    required String password,
  }) async {
    final response = await _send(
      'POST',
      '/api/v1/auth/login',
      body: {'mobileNumber': mobileNumber, 'password': password},
    );
    return _storeSession(response);
  }

  Future<PaymentApiSession> register({
    required String mobileNumber,
    required String password,
    required String outletId,
    required String accountId,
    required String displayName,
  }) async {
    final response = await _send(
      'POST',
      '/api/v1/auth/register',
      body: {
        'mobileNumber': mobileNumber,
        'password': password,
        'outletId': outletId,
        'accountId': accountId,
        'displayName': displayName,
      },
    );
    return _storeSession(response);
  }

  Future<PaymentApiOrder> createOrder({
    required String planId,
    required String idempotencyKey,
  }) async {
    final current = _requireSession();
    final response = await _send(
      'POST',
      '/api/v1/payments/orders',
      headers: {
        'Authorization': 'Bearer ${current.token}',
        'Idempotency-Key': idempotencyKey,
      },
      body: {'planId': planId},
    );
    return _order(response.body);
  }

  Future<PaymentApiOrder> orderStatus(String orderId) async {
    final current = _requireSession();
    final response = await _send(
      'GET',
      '/api/v1/payments/orders/$orderId',
      headers: {'Authorization': 'Bearer ${current.token}'},
    );
    return _order(response.body);
  }

  Future<Map<String, dynamic>> completeSandbox(String orderId) async {
    final current = _requireSession();
    final response = await _send(
      'POST',
      '/api/v1/payments/sandbox/complete',
      headers: {'Authorization': 'Bearer ${current.token}'},
      body: {'orderId': orderId},
    );
    return response.body;
  }

  Future<Map<String, dynamic>> verifyPayment({
    required String orderId,
    required String paymentId,
    required String signature,
  }) async {
    final current = _requireSession();
    final response = await _send(
      'POST',
      '/api/v1/payments/verify',
      headers: {'Authorization': 'Bearer ${current.token}'},
      body: {
        'orderId': orderId,
        'paymentId': paymentId,
        'signature': signature,
      },
    );
    return response.body;
  }

  PaymentApiSession _requireSession() {
    final current = session;
    if (current == null) {
      throw PaymentApiException(
        'Payment authentication is required before checkout.',
      );
    }
    return current;
  }

  PaymentApiSession _storeSession(PaymentHttpResponse response) {
    final stored = PaymentApiSession(
      token: '${response.body['token']}',
      accountId: '${response.body['accountId']}',
      outletId: '${response.body['outletId']}',
      role: '${response.body['role']}',
    );
    session = stored;
    return stored;
  }

  PaymentApiOrder _order(Map<String, dynamic> body) {
    return PaymentApiOrder(
      orderId: '${body['orderId']}',
      razorpayOrderId: '${body['razorpayOrderId']}',
      planId: '${body['planId']}',
      amountPaise: body['amountPaise'] as int,
      status: '${body['status']}',
      keyId: '${body['keyId'] ?? ''}',
      sandbox: body['sandbox'] == true,
      paymentId: body['paymentId'] == null ? null : '${body['paymentId']}',
    );
  }

  Future<PaymentHttpResponse> _send(
    String method,
    String path, {
    Map<String, String>? headers,
    Map<String, Object?>? body,
  }) async {
    try {
      final response = await sendPaymentRequest(
        method: method,
        uri: Uri.parse('$baseUrl$path'),
        headers: headers,
        body: body,
      );
      if (response.statusCode < 200 || response.statusCode >= 300) {
        throw PaymentApiException(
          '${response.body['error'] ?? 'Payment API request failed.'}',
          statusCode: response.statusCode,
        );
      }
      return response;
    } on PaymentApiException {
      rethrow;
    } catch (_) {
      throw PaymentApiException(
        'The payment server could not be reached. The order was not activated.',
      );
    }
  }
}

final paymentApiClient = PaymentApiClient();
