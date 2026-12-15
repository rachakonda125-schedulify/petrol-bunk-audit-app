import 'package:flutter/material.dart';

class NozzleReadingScreen extends StatefulWidget {
  const NozzleReadingScreen({super.key});

  @override
  State<NozzleReadingScreen> createState() =>
      _NozzleReadingScreenState();
}

class _NozzleReadingScreenState extends State<NozzleReadingScreen> {
  final List<Map<String, dynamic>> nozzles = List.generate(
    8,
    (index) => {
      'name': 'N-${index + 1}',
      'fuel': index < 4 ? 'MS' : 'HSD',
      'opening': TextEditingController(),
      'closing': TextEditingController(),
      'testing': TextEditingController(text: '0'),
    },
  );

  double netSales(Map<String, dynamic> nozzle) {
    final opening =
        double.tryParse(nozzle['opening'].text) ?? 0;
    final closing =
        double.tryParse(nozzle['closing'].text) ?? 0;
    final testing =
        double.tryParse(nozzle['testing'].text) ?? 0;

    return closing - opening - testing;
  }

  void addNozzle() {
    setState(() {
      nozzles.add({
        'name': 'N-${nozzles.length + 1}',
        'fuel': 'MS',
        'opening': TextEditingController(),
        'closing': TextEditingController(),
        'testing': TextEditingController(text: '0'),
      });
    });
  }

  @override
  void dispose() {
    for (final nozzle in nozzles) {
      nozzle['opening'].dispose();
      nozzle['closing'].dispose();
      nozzle['testing'].dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Nozzle Readings'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'Daily Meter Reading',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          ...nozzles.map((nozzle) {
            return Card(
              margin: const EdgeInsets.only(bottom: 14),
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment:
                          MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          nozzle['name'],
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        DropdownButton<String>(
                          value: nozzle['fuel'],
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
                            setState(() {
                              nozzle['fuel'] = value!;
                            });
                          },
                        ),
                      ],
                    ),
                    TextField(
                      controller: nozzle['opening'],
                      keyboardType:
                          const TextInputType.numberWithOptions(
                              decimal: true),
                      decoration: const InputDecoration(
                        labelText: 'Opening Meter Reading',
                      ),
                      onChanged: (_) => setState(() {}),
                    ),
                    TextField(
                      controller: nozzle['closing'],
                      keyboardType:
                          const TextInputType.numberWithOptions(
                              decimal: true),
                      decoration: const InputDecoration(
                        labelText: 'Closing Meter Reading',
                      ),
                      onChanged: (_) => setState(() {}),
                    ),
                    TextField(
                      controller: nozzle['testing'],
                      keyboardType:
                          const TextInputType.numberWithOptions(
                              decimal: true),
                      decoration: const InputDecoration(
                        labelText: 'Testing Litres',
                      ),
                      onChanged: (_) => setState(() {}),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      'Net Sales: ${netSales(nozzle).toStringAsFixed(2)} L',
                      style: const TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                        color: Colors.green,
                      ),
                    ),
                  ],
                ),
              ),
            );
          }),
          OutlinedButton.icon(
            onPressed: addNozzle,
            icon: const Icon(Icons.add),
            label: const Text('Add Nozzle'),
          ),
        ],
      ),
    );
  }
}