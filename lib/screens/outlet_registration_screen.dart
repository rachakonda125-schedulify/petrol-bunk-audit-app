import 'package:material_ui/material_ui.dart';

import '../data/authentication_repository.dart';
import '../data/database_provider.dart';
import '../data/outlet_repository.dart';
import '../data/registration_credential_draft.dart';
import 'dispenser_configuration_screen.dart';
import 'owner_login_screen.dart';

class OutletRegistrationScreen extends StatefulWidget {
  final String ownerName;
  final String mobileNumber;
  final String email;
  final OutletRepository? repository;
  final AuthenticationRepository? authentication;

  const OutletRegistrationScreen({
    super.key,
    required this.ownerName,
    required this.mobileNumber,
    required this.email,
    this.repository,
    this.authentication,
  });

  @override
  State<OutletRegistrationScreen> createState() =>
      _OutletRegistrationScreenState();
}

class _OutletRegistrationScreenState extends State<OutletRegistrationScreen> {
  final _formKey = GlobalKey<FormState>();

  final _outletNameController = TextEditingController();
  final _dealerCodeController = TextEditingController();
  final _addressController = TextEditingController();
  final _cityController = TextEditingController();
  final _pinCodeController = TextEditingController();

  String? _oilCompany;
  String? _state;

  int? _numberOfPumps;
  int? _msNozzles;
  int? _hsdNozzles;
  bool _isSubmitting = false;
  String? _savedOutletId;

  OutletRepository get _repository =>
      widget.repository ?? OutletRepository(appDatabase);
  AuthenticationRepository get _authentication =>
      widget.authentication ?? authenticationRepository;

  final List<String> _states = [
    'Andhra Pradesh',
    'Telangana',
    'Tamil Nadu',
    'Karnataka',
    'Kerala',
    'Other',
  ];

  int get _totalNozzles => (_msNozzles ?? 0) + (_hsdNozzles ?? 0);

  @override
  void dispose() {
    _outletNameController.dispose();
    _dealerCodeController.dispose();
    _addressController.dispose();
    _cityController.dispose();
    _pinCodeController.dispose();
    super.dispose();
  }

  Future<void> _registerOutlet() async {
    if (_isSubmitting) return;
    if (!_formKey.currentState!.validate()) return;

    if (_numberOfPumps == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select the number of pumps.')),
      );
      return;
    }

    final outletId = _savedOutletId ??
        'outlet_${DateTime.now().microsecondsSinceEpoch}';

    final repository = _repository;
    final password = RegistrationCredentialDraft.instance.passwordFor(
      ownerName: widget.ownerName,
      mobileNumber: widget.mobileNumber,
      email: widget.email,
    );

    if (password == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Registration expired. Please start again.'),
        ),
      );
      return;
    }

    setState(() => _isSubmitting = true);
    try {
      final credential = await _authentication.hashCredential(
        password,
      );
      if (_savedOutletId == null) {
        final accountId = 'owner_${DateTime.now().microsecondsSinceEpoch}';
        await repository.saveOutlet(
          id: outletId,
          ownerName: widget.ownerName,
          name: _outletNameController.text.trim(),
          dealerCode: _dealerCodeController.text.trim(),
          oilCompany: _oilCompany!,
          address: _addressController.text.trim(),
          city: _cityController.text.trim(),
          state: _state!,
          pinCode: _pinCodeController.text.trim(),
          numberOfPumps: _numberOfPumps!,
          ownerAccount: OwnerAccountSetup(
            accountId: accountId,
            displayName: widget.ownerName,
            mobileNumber: widget.mobileNumber,
            email: widget.email,
            credential: credential,
          ),
        );
        _savedOutletId = outletId;
      }

      final session = await _authentication.signInOwner(
        mobileNumber: widget.mobileNumber,
        password: password,
      );
      RegistrationCredentialDraft.instance.clear();

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Outlet registered successfully.')),
      );

      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(
          builder: (context) => DispenserConfigurationScreen(
            outletId: outletId,
            repository: repository,
            session: session,
            expectedMsNozzles: _msNozzles ?? 0,
            expectedHsdNozzles: _hsdNozzles ?? 0,
          ),
        ),
        (_) => false,
      );
    } catch (error) {
      if (!mounted) return;

      if (_savedOutletId != null) {
        await showDialog<void>(
          context: context,
          builder: (dialogContext) => AlertDialog(
            title: const Text('Outlet registered'),
            content: const Text(
              'Registration succeeded, but automatic sign-in or navigation '
              'needs attention. Your outlet is saved. Sign in with the '
              'mobile number and password you created.',
            ),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.pop(dialogContext);
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(builder: (_) => const OwnerLoginScreen()),
                    (_) => false,
                  );
                },
                child: const Text('GO TO OWNER LOGIN'),
              ),
              TextButton(
                onPressed: () => Navigator.pop(dialogContext),
                child: const Text('TRY AGAIN'),
              ),
            ],
          ),
        );
      } else {
        final message = error is StateError
            ? error.message
            : 'Could not complete registration. Check the details and try again.';
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(message)),
        );
      }
    } finally {
      if (mounted) setState(() => _isSubmitting = false);
    }
  }

  Widget _countDropdown({
    required String label,
    required int? value,
    required ValueChanged<int?> onChanged,
    required int maximum,
    int minimum = 0,
  }) {
    return DropdownButtonFormField<int>(
      initialValue: value,
      decoration: InputDecoration(
        labelText: label,
        border: const OutlineInputBorder(),
      ),
      items: List.generate(maximum - minimum + 1, (index) {
        final number = minimum + index;
        return DropdownMenuItem<int>(value: number, child: Text('$number'));
      }),
      onChanged: onChanged,
      validator: (value) => value == null ? 'Select $label' : null,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FB),
      appBar: AppBar(
        title: const Text('Outlet Registration'),
        backgroundColor: const Color(0xFFF5F7FB),
        foregroundColor: const Color(0xFF173B78),
        elevation: 0,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 480),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const Icon(
                      Icons.local_gas_station,
                      size: 65,
                      color: Color(0xFF1746A2),
                    ),
                    const SizedBox(height: 18),
                    const Text(
                      'Register Your Fuel Outlet',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF173B78),
                      ),
                    ),
                    const SizedBox(height: 12),

                    Text(
                      'Owner: ${widget.ownerName}',
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                    Text('Mobile: ${widget.mobileNumber}'),
                    Text('Email: ${widget.email}'),

                    const SizedBox(height: 25),

                    TextFormField(
                      controller: _outletNameController,
                      decoration: const InputDecoration(
                        labelText: 'Outlet Name',
                        border: OutlineInputBorder(),
                      ),
                      validator: (value) =>
                          value == null || value.trim().isEmpty
                          ? 'Enter outlet name'
                          : null,
                    ),
                    const SizedBox(height: 16),

                    DropdownButtonFormField<String>(
                      initialValue: _oilCompany,
                      decoration: const InputDecoration(
                        labelText: 'Oil Company',
                        border: OutlineInputBorder(),
                      ),
                      items: ['BPCL', 'IOCL', 'HPCL', 'Other']
                          .map(
                            (company) => DropdownMenuItem<String>(
                              value: company,
                              child: Text(company),
                            ),
                          )
                          .toList(),
                      onChanged: (value) {
                        setState(() => _oilCompany = value);
                      },
                      validator: (value) =>
                          value == null ? 'Select oil company' : null,
                    ),
                    const SizedBox(height: 16),

                    TextFormField(
                      controller: _dealerCodeController,
                      decoration: const InputDecoration(
                        labelText: 'Dealer Code',
                        border: OutlineInputBorder(),
                      ),
                      validator: (value) =>
                          value == null || value.trim().isEmpty
                          ? 'Enter dealer code'
                          : null,
                    ),
                    const SizedBox(height: 16),

                    TextFormField(
                      controller: _addressController,
                      maxLines: 2,
                      decoration: const InputDecoration(
                        labelText: 'Outlet Address',
                        border: OutlineInputBorder(),
                      ),
                      validator: (value) =>
                          value == null || value.trim().isEmpty
                          ? 'Enter outlet address'
                          : null,
                    ),
                    const SizedBox(height: 16),

                    TextFormField(
                      controller: _cityController,
                      decoration: const InputDecoration(
                        labelText: 'City / Town',
                        border: OutlineInputBorder(),
                      ),
                      validator: (value) =>
                          value == null || value.trim().isEmpty
                          ? 'Enter city or town'
                          : null,
                    ),
                    const SizedBox(height: 16),

                    DropdownButtonFormField<String>(
                      initialValue: _state,
                      decoration: const InputDecoration(
                        labelText: 'State',
                        border: OutlineInputBorder(),
                      ),
                      items: _states
                          .map(
                            (state) => DropdownMenuItem<String>(
                              value: state,
                              child: Text(state),
                            ),
                          )
                          .toList(),
                      onChanged: (value) {
                        setState(() => _state = value);
                      },
                      validator: (value) =>
                          value == null ? 'Select state' : null,
                    ),
                    const SizedBox(height: 16),

                    TextFormField(
                      controller: _pinCodeController,
                      keyboardType: TextInputType.number,
                      maxLength: 6,
                      decoration: const InputDecoration(
                        labelText: 'PIN Code',
                        border: OutlineInputBorder(),
                      ),
                      validator: (value) {
                        if (value == null ||
                            !RegExp(r'^\d{6}$').hasMatch(value.trim())) {
                          return 'Enter a valid 6-digit PIN code';
                        }
                        return null;
                      },
                    ),

                    const SizedBox(height: 20),

                    const Text(
                      'Dispenser Machine Configuration',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF173B78),
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Enter the number of physical dispensing machines. '
                      'You will configure each machine and its nozzles on the next screen.',
                      style: TextStyle(color: Colors.blueGrey),
                    ),
                    const SizedBox(height: 16),

                    _countDropdown(
                      label: 'Number of Dispenser Machines',
                      value: _numberOfPumps,
                      maximum: 12,
                      minimum: 1,
                      onChanged: (value) {
                        setState(() => _numberOfPumps = value);
                      },
                    ),
                    const SizedBox(height: 28),

                    _countDropdown(
                      label: 'MS (Petrol) Nozzles',
                      value: _msNozzles,
                      maximum: 24,
                      onChanged: (value) {
                        setState(() => _msNozzles = value);
                      },
                    ),
                    const SizedBox(height: 16),

                    _countDropdown(
                      label: 'HSD (Diesel) Nozzles',
                      value: _hsdNozzles,
                      maximum: 24,
                      onChanged: (value) {
                        setState(() => _hsdNozzles = value);
                      },
                    ),
                    const SizedBox(height: 16),

                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: const Color(0xFFEAF0FF),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Column(
                        children: [
                          _summaryRow(
                            'Number of Pumps',
                            '${_numberOfPumps ?? 0}',
                          ),
                          const Divider(),
                          _summaryRow(
                            'MS (Petrol) Nozzles',
                            '${_msNozzles ?? 0}',
                          ),
                          const Divider(),
                          _summaryRow(
                            'HSD (Diesel) Nozzles',
                            '${_hsdNozzles ?? 0}',
                          ),
                          const Divider(),
                          _summaryRow(
                            'Total Nozzles',
                            '$_totalNozzles',
                            bold: true,
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 12),
                    const Text(
                      'Nozzle configuration can be updated later '
                      'if your oil company allocates additional pumps.',
                      style: TextStyle(fontSize: 12, color: Colors.blueGrey),
                    ),
                    const SizedBox(height: 28),

                    SizedBox(
                      height: 54,
                      child: ElevatedButton(
                        onPressed: _isSubmitting ? null : _registerOutlet,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF1746A2),
                          foregroundColor: Colors.white,
                        ),
                        child: _isSubmitting
                            ? const SizedBox(
                                width: 22,
                                height: 22,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: Colors.white,
                                ),
                              )
                            : const Text('REGISTER OUTLET'),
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

  Widget _summaryRow(String label, String value, {bool bold = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            fontWeight: bold ? FontWeight.bold : FontWeight.normal,
          ),
        ),
        Text(
          value,
          style: TextStyle(
            fontSize: bold ? 20 : 16,
            fontWeight: FontWeight.bold,
            color: const Color(0xFF1746A2),
          ),
        ),
      ],
    );
  }
}
