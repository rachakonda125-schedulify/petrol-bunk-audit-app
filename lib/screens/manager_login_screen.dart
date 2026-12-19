import 'package:material_ui/material_ui.dart';

import '../data/authentication_repository.dart';
import '../data/database_provider.dart';
import 'authenticated_dashboard_screen.dart';

class ManagerLoginScreen extends StatefulWidget {
  const ManagerLoginScreen({
    super.key,
    this.repository,
    this.authenticatedScreenBuilder,
  });

  final AuthenticationRepository? repository;
  final Widget Function(AuthenticatedSession session)?
  authenticatedScreenBuilder;

  @override
  State<ManagerLoginScreen> createState() => _ManagerLoginScreenState();
}

class _ManagerLoginScreenState extends State<ManagerLoginScreen> {
  AuthenticationRepository get _authenticationRepository =>
      widget.repository ?? authenticationRepository;

  final _mobileController = TextEditingController();
  final _pinController = TextEditingController();
  bool _busy = false;

  @override
  void dispose() {
    _mobileController.dispose();
    _pinController.dispose();
    super.dispose();
  }

  Future<void> _signIn() async {
    if (_mobileController.text.trim().isEmpty || _pinController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Enter your mobile number and PIN.')),
      );
      return;
    }
    if (!AuthenticationRepository.isValidManagerPin(_pinController.text)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('PIN must be exactly 8 digits.')),
      );
      return;
    }
    setState(() => _busy = true);
    try {
      final session = await _authenticationRepository.signInManager(
        mobileNumber: _mobileController.text,
        pin: _pinController.text,
      );
      if (!mounted) return;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) =>
              widget.authenticatedScreenBuilder?.call(session) ??
              AuthenticatedDashboardScreen(session: session),
        ),
      );
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              'Unable to sign in. Check your credentials or try again later.',
            ),
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Manager Sign In')),
    body: Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        children: [
          TextField(
            controller: _mobileController,
            keyboardType: TextInputType.phone,
            decoration: const InputDecoration(labelText: 'Mobile number'),
          ),
          TextField(
            controller: _pinController,
            keyboardType: TextInputType.number,
            obscureText: true,
            decoration: const InputDecoration(labelText: 'PIN'),
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: _busy ? null : _signIn,
            child: Text(_busy ? 'Signing in…' : 'SIGN IN'),
          ),
        ],
      ),
    ),
  );
}
