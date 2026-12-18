class NozzleReadingInput {
  final String openingReading;
  final String closingReading;
  final String ordinaryTestingDispensed;
  final String ordinaryTestingReturned;
  final String densityTestingDispensed;
  final String densityTestingReturned;
  final String fuelPricePerLitre;

  const NozzleReadingInput({
    required this.openingReading,
    required this.closingReading,
    required this.ordinaryTestingDispensed,
    required this.ordinaryTestingReturned,
    required this.densityTestingDispensed,
    required this.densityTestingReturned,
    required this.fuelPricePerLitre,
  });
}

class NozzleSalesResult {
  final int grossMeterDifferenceMilliLitres;
  final int netCustomerSalesMilliLitres;
  final int ordinaryTestingDispensedMilliLitres;
  final int ordinaryTestingReturnedMilliLitres;
  final int densityTestingDispensedMilliLitres;
  final int densityTestingReturnedMilliLitres;
  final int fuelPricePaisePerLitre;
  final int salesAmountPaise;

  const NozzleSalesResult({
    required this.grossMeterDifferenceMilliLitres,
    required this.netCustomerSalesMilliLitres,
    required this.ordinaryTestingDispensedMilliLitres,
    required this.ordinaryTestingReturnedMilliLitres,
    required this.densityTestingDispensedMilliLitres,
    required this.densityTestingReturnedMilliLitres,
    required this.fuelPricePaisePerLitre,
    required this.salesAmountPaise,
  });

  double get grossMeterDifferenceLitres =>
      grossMeterDifferenceMilliLitres / 1000;

  double get netCustomerSalesLitres => netCustomerSalesMilliLitres / 1000;

  double get salesAmountRupees => salesAmountPaise / 100;
}

class NozzleSalesCalculator {
  static NozzleSalesResult calculate(NozzleReadingInput input) {
    final opening = _parseThousandths(input.openingReading, 'Opening reading');
    final closing = _parseThousandths(input.closingReading, 'Closing reading');

    final ordinaryDispensed = _parseThousandths(
      input.ordinaryTestingDispensed,
      'Ordinary testing dispensed',
    );

    final ordinaryReturned = _parseThousandths(
      input.ordinaryTestingReturned,
      'Ordinary testing returned',
    );

    final densityDispensed = _parseThousandths(
      input.densityTestingDispensed,
      'Density testing dispensed',
    );

    final densityReturned = _parseThousandths(
      input.densityTestingReturned,
      'Density testing returned',
    );

    final pricePaise = _parsePricePaise(input.fuelPricePerLitre);

    if (closing < opening) {
      throw const FormatException(
        'Closing reading cannot be less than opening reading.',
      );
    }

    final grossDifference = closing - opening;

    final netSales = grossDifference - ordinaryDispensed - densityDispensed;

    if (netSales < 0) {
      throw const FormatException(
        'Testing quantities cannot exceed the gross meter difference.',
      );
    }

    final amount =
        (BigInt.from(netSales) * BigInt.from(pricePaise) + BigInt.from(500)) ~/
        BigInt.from(1000);

    return NozzleSalesResult(
      grossMeterDifferenceMilliLitres: grossDifference,
      netCustomerSalesMilliLitres: netSales,
      ordinaryTestingDispensedMilliLitres: ordinaryDispensed,
      ordinaryTestingReturnedMilliLitres: ordinaryReturned,
      densityTestingDispensedMilliLitres: densityDispensed,
      densityTestingReturnedMilliLitres: densityReturned,
      fuelPricePaisePerLitre: pricePaise,
      salesAmountPaise: amount.toInt(),
    );
  }

  static int _parseThousandths(String value, String fieldName) {
    final text = value.trim();

    if (!RegExp(r'^\d+(\.\d{1,3})?$').hasMatch(text)) {
      throw FormatException('$fieldName must have up to 3 decimal places.');
    }

    final parts = text.split('.');
    final whole = BigInt.parse(parts[0]);
    final fraction = parts.length == 1 ? '000' : parts[1].padRight(3, '0');

    return (whole * BigInt.from(1000) + BigInt.parse(fraction)).toInt();
  }

  static int _parsePricePaise(String value) {
    final text = value.trim();

    if (!RegExp(r'^\d+(\.\d{1,2})?$').hasMatch(text)) {
      throw const FormatException(
        'Fuel price must have up to 2 decimal places.',
      );
    }

    final parts = text.split('.');
    final rupees = BigInt.parse(parts[0]);
    final paise = parts.length == 1 ? '00' : parts[1].padRight(2, '0');

    return (rupees * BigInt.from(100) + BigInt.parse(paise)).toInt();
  }
}
