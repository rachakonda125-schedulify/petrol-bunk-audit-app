import 'package:flutter_test/flutter_test.dart';

import 'package:petrol_bunk_audit_app/domain/fuel_type.dart';
import 'package:petrol_bunk_audit_app/domain/nozzle.dart';
import 'package:petrol_bunk_audit_app/domain/nozzle_sales_calculator.dart';

void main() {
  group('Nozzle sales calculator', () {
    test('calculates gross and net sales correctly', () {
      const input = NozzleReadingInput(
        openingReading: '1000',
        closingReading: '1500',
        ordinaryTestingDispensed: '2',
        ordinaryTestingReturned: '0.5',
        densityTestingDispensed: '1',
        densityTestingReturned: '1',
        fuelPricePerLitre: '105.50',
      );

      final result = NozzleSalesCalculator.calculate(input);

      expect(result.grossMeterDifferenceLitres, 500);
      expect(result.netCustomerSalesLitres, 497);
      expect(result.salesAmountRupees, 52433.50);
    });

    test('returned testing quantities are recorded separately', () {
      const input = NozzleReadingInput(
        openingReading: '100',
        closingReading: '110',
        ordinaryTestingDispensed: '1',
        ordinaryTestingReturned: '0.5',
        densityTestingDispensed: '1',
        densityTestingReturned: '1',
        fuelPricePerLitre: '100',
      );

      final result = NozzleSalesCalculator.calculate(input);

      expect(result.netCustomerSalesLitres, 8);
      expect(result.ordinaryTestingReturnedMilliLitres, 500);
      expect(result.densityTestingReturnedMilliLitres, 1000);
    });

    test('calculates decimal readings correctly', () {
      const input = NozzleReadingInput(
        openingReading: '100.125',
        closingReading: '110.500',
        ordinaryTestingDispensed: '0.125',
        ordinaryTestingReturned: '0',
        densityTestingDispensed: '0.250',
        densityTestingReturned: '0',
        fuelPricePerLitre: '100.00',
      );

      final result = NozzleSalesCalculator.calculate(input);

      expect(result.grossMeterDifferenceLitres, 10.375);
      expect(result.netCustomerSalesLitres, 10);
      expect(result.salesAmountRupees, 1000);
    });

    test('rejects closing reading below opening reading', () {
      const input = NozzleReadingInput(
        openingReading: '200',
        closingReading: '100',
        ordinaryTestingDispensed: '0',
        ordinaryTestingReturned: '0',
        densityTestingDispensed: '0',
        densityTestingReturned: '0',
        fuelPricePerLitre: '100',
      );

      expect(
        () => NozzleSalesCalculator.calculate(input),
        throwsFormatException,
      );
    });

    test('rejects negative net sales', () {
      const input = NozzleReadingInput(
        openingReading: '100',
        closingReading: '101',
        ordinaryTestingDispensed: '2',
        ordinaryTestingReturned: '0',
        densityTestingDispensed: '0',
        densityTestingReturned: '0',
        fuelPricePerLitre: '100',
      );

      expect(
        () => NozzleSalesCalculator.calculate(input),
        throwsFormatException,
      );
    });
  });

  group('Nozzle identity', () {
    test('deactivates a nozzle without changing its identity', () {
      const nozzle = Nozzle(
        id: 'outlet-001-pump-01-nozzle-01',
        outletId: 'outlet-001',
        pumpId: 'pump-01',
        nozzleNumber: '01',
        fuelType: FuelType.ms,
      );

      final inactiveNozzle = nozzle.copyWith(isActive: false);

      expect(inactiveNozzle.id, nozzle.id);
      expect(inactiveNozzle.outletId, nozzle.outletId);
      expect(inactiveNozzle.fuelType, FuelType.ms);
      expect(inactiveNozzle.isActive, false);
      expect(nozzle.isActive, true);
    });
  });
}
