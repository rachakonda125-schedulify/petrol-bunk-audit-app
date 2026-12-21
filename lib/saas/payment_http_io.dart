import 'dart:convert';
import 'dart:io';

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
  final client = HttpClient();
  try {
    final request = await client.openUrl(method, uri);
    headers?.forEach(request.headers.set);
    if (body != null) {
      request.headers.contentType = ContentType.json;
      request.write(jsonEncode(body));
    }
    final response = await request.close();
    final raw = await utf8.decoder.bind(response).join();
    final decoded = raw.isEmpty
        ? <String, dynamic>{}
        : jsonDecode(raw) as Map<String, dynamic>;
    return PaymentHttpResponse(response.statusCode, decoded);
  } finally {
    client.close(force: true);
  }
}
