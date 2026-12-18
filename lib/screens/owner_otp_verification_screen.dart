
import 'package:material_ui/material_ui.dart';

class OwnerOtpVerificationScreen extends StatefulWidget {
  final String mobileNumber;
  final String ownerName;

  const OwnerOtpVerificationScreen({
    super.key,
    required this.mobileNumber,
    this.ownerName = '',
  });

  @override
  State<OwnerOtpVerificationScreen> createState() =>
      _OwnerOtpVerificationScreenState();
}

class _OwnerOtpVerificationScreenState
    extends State<OwnerOtpVerificationScreen> {
  final _formKey = GlobalKey<FormState>();
  final _otpController = TextEditingController();

  bool _isVerified = false;

  static const String _testOtp = '123456';

  @override
  void dispose() {
    _otpController.dispose();
    super.dispose();
  }

  void _verifyOtp() {
    if (!_formKey.currentState!.validate()) return;

    if (_otpController.text.trim() == _testOtp) {
      setState(() {
        _isVerified = true;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Mobile number verified successfully!'),
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Invalid OTP. Please try again.'),
        ),
      );
    }
  }

  void _resendOtp() {
    _otpController.clear();

    setState(() {
      _isVerified = false;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Testing OTP: 123456'),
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
        title: const Text('Mobile Verification'),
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
                    const SizedBox(height: 30),
                    const Icon(
                      Icons.verified_user_outlined,
                      color: Color(0xFF1746A2),
                      size: 70,
                    ),
                    const SizedBox(height: 28),
                    const Text(
                      'Verify Your Mobile Number',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 25,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF173B78),
                      ),
                    ),
                    const SizedBox(height: 20),
                    if (widget.ownerName.isNotEmpty)
                      Text(
                        'Owner: ${widget.ownerName}',
                        textAlign: TextAlign.center,
                      ),
                    const SizedBox(height: 8),
                    Text(
                      'Mobile Number: ${widget.mobileNumber}',
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 36),
                    const Text(
                      'Enter 6-digit OTP',
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 10),
                    TextFormField(
                      controller: _otpController,
                      keyboardType: TextInputType.number,
                      maxLength: 6,
                      textAlign: TextAlign.center,
                      decoration: InputDecoration(
                        hintText: '000000',
                        counterText: '',
                        filled: true,
                        fillColor: Colors.white,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      validator: (value) {
                        if (value == null ||
                            !RegExp(r'^[0-9]{6}$')
                                .hasMatch(value.trim())) {
                          return 'Enter a valid 6-digit OTP';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 24),
                    SizedBox(
                      height: 54,
                      child: ElevatedButton(
                        onPressed: _isVerified ? null : _verifyOtp,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF1746A2),
                          foregroundColor: Colors.white,
                        ),
                        child: Text(
                          _isVerified ? 'MOBILE VERIFIED' : 'VERIFY OTP',
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    TextButton(
                      onPressed: _resendOtp,
                      child: const Text('Resend OTP'),
                    ),
                    const SizedBox(height: 20),
                    const Text(
                      'Testing OTP: 123456. Real SMS verification '
                      'will be integrated later.',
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
