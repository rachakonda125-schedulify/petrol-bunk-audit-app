import 'dart:math';

import 'package:cryptography/cryptography.dart';

class HashedCredential {
  const HashedCredential({required this.hash, required this.salt});

  final String hash;
  final String salt;
}

/// PBKDF2-HMAC-SHA256, 600,000 iterations, 256-bit output, 128-bit random salt.
/// The work factor follows the current OWASP PBKDF2-HMAC-SHA256 guidance.
class CredentialSecurity {
  static const int iterations = 600000;
  static const int _saltLength = 16;
  static const int _keyLengthBytes = 32;

  final Pbkdf2 _pbkdf2;
  final Random _secureRandom;

  CredentialSecurity({Random? secureRandom, int workFactor = iterations})
    : _secureRandom = secureRandom ?? Random.secure(),
      _pbkdf2 = Pbkdf2(
        macAlgorithm: Hmac.sha256(),
        iterations: workFactor,
        bits: _keyLengthBytes * 8,
      );

  Future<HashedCredential> hash(String secret) async {
    final saltBytes = List<int>.generate(
      _saltLength,
      (_) => _secureRandom.nextInt(256),
      growable: false,
    );
    final result = await _pbkdf2.deriveKeyFromPassword(
      password: secret,
      nonce: saltBytes,
    );
    return HashedCredential(
      hash: _toHex(await result.extractBytes()),
      salt: _toHex(saltBytes),
    );
  }

  Future<bool> verify(
    String secret, {
    required String expectedHash,
    required String salt,
  }) async {
    final result = await _pbkdf2.deriveKeyFromPassword(
      password: secret,
      nonce: _fromHex(salt),
    );
    return _constantTimeEquals(
      _fromHex(expectedHash),
      await result.extractBytes(),
    );
  }

  static String _toHex(List<int> bytes) =>
      bytes.map((byte) => byte.toRadixString(16).padLeft(2, '0')).join();

  static List<int> _fromHex(String value) {
    if (value.length.isOdd || !RegExp(r'^[0-9a-fA-F]*$').hasMatch(value)) {
      throw const FormatException('Credential encoding is invalid.');
    }
    return [
      for (var i = 0; i < value.length; i += 2)
        int.parse(value.substring(i, i + 2), radix: 16),
    ];
  }

  static bool _constantTimeEquals(List<int> a, List<int> b) {
    var difference = a.length ^ b.length;
    final maxLength = max(a.length, b.length);
    for (var i = 0; i < maxLength; i++) {
      difference |= (i < a.length ? a[i] : 0) ^ (i < b.length ? b[i] : 0);
    }
    return difference == 0;
  }
}
