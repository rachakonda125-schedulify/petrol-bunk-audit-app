import 'package:material_ui/material_ui.dart';

import '../data/app_database.dart';
import '../data/database_provider.dart';
import '../data/outlet_repository.dart';
import '../domain/nozzle_sales_calculator.dart';

class NozzleReadingScreen extends StatefulWidget {
  final String? outletId;
  final int msNozzleCount;
  final int hsdNozzleCount;

  const NozzleReadingScreen({
    super.key,
    this.outletId,
    required this.msNozzleCount,
    required this.hsdNozzleCount,
  });

  @override
  State<NozzleReadingScreen> createState() =>
      _NozzleReadingScreenState();
}

class NozzleData {
  final String id;
  final String nozzleNumber;
  final String fuel;
  final int positionNumber;

  final TextEditingController opening = TextEditingController();
  final TextEditingController closing = TextEditingController();

  final TextEditingController ordinaryDispensed =
      TextEditingController(text: '0');
  final TextEditingController ordinaryReturned =
      TextEditingController(text: '0');

  final TextEditingController densityDispensed =
      TextEditingController(text: '0');
  final TextEditingController densityReturned =
      TextEditingController(text: '0');

  final TextEditingController price = TextEditingController();

  NozzleData({
    required this.id,
    required this.nozzleNumber,
    required this.fuel,
    required this.positionNumber,
  });

  double _value(TextEditingController controller) {
    final text = controller.text.trim();
    return text.isEmpty ? 0 : double.parse(text);
  }

  NozzleSalesResult get calculation {
    return NozzleSalesCalculator.calculate(
      NozzleReadingInput(
        openingReading: opening.text.trim().isEmpty
            ? '0'
            : opening.text.trim(),
        closingReading: closing.text.trim().isEmpty
            ? '0'
            : closing.text.trim(),
        ordinaryTestingDispensed: ordinaryDispensed.text.trim().isEmpty
            ? '0'
            : ordinaryDispensed.text.trim(),
        ordinaryTestingReturned: ordinaryReturned.text.trim().isEmpty
            ? '0'
            : ordinaryReturned.text.trim(),
        densityTestingDispensed: densityDispensed.text.trim().isEmpty
            ? '0'
            : densityDispensed.text.trim(),
        densityTestingReturned: densityReturned.text.trim().isEmpty
            ? '0'
            : densityReturned.text.trim(),
        fuelPricePerLitre: price.text.trim().isEmpty
            ? '0'
            : price.text.trim(),
      ),
    );
  }

  double get grossSales => calculation.grossMeterDifferenceLitres;
  double get netSales => calculation.netCustomerSalesLitres;
  double get salesAmount => calculation.salesAmountRupees;

  void dispose() {
    opening.dispose();
    closing.dispose();
    ordinaryDispensed.dispose();
    ordinaryReturned.dispose();
    densityDispensed.dispose();
    densityReturned.dispose();
    price.dispose();
  }
}

class _NozzleReadingScreenState extends State<NozzleReadingScreen> {
  late final Future<List<Nozzle>> _nozzlesFuture;

  final List<NozzleData> _nozzles = [];
  bool _initialized = false;

  @override
  void initState() {
    super.initState();

    _nozzlesFuture = _loadConfiguredNozzles();
  }

  Future<List<Nozzle>> _loadConfiguredNozzles() async {
    if (widget.outletId == null || widget.outletId!.isEmpty) {
      throw StateError('Outlet ID is missing.');
    }

    final repository = OutletRepository(appDatabase);

    return repository.getActiveNozzlesForOutlet(widget.outletId!);
  }

  void _initializeNozzleData(List<Nozzle> configuredNozzles) {
    if (_initialized) return;

    for (final nozzle in configuredNozzles) {
      _nozzles.add(
        NozzleData(
          id: nozzle.id,
          nozzleNumber: nozzle.nozzleNumber,
          fuel: nozzle.fuelType,
          positionNumber: nozzle.positionNumber,
        ),
      );
    }

    _initialized = true;
  }

  @override
  void dispose() {
    for (final nozzle in _nozzles) {
      nozzle.dispose();
    }
    super.dispose();
  }

  double get _totalMSLitres => _nozzles
      .where((n) => n.fuel == 'MS')
      .fold(0.0, (sum, n) => sum + _safeSales(n, true));

  double get _totalHSDLitres => _nozzles
      .where((n) => n.fuel == 'HSD')
      .fold(0.0, (sum, n) => sum + _safeSales(n, true));

  double get _totalMSAmount => _nozzles
      .where((n) => n.fuel == 'MS')
      .fold(0.0, (sum, n) => sum + _safeSales(n, false));

  double get _totalHSDAmount => _nozzles
      .where((n) => n.fuel == 'HSD')
      .fold(0.0, (sum, n) => sum + _safeSales(n, false));

  double _safeSales(NozzleData nozzle, bool litres) {
    try {
      return litres ? nozzle.netSales : nozzle.salesAmount;
    } on FormatException {
      return 0;
    }
  }

  void _refresh() {
    setState(() {});
  }

  bool _validateNozzle(NozzleData nozzle) {
    if (nozzle.opening.text.trim().isEmpty ||
        nozzle.closing.text.trim().isEmpty ||
        nozzle.price.text.trim().isEmpty) {
      return false;
    }

    try {
      final result = nozzle.calculation;

      if (nozzle._value(nozzle.opening) < 0 ||
          nozzle._value(nozzle.closing) < 0 ||
          nozzle._value(nozzle.price) <= 0) {
        return false;
      }

      if (result.grossMeterDifferenceLitres < 0) {
        return false;
      }

      return true;
    } on FormatException {
      return false;
    }
  }

  void _saveReadings() {
    final invalid = _nozzles.where((n) => !_validateNozzle(n)).toList();

    if (_nozzles.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('No active configured nozzles found.'),
        ),
      );
      return;
    }

    if (invalid.isNotEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Please check the readings, testing quantities and fuel price.',
          ),
        ),
      );
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          'Calculations completed. Database saving will be connected next.',
        ),
      ),
    );
  }

  Widget _numberField(
    String label,
    TextEditingController controller, {
    bool required = false,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextFormField(
        controller: controller,
        keyboardType: const TextInputType.numberWithOptions(
          decimal: true,
        ),
        onChanged: (_) => _refresh(),
        decoration: InputDecoration(
          labelText: required ? '$label *' : label,
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 12,
            vertical: 14,
          ),
        ),
      ),
    );
  }

  Widget _summaryCard(
    String title,
    String litres,
    String amount,
    Color color,
  ) {
    return Expanded(
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  color: color,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
              const SizedBox(height: 10),
              Text('Sales: $litres L'),
              const SizedBox(height: 5),
              Text(
                'Amount: ₹$amount',
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _resultRow(
    String label,
    String value, {
    bool bold = false,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        children: [
          Expanded(child: Text(label)),
          Text(
            value,
            style: TextStyle(
              fontWeight: bold ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }

  Color _fuelColor(String fuel) {
    final normalizedFuel = fuel.trim().toUpperCase();

    if (normalizedFuel == 'MS') {
      return Colors.green;
    }

    if (normalizedFuel == 'HSD') {
      return Colors.blue;
    }

    if (normalizedFuel == 'PP' || normalizedFuel == 'POWER PETROL') {
      return Colors.orange;
    }

    return Colors.blueGrey;
  }

  Widget _nozzleCard(NozzleData nozzle) {
    final fuelColor = _fuelColor(nozzle.fuel);

    double gross = 0;
    double net = 0;
    double amount = 0;

    try {
      gross = nozzle.grossSales;
      net = nozzle.netSales;
      amount = nozzle.salesAmount;
    } on FormatException {
      // Invalid partial input is corrected by the user.
    }

    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    'Nozzle ${nozzle.nozzleNumber}',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: fuelColor.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    nozzle.fuel,
                    style: TextStyle(
                      color: fuelColor,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            Text(
              'Position ${nozzle.positionNumber}',
              style: const TextStyle(color: Colors.blueGrey),
            ),
            const Divider(height: 25),
            const Text(
              'Meter Readings',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            _numberField(
              'Closing Meter Reading',
              nozzle.closing,
              required: true,
            ),
            _numberField(
              'Opening Meter Reading',
              nozzle.opening,
              required: true,
            ),
            const Divider(height: 25),
            const Text(
              'Testing Details (Litres)',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            _numberField(
              'Ordinary Testing Dispensed (L)',
              nozzle.ordinaryDispensed,
            ),
            _numberField(
              'Ordinary Testing Returned (L)',
              nozzle.ordinaryReturned,
            ),
            _numberField(
              'Density Test Dispensed (L)',
              nozzle.densityDispensed,
            ),
            _numberField(
              'Density Test Returned (L)',
              nozzle.densityReturned,
            ),
            const Divider(height: 25),
            _numberField(
              'Fuel Price per Litre (₹)',
              nozzle.price,
              required: true,
            ),
            const Divider(height: 25),
            const Text(
              'Sales Calculation',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            _resultRow(
              'Gross Meter Difference',
              '${gross.toStringAsFixed(3)} L',
            ),
            _resultRow(
              'Net Customer Sales',
              '${net.toStringAsFixed(3)} L',
              bold: true,
            ),
            _resultRow(
              'Sales Amount',
              '₹${amount.toStringAsFixed(2)}',
              bold: true,
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FB),
      appBar: AppBar(
        title: const Text('Nozzle Readings'),
        backgroundColor: const Color(0xFF1746A2),
        foregroundColor: Colors.white,
      ),
      body: SafeArea(
        child: FutureBuilder<List<Nozzle>>(
          future: _nozzlesFuture,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(
                child: CircularProgressIndicator(),
              );
            }

            if (snapshot.hasError) {
              return Center(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Text(
                    'Could not load configured nozzles:\n${snapshot.error}',
                    textAlign: TextAlign.center,
                  ),
                ),
              );
            }

            final configuredNozzles = snapshot.data ?? [];
            _initializeNozzleData(configuredNozzles);

            if (_nozzles.isEmpty) {
              return const Center(
                child: Text(
                  'No active nozzles are configured for this outlet.',
                ),
              );
            }

            return ListView(
              padding: const EdgeInsets.all(16),
              children: [
                const Text(
                  'Daily Fuel Sales Summary',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    _summaryCard(
                      'Petrol (MS)',
                      _totalMSLitres.toStringAsFixed(3),
                      _totalMSAmount.toStringAsFixed(2),
                      Colors.green,
                    ),
                    _summaryCard(
                      'Diesel (HSD)',
                      _totalHSDLitres.toStringAsFixed(3),
                      _totalHSDAmount.toStringAsFixed(2),
                      Colors.blue,
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                const Text(
                  'Configured Nozzles',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'MS: ${_nozzles.where((n) => n.fuel == 'MS').length}  |  '
                  'HSD: ${_nozzles.where((n) => n.fuel == 'HSD').length}  |  '
                  'Total: ${_nozzles.length}',
                ),
                const SizedBox(height: 12),
                ..._nozzles.map(_nozzleCard),
                SizedBox(
                  height: 52,
                  child: ElevatedButton(
                    onPressed: _saveReadings,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF1746A2),
                      foregroundColor: Colors.white,
                    ),
                    child: const Text(
                      'CALCULATE & SAVE READINGS',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
                const SizedBox(height: 25),
              ],
            );
          },
        ),
      ),
    );
  }
}
