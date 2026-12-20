import 'package:material_ui/material_ui.dart';

import '../data/authentication_repository.dart';
import '../data/database_provider.dart';
import 'pump_operator_dashboard_screen.dart';

class PumpOperatorLoginScreen extends StatefulWidget {
  const PumpOperatorLoginScreen({
    super.key,
    this.repository,
    this.authenticatedScreenBuilder,
  });

  final AuthenticationRepository? repository;
  final Widget Function(AuthenticatedSession session)?
  authenticatedScreenBuilder;

  @override
  State<PumpOperatorLoginScreen> createState() =>
      _PumpOperatorLoginScreenState();
}

class _PumpOperatorLoginScreenState extends State<PumpOperatorLoginScreen> {
  AuthenticationRepository get _authentication =>
      widget.repository ?? authenticationRepository;

  final _mobileController = TextEditingController();
  final _credentialController = TextEditingController();
  bool _busy = false;

  @override
  void dispose() {
    _mobileController.dispose();
    _credentialController.dispose();
    super.dispose();
  }

  Future<void> _signIn() async {
    if (_busy ||
        _mobileController.text.trim().isEmpty ||
        _credentialController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Enter your mobile number and password.')),
      );
      return;
    }
    setState(() => _busy = true);
    try {
      final session = await _authentication.signInPumpOperator(
        mobileNumber: _mobileController.text,
        credential: _credentialController.text,
      );
      if (!mounted) return;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) =>
              widget.authenticatedScreenBuilder?.call(session) ??
              PumpOperatorDashboardScreen(
                session: session,
                authentication: _authentication,
                database: _authentication.database,
              ),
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
    appBar: AppBar(title: const Text('Pump Operator Sign In')),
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
            controller: _credentialController,
            obscureText: true,
            decoration: const InputDecoration(labelText: 'Password'),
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
