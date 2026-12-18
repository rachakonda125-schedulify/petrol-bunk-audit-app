import 'package:material_ui/material_ui.dart';
import 'owner_password_creation_screen.dart';

class OwnerEmailRegistrationScreen extends StatefulWidget {
  final String ownerName;
  final String mobileNumber;

  const OwnerEmailRegistrationScreen({
    super.key,
    required this.ownerName,
    required this.mobileNumber,
  });

  @override
  State<OwnerEmailRegistrationScreen> createState() =>
      _OwnerEmailRegistrationScreenState();
}

class _OwnerEmailRegistrationScreenState
    extends State<OwnerEmailRegistrationScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  void _continueToPassword() {
  if (!_formKey.currentState!.validate()) return;

  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (context) => OwnerPasswordCreationScreen(
        ownerName: widget.ownerName,
        mobileNumber: widget.mobileNumber,
        email: _emailController.text.trim(),
      ),
    ),
  );
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FB),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF5F7FB),
        foregroundColor: const Color(0xFF173B78),
        elevation: 0,
        title: const Text('Email Registration'),
      ),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const SizedBox(height: 25),
                    const Icon(
                      Icons.mark_email_read_outlined,
                      size: 70,
                      color: Color(0xFF1746A2),
                    ),
                    const SizedBox(height: 25),
                    const Text(
                      'Register Your Email',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 25,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF173B78),
                      ),
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      'Enter your email address. We will use it '
                      'for account verification and important updates.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.blueGrey,
                        height: 1.5,
                      ),
                    ),
                    const SizedBox(height: 30),
                    Text(
                      'Owner: ${widget.ownerName}',
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Mobile: ${widget.mobileNumber}',
                      style: const TextStyle(
                        color: Colors.blueGrey,
                      ),
                    ),
                    const SizedBox(height: 28),
                    const Text(
                      'Email Address',
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 10),
                    TextFormField(
                      controller: _emailController,
                      keyboardType: TextInputType.emailAddress,
                      decoration: InputDecoration(
                        hintText: 'example@email.com',
                        prefixIcon: const Icon(Icons.email_outlined),
                        filled: true,
                        fillColor: Colors.white,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      validator: (value) {
                        final email = value?.trim() ?? '';

                        if (email.isEmpty) {
                          return 'Please enter your email address';
                        }

                        if (!RegExp(
                          r'^[^@\s]+@[^@\s]+\.[^@\s]+$',
                        ).hasMatch(email)) {
                          return 'Please enter a valid email address';
                        }

                        return null;
                      },
                    ),
                    const SizedBox(height: 28),
                    SizedBox(
                      height: 54,
                      child: ElevatedButton(
                        onPressed: _continueToPassword,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF1746A2),
                          foregroundColor: Colors.white,
                        ),
                        child: const Text('CONTINUE'),
                      ),
                    ),
                    const SizedBox(height: 20),
                    const Text(
                      'Email verification will be implemented '
                      'with the backend.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.blueGrey,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}