import 'package:material_ui/material_ui.dart';

import '../data/database_provider.dart';
import 'accountant_dashboard_screen.dart';

class AccountantLoginScreen extends StatefulWidget {
  const AccountantLoginScreen({super.key});

  @override
  State<AccountantLoginScreen> createState() => _AccountantLoginScreenState();
}

class _AccountantLoginScreenState extends State<AccountantLoginScreen> {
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
    setState(() => _busy = true);
    try {
      final session = await authenticationRepository.signInAccountant(
        mobileNumber: _mobileController.text,
        credential: _credentialController.text,
      );
      if (!mounted) return;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => AccountantDashboardScreen(session: session),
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
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Accountant sign in')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            TextField(
              controller: _mobileController,
              decoration: const InputDecoration(labelText: 'Mobile number'),
            ),
            TextField(
              controller: _credentialController,
              obscureText: true,
              decoration: const InputDecoration(labelText: 'Password'),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: _busy ? null : _signIn,
              child: const Text('SIGN IN'),
            ),
          ],
        ),
      ),
    );
  }
}
