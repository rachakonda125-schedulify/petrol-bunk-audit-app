import 'package:flutter_test/flutter_test.dart';
import 'package:petrol_bunk_audit_app/domain/tank_dip_calculator.dart';

void main() {
  group('Tank dip calculator', () {
    test('matches the approved 105.6 mm addition example exactly', () {
      final result = TankDipCalculator.calculate(
        dipTenthsMillimetre: 1056,
        calibrationValuesMilliLitres: {105: 5627101},
        perMillimetreMilliLitres: 6729,
        tankCapacityMilliLitres: 6000000,
      );

      expect(result.wholeMillimetre, 105);
      expect(result.decimalDigit, 6);
      expect(result.chartValueMilliLitres, 5627101);
      expect(result.decimalAdjustmentMilliLitres, 40374);
      expect(result.calculatedMilliLitres, 5667475);
    });

    test('uses the whole-mm chart value when the decimal digit is zero', () {
      final result = TankDipCalculator.calculate(
        dipTenthsMillimetre: 1050,
        calibrationValuesMilliLitres: {105: 5627101},
        perMillimetreMilliLitres: 6729,
        tankCapacityMilliLitres: 6000000,
      );

      expect(result.decimalDigit, 0);
      expect(result.decimalAdjustmentMilliLitres, 0);
      expect(result.calculatedMilliLitres, 5627101);
    });

    test('multiplies the per-mm value by the decimal digit nine', () {
      final result = TankDipCalculator.calculate(
        dipTenthsMillimetre: 1059,
        calibrationValuesMilliLitres: {105: 5627101},
        perMillimetreMilliLitres: 6729,
        tankCapacityMilliLitres: 6000000,
      );

      expect(result.decimalDigit, 9);
      expect(result.decimalAdjustmentMilliLitres, 60561);
      expect(result.calculatedMilliLitres, 5687662);
    });

    test('requires the exact whole-mm calibration point', () {
      expect(
        () => TankDipCalculator.calculate(
          dipTenthsMillimetre: 1056,
          calibrationValuesMilliLitres: {104: 5500000, 106: 5700000},
          perMillimetreMilliLitres: 6729,
          tankCapacityMilliLitres: 6000000,
        ),
        throwsFormatException,
      );
    });

    test('rejects a negative dip measurement', () {
      expect(
        () => TankDipCalculator.calculate(
          dipTenthsMillimetre: -1,
          calibrationValuesMilliLitres: {0: 1000},
          perMillimetreMilliLitres: 100,
          tankCapacityMilliLitres: 10000,
        ),
        throwsFormatException,
      );
    });

    test('rejects a negative chart value or per-mm value', () {
      expect(
        () => TankDipCalculator.calculate(
          dipTenthsMillimetre: 100,
          calibrationValuesMilliLitres: {10: -1},
          perMillimetreMilliLitres: 1,
          tankCapacityMilliLitres: 10000,
        ),
        throwsFormatException,
      );
      expect(
        () => TankDipCalculator.calculate(
          dipTenthsMillimetre: 100,
          calibrationValuesMilliLitres: {10: 1000},
          perMillimetreMilliLitres: -1,
          tankCapacityMilliLitres: 10000,
        ),
        throwsFormatException,
      );
    });

    test('accepts a result exactly at tank capacity', () {
      final result = TankDipCalculator.calculate(
        dipTenthsMillimetre: 1056,
        calibrationValuesMilliLitres: {105: 5627101},
        perMillimetreMilliLitres: 6729,
        tankCapacityMilliLitres: 5667475,
      );

      expect(result.calculatedMilliLitres, 5667475);
    });

    test('rejects a result above tank capacity', () {
      expect(
        () => TankDipCalculator.calculate(
          dipTenthsMillimetre: 1056,
          calibrationValuesMilliLitres: {105: 5627101},
          perMillimetreMilliLitres: 6729,
          tankCapacityMilliLitres: 5667474,
        ),
        throwsFormatException,
      );
    });

    test('rejects a non-positive tank capacity', () {
      expect(
        () => TankDipCalculator.calculate(
          dipTenthsMillimetre: 0,
          calibrationValuesMilliLitres: {0: 0},
          perMillimetreMilliLitres: 0,
          tankCapacityMilliLitres: 0,
        ),
        throwsFormatException,
      );
    });
  });
}
