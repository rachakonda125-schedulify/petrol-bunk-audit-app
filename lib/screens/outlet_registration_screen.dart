
import 'package:material_ui/material_ui.dart';
import 'owner_dashboard_screen.dart';

class OutletRegistrationScreen extends StatefulWidget {
  final String ownerName;
  final String mobileNumber;
  final String email;

  const OutletRegistrationScreen({
    super.key,
    required this.ownerName,
    required this.mobileNumber,
    required this.email,
  });

  @override
  State<OutletRegistrationScreen> createState() =>
      _OutletRegistrationScreenState();
}

class _OutletRegistrationScreenState
    extends State<OutletRegistrationScreen> {
  final _formKey = GlobalKey<FormState>();

  final _outletNameController = TextEditingController();
  final _dealerCodeController = TextEditingController();
  final _addressController = TextEditingController();
  final _cityController = TextEditingController();
  final _pinCodeController = TextEditingController();

  String? _oilCompany;
  String? _state;
  String? _nozzles;

  final List<String> _states = [
    'Andhra Pradesh',
    'Telangana',
    'Tamil Nadu',
    'Karnataka',
    'Kerala',
    'Other',
  ];

  @override
  void dispose() {
    _outletNameController.dispose();
    _dealerCodeController.dispose();
    _addressController.dispose();
    _cityController.dispose();
    _pinCodeController.dispose();
    super.dispose();
  }

  // Register outlet and navigate to Owner Dashboard.
  void _registerOutlet() {
    if (!_formKey.currentState!.validate()) return;

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => OwnerDashboardScreen(
          ownerName: widget.ownerName,
          outletName: _outletNameController.text.trim(),
        ),
      ),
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
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                      ),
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
                        setState(() {
                          _oilCompany = value;
                        });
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
                        setState(() {
                          _state = value;
                        });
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
                    const SizedBox(height: 8),

                    DropdownButtonFormField<String>(
                      initialValue: _nozzles,
                      decoration: const InputDecoration(
                        labelText: 'Total Nozzles',
                        border: OutlineInputBorder(),
                      ),
                      items: [
                        '2',
                        '4',
                        '6',
                        '8',
                        '10',
                        '12',
                        'Other',
                      ].map(
                        (number) => DropdownMenuItem<String>(
                          value: number,
                          child: Text(number),
                        ),
                      ).toList(),
                      onChanged: (value) {
                        setState(() {
                          _nozzles = value;
                        });
                      },
                      validator: (value) =>
                          value == null ? 'Select total nozzles' : null,
                    ),

                    const SizedBox(height: 28),

                    SizedBox(
                      height: 54,
                      child: ElevatedButton(
                        onPressed: _registerOutlet,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF1746A2),
                          foregroundColor: Colors.white,
                        ),
                        child: const Text('REGISTER OUTLET'),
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
