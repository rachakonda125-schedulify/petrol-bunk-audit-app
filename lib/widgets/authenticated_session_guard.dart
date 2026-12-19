import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../data/authentication_repository.dart';
import '../data/database_provider.dart' as provider;

final AuthenticationRepository _defaultAuthenticationRepository =
    provider.authenticationRepository;

/// Keeps authenticated routes current when accounts are revoked elsewhere.
class AuthenticatedSessionGuard extends StatefulWidget {
  AuthenticatedSessionGuard({
    super.key,
    required this.session,
    required this.child,
    AuthenticationRepository? authenticationRepository,
  }) : authenticationRepository =
           authenticationRepository ?? _defaultAuthenticationRepository;

  final AuthenticatedSession session;
  final Widget child;
  final AuthenticationRepository authenticationRepository;

  /// Checks at the operation boundary, while the route guard checks on open,
  /// app resume, and periodically while the route remains mounted.
  static Future<bool> ensureActive(
    BuildContext context,
    AuthenticatedSession? session, {
    AuthenticationRepository? repository,
  }) async {
    if (session == null) return true;
    try {
      await (repository ?? _defaultAuthenticationRepository)
          .requireActiveSession(session);
      return true;
    } catch (_) {
      if (context.mounted) {
        Navigator.of(context).pushNamedAndRemoveUntil('/', (_) => false);
      }
      return false;
    }
  }

  @override
  State<AuthenticatedSessionGuard> createState() =>
      _AuthenticatedSessionGuardState();
}

class _AuthenticatedSessionGuardState extends State<AuthenticatedSessionGuard>
    with WidgetsBindingObserver {
  Timer? _timer;
  bool _checking = true;
  bool _expired = false;
  bool _checkInProgress = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _checkSession();
    _timer = Timer.periodic(const Duration(seconds: 2), (_) => _checkSession());
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) _checkSession();
  }

  Future<void> _checkSession() async {
    if (_checkInProgress || _expired) return;
    _checkInProgress = true;
    try {
      await widget.authenticationRepository.requireActiveSession(
        widget.session,
      );
      if (mounted && _checking) setState(() => _checking = false);
    } catch (_) {
      if (!mounted) return;
      _expired = true;
      setState(() => _checking = false);
      Navigator.of(context).pushNamedAndRemoveUntil('/', (_) => false);
    } finally {
      _checkInProgress = false;
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_checking || _expired) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }
    return widget.child;
  }
}
