import 'package:material_ui/material_ui.dart';

class NozzleReadingScreen extends StatefulWidget {
  const NozzleReadingScreen({super.key});

  @override
  State<NozzleReadingScreen> createState() =>
      _NozzleReadingScreenState();
}

class NozzleData {
  NozzleData({
    required this.id,
    required this.fuel,
  });

  final int id;
  String fuel;

  final opening = TextEditingController();
  final closing = TextEditingController();
  final testing = TextEditingController(text: '0');
  final price = TextEditingController();

  double number(TextEditingController controller) {
    return double.tryParse(controller.text.trim()) ?? 0;
  }

  // Both density values automatically follow ordinary testing.
  double get densityDispensed => number(testing);
  double get densityReturned => number(testing);

  double get gross => number(closing) - number(opening);

  // Testing fuel is returned to the same underground tank.
  double get netSales => gross;

  double get salesValue => netSales * number(price);

  bool get valid {
    return number(opening) >= 0 &&
        number(closing) >= number(opening) &&
        number(testing) >= 0 &&
        number(price) >= 0 &&
        netSales >= 0;
  }

  void dispose() {
    opening.dispose();
    closing.dispose();
    testing.dispose();
    price.dispose();
  }
}

class _NozzleReadingScreenState
    extends State<NozzleReadingScreen> {
  final List<NozzleData> nozzles = List.generate(
    8,
    (index) => NozzleData(
      id: index + 1,
      fuel: index < 4 ? 'MS' : 'HSD',
    ),
  );

  static const Color darkGreen = Color(0xFF145A32);
  static const Color lightGreen = Color(0xFFE8F5E9);

  void addNozzle() {
    setState(() {
      nozzles.add(
        NozzleData(
          id: nozzles.length + 1,
          fuel: 'MS',
        ),
      );
    });
  }

  @override
  void dispose() {
    for (final nozzle in nozzles) {
      nozzle.dispose();
    }
    super.dispose();
  }

  Widget numberField(
    String label,
    TextEditingController controller,
    VoidCallback onChanged,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextField(
        controller: controller,
        keyboardType: const TextInputType.numberWithOptions(
          decimal: true,
        ),
        onChanged: (_) => onChanged(),
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 12,
            vertical: 14,
          ),
        ),
      ),
    );
  }

  Widget automaticField(String label, double value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextField(
        readOnly: true,
        controller: TextEditingController(
          text: value.toStringAsFixed(3),
        ),
        decoration: InputDecoration(
          labelText: label,
          suffixText: 'L',
          border: const OutlineInputBorder(),
          filled: true,
          fillColor: Colors.grey.shade100,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 12,
            vertical: 14,
          ),
        ),
      ),
    );
  }

  Widget nozzleCard(NozzleData nozzle) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: StatefulBuilder(
          builder: (context, refreshCard) {
            void refresh() {
              setState(() {});
              refreshCard(() {});
            }

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      'Nozzle N-${nozzle.id}',
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const Spacer(),
                    DropdownButton<String>(
                      value: nozzle.fuel,
                      items: const [
                        DropdownMenuItem(
                          value: 'MS',
                          child: Text('Petrol (MS)'),
                        ),
                        DropdownMenuItem(
                          value: 'HSD',
                          child: Text('Diesel (HSD)'),
                        ),
                      ],
                      onChanged: (value) {
                        if (value != null) {
                          setState(() {
                            nozzle.fuel = value;
                          });
                        }
                      },
                    ),
                  ],
                ),

                const Divider(height: 24),

                numberField(
                  'Opening Meter Reading (L)',
                  nozzle.opening,
                  refresh,
                ),

                numberField(
                  'Closing Meter Reading (L)',
                  nozzle.closing,
                  refresh,
                ),

                numberField(
                  'Ordinary Testing Litres',
                  nozzle.testing,
                  refresh,
                ),

                const Text(
                  'Density / One-Litre Measure Test',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: darkGreen,
                  ),
                ),

                const SizedBox(height: 12),

                automaticField(
                  'Density Test Litres Dispensed (Auto)',
                  nozzle.densityDispensed,
                ),

                automaticField(
                  'Density Test Litres Returned (Auto)',
                  nozzle.densityReturned,
                ),

                numberField(
                  'Fuel Price per Litre (₹)',
                  nozzle.price,
                  refresh,
                ),

                const Divider(height: 24),

                if (!nozzle.valid)
                  const Padding(
                    padding: EdgeInsets.only(bottom: 12),
                    child: Text(
                      'Please check your readings and test quantities.',
                      style: TextStyle(
                        color: Colors.red,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: lightGreen,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Gross Meter Difference: '
                        '${nozzle.gross.toStringAsFixed(3)} L',
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Net Sales: '
                        '${nozzle.valid ? nozzle.netSales.toStringAsFixed(3) : 'Invalid'} L',
                        style: const TextStyle(
                          color: darkGreen,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Sales Value: ₹'
                        '${nozzle.valid ? nozzle.salesValue.toStringAsFixed(2) : 'Invalid'}',
                        style: const TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Nozzle Readings'),
        backgroundColor: darkGreen,
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'Daily Meter Reading Entry',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            'Total Nozzles: ${nozzles.length}',
            style: const TextStyle(color: Colors.grey),
          ),
          const SizedBox(height: 16),

          ...nozzles.map(nozzleCard),

          OutlinedButton.icon(
            onPressed: addNozzle,
            icon: const Icon(Icons.add),
            label: const Text('Add Nozzle'),
            style: OutlinedButton.styleFrom(
              foregroundColor: darkGreen,
              padding: const EdgeInsets.all(16),
            ),
          ),
        ],
      ),
    );
  }
}