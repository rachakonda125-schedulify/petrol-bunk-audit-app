/// Calculates dip stock using the outlet's manually entered calibration chart.
///
/// All volume values are milli-litres and [dipTenthsMillimetre] stores the
/// measurement in tenths of a millimetre. The fractional digit is multiplied
/// directly by the supplied per-1-mm value, as specified by the business rule.
class TankDipCalculator {
  const TankDipCalculator._();

  static TankDipCalculation calculate({
    required int dipTenthsMillimetre,
    required Map<int, int> calibrationValuesMilliLitres,
    required int perMillimetreMilliLitres,
    required int tankCapacityMilliLitres,
  }) {
    if (dipTenthsMillimetre < 0) {
      throw const FormatException('Dip measurement cannot be negative.');
    }
    if (tankCapacityMilliLitres <= 0) {
      throw const FormatException('Tank capacity must be greater than zero.');
    }
    if (perMillimetreMilliLitres < 0) {
      throw const FormatException(
        'Per-1-mm calibration value cannot be negative.',
      );
    }

    final wholeMillimetre = dipTenthsMillimetre ~/ 10;
    final decimalDigit = dipTenthsMillimetre % 10;
    final chartValue = calibrationValuesMilliLitres[wholeMillimetre];
    if (chartValue == null) {
      throw FormatException(
        'Calibration value is missing at $wholeMillimetre mm.',
      );
    }
    if (chartValue < 0) {
      throw const FormatException(
        'Calibration chart values cannot be negative.',
      );
    }

    final adjustment =
        BigInt.from(decimalDigit) * BigInt.from(perMillimetreMilliLitres);
    final calculated = BigInt.from(chartValue) + adjustment;
    if (calculated > BigInt.from(tankCapacityMilliLitres)) {
      throw const FormatException(
        'Calculated dip stock exceeds the tank capacity.',
      );
    }

    return TankDipCalculation(
      wholeMillimetre: wholeMillimetre,
      decimalDigit: decimalDigit,
      chartValueMilliLitres: chartValue,
      decimalAdjustmentMilliLitres: adjustment.toInt(),
      calculatedMilliLitres: calculated.toInt(),
    );
  }
}

class TankDipCalculation {
  const TankDipCalculation({
    required this.wholeMillimetre,
    required this.decimalDigit,
    required this.chartValueMilliLitres,
    required this.decimalAdjustmentMilliLitres,
    required this.calculatedMilliLitres,
  });

  final int wholeMillimetre;
  final int decimalDigit;
  final int chartValueMilliLitres;
  final int decimalAdjustmentMilliLitres;
  final int calculatedMilliLitres;
}
