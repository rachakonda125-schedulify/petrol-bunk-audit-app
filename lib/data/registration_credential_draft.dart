import 'dart:async';

/// Holds the registration credential only in memory between the approved
/// password and outlet screens. It is never placed in route arguments.
class RegistrationCredentialDraft {
  RegistrationCredentialDraft._();

  static final RegistrationCredentialDraft instance =
      RegistrationCredentialDraft._();

  String? _ownerName;
  String? _mobileNumber;
  String? _email;
  String? _password;
  Timer? _expiryTimer;

  void set({
    required String ownerName,
    required String mobileNumber,
    required String email,
    required String password,
  }) {
    clear();
    _ownerName = ownerName;
    _mobileNumber = mobileNumber;
    _email = email;
    _password = password;
    _expiryTimer = Timer(const Duration(minutes: 10), clear);
  }

  String? passwordFor({
    required String ownerName,
    required String mobileNumber,
    required String email,
  }) {
    if (_expiryTimer == null || !_expiryTimer!.isActive) {
      clear();
      return null;
    }
    if (_ownerName != ownerName ||
        _mobileNumber != mobileNumber ||
        _email != email) {
      return null;
    }
    return _password;
  }

  void clear() {
    _expiryTimer?.cancel();
    _expiryTimer = null;
    _ownerName = null;
    _mobileNumber = null;
    _email = null;
    _password = null;
  }
}
