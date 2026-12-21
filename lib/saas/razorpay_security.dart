import 'dart:convert';

import 'package:cryptography/cryptography.dart';

class RazorpaySecurity {
  const RazorpaySecurity._();

  static Future<String> hmacSha256Hex(String secret, String payload) async {
    final mac = await Hmac.sha256().calculateMac(
      utf8.encode(payload),
      secretKey: SecretKey(utf8.encode(secret)),
    );
    return mac.bytes.map((b) => b.toRadixString(16).padLeft(2, '0')).join();
  }

  static Future<bool> verifyPaymentSignature({
    required String secret,
    required String orderId,
    required String paymentId,
    required String signature,
  }) async {
    final expected = await hmacSha256Hex(secret, '$orderId|$paymentId');
    return _constantTimeEquals(expected, signature.toLowerCase());
  }

  static Future<bool> verifyWebhookSignature({
    required String secret,
    required String body,
    required String signature,
  }) async {
    final expected = await hmacSha256Hex(secret, body);
    return _constantTimeEquals(expected, signature.toLowerCase());
  }

  static bool _constantTimeEquals(String a, String b) {
    if (a.length != b.length) return false;
    var difference = 0;
    for (var i = 0; i < a.length; i++) {
      difference |= a.codeUnitAt(i) ^ b.codeUnitAt(i);
    }
    return difference == 0;
  }
}

class RazorpayConfig {
  const RazorpayConfig({
    required this.keyId,
    required this.keySecret,
    required this.webhookSecret,
    this.sandbox = true,
  });

  final String keyId;
  final String keySecret;
  final String webhookSecret;
  final bool sandbox;

  bool get isConfigured =>
      keyId.isNotEmpty && keySecret.isNotEmpty && webhookSecret.isNotEmpty;

  factory RazorpayConfig.fromEnvironment([Map<String, String>? env]) {
    final source = env ?? const <String, String>{};
    return RazorpayConfig(
      keyId: source['RAZORPAY_KEY_ID'] ?? '',
      keySecret: source['RAZORPAY_KEY_SECRET'] ?? '',
      webhookSecret: source['RAZORPAY_WEBHOOK_SECRET'] ?? '',
      sandbox: (source['RAZORPAY_MODE'] ?? 'sandbox') != 'live',
    );
  }
}
