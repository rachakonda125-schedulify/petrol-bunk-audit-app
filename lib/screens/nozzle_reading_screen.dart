
import 'package:material_ui/material_ui.dart';

class NozzleReadingScreen extends StatefulWidget {
  final int msNozzleCount;
  final int hsdNozzleCount;

  const NozzleReadingScreen({
    super.key,
    required this.msNozzleCount,
    required this.hsdNozzleCount,
  });

  @override
  State<NozzleReadingScreen> createState() =>
      _NozzleReadingScreenState();
}

class NozzleData {
  final int id;
  final String fuel;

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
    required this.fuel,
  });

  double get openingValue => _number(opening);
  double get closingValue => _number(closing);
  double get ordinaryDispensedValue => _number(ordinaryDispensed);
  double get ordinaryReturnedValue => _number(ordinaryReturned);
  double get densityDispensedValue => _number(densityDispensed);
  double get densityReturnedValue => _number(densityReturned);
  double get priceValue => _number(price);

  double get grossSales => closingValue - openingValue;

  double get netSales =>
      grossSales -
      ordinaryDispensedValue -
      densityDispensedValue;

  double get salesAmount => netSales * priceValue;

  static double _number(TextEditingController controller) {
    return double.tryParse(controller.text.trim()) ?? 0;
  }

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
  late final List<NozzleData> _nozzles = [
    ...List.generate(
      widget.msNozzleCount,
      (index) => NozzleData(
        id: index + 1,
        fuel: 'MS',
      ),
    ),
    ...List.generate(
      widget.hsdNozzleCount,
      (index) => NozzleData(
        id: widget.msNozzleCount + index + 1,
        fuel: 'HSD',
      ),
    ),
  ];

  @override
  void dispose() {
    for (final nozzle in _nozzles) {
      nozzle.dispose();
    }
    super.dispose();
  }

  double get _totalMSLitres => _nozzles
      .where((n) => n.fuel == 'MS')
      .fold(0.0, (sum, n) => sum + n.netSales);

  double get _totalHSDLitres => _nozzles
      .where((n) => n.fuel == 'HSD')
      .fold(0.0, (sum, n) => sum + n.netSales);

  double get _totalMSAmount => _nozzles
      .where((n) => n.fuel == 'MS')
      .fold(0.0, (sum, n) => sum + n.salesAmount);

  double get _totalHSDAmount => _nozzles
      .where((n) => n.fuel == 'HSD')
      .fold(0.0, (sum, n) => sum + n.salesAmount);

  void _refresh() {
    setState(() {});
  }

  bool _validateNozzle(NozzleData nozzle) {
    if (nozzle.opening.text.trim().isEmpty ||
        nozzle.closing.text.trim().isEmpty ||
        nozzle.price.text.trim().isEmpty) {
      return false;
    }

    if (nozzle.closingValue < nozzle.openingValue ||
        nozzle.ordinaryDispensedValue < 0 ||
        nozzle.ordinaryReturnedValue < 0 ||
        nozzle.densityDispensedValue < 0 ||
        nozzle.densityReturnedValue < 0 ||
        nozzle.priceValue < 0 ||
        nozzle.netSales < 0) {
      return false;
    }

    return true;
  }

  void _saveReadings() {
    final invalid = _nozzles.where((n) => !_validateNozzle(n)).toList();

    if (invalid.isNotEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Check all readings. Closing must not be less than opening, '
            'and net sales cannot be negative.',
          ),
        ),
      );
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          'Readings calculated successfully. Permanent database saving '
          'will be connected later.',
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

  Widget _nozzleCard(NozzleData nozzle) {
    final fuelColor =
        nozzle.fuel == 'MS' ? Colors.blue : Colors.orange;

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
                Text(
                  'Nozzle ${nozzle.id}',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Spacer(),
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
              '${nozzle.grossSales.toStringAsFixed(3)} L',
            ),
            _resultRow(
              'Net Customer Sales',
              '${nozzle.netSales.toStringAsFixed(3)} L',
              bold: true,
            ),
            _resultRow(
              'Sales Amount',
              '₹${nozzle.salesAmount.toStringAsFixed(2)}',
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
        child: ListView(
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
                  Colors.blue,
                ),
                _summaryCard(
                  'Diesel (HSD)',
                  _totalHSDLitres.toStringAsFixed(3),
                  _totalHSDAmount.toStringAsFixed(2),
                  Colors.orange,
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
              'MS: ${widget.msNozzleCount}  |  '
              'HSD: ${widget.hsdNozzleCount}  |  '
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
        ),
      ),
    );
  }
}
