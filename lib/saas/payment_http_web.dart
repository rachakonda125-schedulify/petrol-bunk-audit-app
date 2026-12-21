// ignore_for_file: avoid_web_libraries_in_flutter, deprecated_member_use

import 'dart:convert';
import 'dart:html' as html;

class PaymentHttpResponse {
  const PaymentHttpResponse(this.statusCode, this.body);

  final int statusCode;
  final Map<String, dynamic> body;
}

Future<PaymentHttpResponse> sendPaymentRequest({
  required String method,
  required Uri uri,
  Map<String, String>? headers,
  Map<String, Object?>? body,
}) async {
  final response = await html.HttpRequest.request(
    uri.toString(),
    method: method,
    requestHeaders: {
      'Content-Type': 'application/json',
      ...?headers,
    },
    sendData: body == null ? null : jsonEncode(body),
  );
  final raw = response.responseText ?? '';
  final decoded = raw.isEmpty
      ? <String, dynamic>{}
      : jsonDecode(raw) as Map<String, dynamic>;
  return PaymentHttpResponse(response.status ?? 0, decoded);
}
