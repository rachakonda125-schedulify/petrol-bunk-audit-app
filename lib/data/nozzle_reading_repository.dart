import 'package:drift/drift.dart';

import '../domain/app_role.dart';
import 'authentication_repository.dart';
import 'app_database.dart';
import 'repository_authorization.dart';
import 'shift_repository.dart';

class NozzleReadingRepository {
  final AppDatabase database;
  final AuthenticationRepository? authentication;

  NozzleReadingRepository(this.database, {this.authentication});

  Future<int?> getLastClosingReading(String nozzleId) async {
    final reading =
        await (database.select(database.nozzleReadings)
              ..where((r) => r.nozzleId.equals(nozzleId))
              ..orderBy([(r) => OrderingTerm.desc(r.recordedAt)])
              ..limit(1))
            .getSingleOrNull();

    return reading?.closingMilliLitres;
  }

  Future<NozzleReading?> getReadingForShiftAndNozzle({
    required String shiftId,
    required String nozzleId,
  }) {
    return (database.select(database.nozzleReadings)..where(
          (r) => r.shiftId.equals(shiftId) & r.nozzleId.equals(nozzleId),
        ))
        .getSingleOrNull();
  }

  @Deprecated('Use saveProductAwareNozzleReading; legacy calls are blocked.')
  Future<void> saveNozzleReading({
    required String id,
    required String shiftId,
    required String nozzleId,
    required int openingMilliLitres,
    required int closingMilliLitres,
    required int ordinaryTestingDispensedMilliLitres,
    required int ordinaryTestingReturnedMilliLitres,
    required int densityTestingDispensedMilliLitres,
    required int densityTestingReturnedMilliLitres,
    required int fuelPricePaisePerLitre,
  }) async {
    throw StateError(
      'Legacy sales submission is disabled. Use the authenticated product-aware operation.',
    );
  }

  Future<void> saveProductAwareNozzleReading({
    required AuthenticatedSession? actor,
    required String id,
    required String shiftId,
    required String nozzleId,
    required int openingMilliLitres,
    required int closingMilliLitres,
    required int ordinaryTestingDispensedMilliLitres,
    required int ordinaryTestingReturnedMilliLitres,
    required int densityTestingDispensedMilliLitres,
    required int densityTestingReturnedMilliLitres,
    DateTime? recordedAt,
  }) async {
    final auth = authentication;
    if (auth == null) {
      throw StateError('Authenticated sales recording is not configured.');
    }
    await requireActorPermission(
      auth,
      actor,
      AppPermission.recordNozzleReadings,
    );
    final operator = actor!;
    _validateReading(
      openingMilliLitres,
      closingMilliLitres,
      ordinaryTestingDispensedMilliLitres,
      ordinaryTestingReturnedMilliLitres,
      densityTestingDispensedMilliLitres,
      densityTestingReturnedMilliLitres,
    );
    final at = recordedAt ?? DateTime.now();

    await database.transaction(() async {
      await verifyActorInTransaction(database, operator, {
        AppRole.pumpOperator,
        AppRole.accountant,
      });
      final shift = await (database.select(
        database.shifts,
      )..where((s) => s.id.equals(shiftId))).getSingleOrNull();
      if (shift == null ||
          shift.status != ShiftRepository.openStatus ||
          shift.endedAt != null ||
          shift.outletId != operator.outletId) {
        throw StateError('Select an active open shift for this outlet.');
      }
      if (operator.role == AppRole.pumpOperator) {
        final assignedByAccount = shift.operatorAccountId == operator.accountId;
        final assignedByEmployee =
            await (database.select(database.shiftEmployees).join([
                  innerJoin(
                    database.employees,
                    database.employees.id.equalsExp(
                      database.shiftEmployees.employeeId,
                    ),
                  ),
                ])..where(
                  database.shiftEmployees.shiftId.equals(shiftId) &
                      database.employees.accountId.equals(operator.accountId),
                ))
                .get();
        if (!assignedByAccount && assignedByEmployee.isEmpty) {
          throw StateError('Select an active open shift for this outlet.');
        }
      }
      final nozzle =
          await (database.select(database.nozzles)..where(
                (n) =>
                    n.id.equals(nozzleId) &
                    n.outletId.equals(shift.outletId) &
                    n.isActive.equals(true) &
                    n.isVerified.equals(true),
              ))
              .getSingleOrNull();
      if (nozzle == null) throw StateError('Nozzle is inactive or unverified.');
      if (nozzle.physicallyVerifiedFuelType != null &&
          nozzle.physicallyVerifiedFuelType != nozzle.fuelType) {
        throw StateError(
          'Verified physical fuel category does not match the nozzle.',
        );
      }
      final productId = nozzle.productId;
      if (productId == null) {
        throw StateError('No product is assigned to this nozzle.');
      }
      final product =
          await (database.select(database.products)..where(
                (p) =>
                    p.id.equals(productId) &
                    p.fuelCategory.equals(nozzle.fuelType),
              ))
              .getSingleOrNull();
      if (product == null) {
        throw StateError('Nozzle product does not match its fuel category.');
      }
      final assignment =
          await (database.select(database.shiftNozzleAssignments)..where(
                (a) => a.shiftId.equals(shiftId) & a.nozzleId.equals(nozzleId),
              ))
              .getSingleOrNull();
      if (assignment == null) {
        throw StateError('This nozzle is not assigned to the selected shift.');
      }
      final duplicate =
          await (database.select(database.nozzleReadings)..where(
                (r) => r.shiftId.equals(shiftId) & r.nozzleId.equals(nozzleId),
              ))
              .getSingleOrNull();
      if (duplicate != null) {
        throw StateError(
          'A reading is already saved for this nozzle and shift.',
        );
      }
      final previousClosing = await getLastClosingReading(nozzleId);
      if (previousClosing != null && openingMilliLitres != previousClosing) {
        throw StateError(
          'Opening reading must match the previous closing reading '
          '(${previousClosing / 1000} L).',
        );
      }
      final price =
          await (database.select(database.productPrices)
                ..where(
                  (p) =>
                      p.outletId.equals(shift.outletId) &
                      p.productId.equals(product.id) &
                      p.effectiveAt.isSmallerOrEqualValue(at),
                )
                ..orderBy([
                  (p) => OrderingTerm.desc(p.effectiveAt),
                  (p) => OrderingTerm.desc(p.id),
                ])
                ..limit(1))
              .getSingleOrNull();
      if (price == null) {
        throw StateError('No product price is effective for this sale time.');
      }
      final gross = closingMilliLitres - openingMilliLitres;
      final net =
          gross -
          ordinaryTestingDispensedMilliLitres -
          densityTestingDispensedMilliLitres;
      if (net < 0) {
        throw StateError(
          'Testing dispensed cannot exceed the gross meter difference.',
        );
      }
      final amount =
          (BigInt.from(net) * BigInt.from(price.pricePaisePerLitre) +
              BigInt.from(500)) ~/
          BigInt.from(1000);
      await database
          .into(database.nozzleReadings)
          .insert(
            NozzleReadingsCompanion.insert(
              id: id,
              outletId: shift.outletId,
              nozzleId: nozzleId,
              shiftId: Value(shiftId),
              productId: Value(product.id),
              recordedByAccountId: Value(operator.accountId),
              responsibleEmployeeId: Value(assignment.employeeId),
              openingMilliLitres: openingMilliLitres,
              closingMilliLitres: closingMilliLitres,
              ordinaryTestingDispensedMilliLitres:
                  ordinaryTestingDispensedMilliLitres,
              ordinaryTestingReturnedMilliLitres:
                  ordinaryTestingReturnedMilliLitres,
              densityTestingDispensedMilliLitres:
                  densityTestingDispensedMilliLitres,
              densityTestingReturnedMilliLitres:
                  densityTestingReturnedMilliLitres,
              fuelPricePaisePerLitre: price.pricePaisePerLitre,
              netSalesMilliLitres: net,
              salesAmountPaise: amount.toInt(),
              recordedAt: at,
            ),
          );
    });
  }

  void _validateReading(
    int opening,
    int closing,
    int ordinaryDispensed,
    int ordinaryReturned,
    int densityDispensed,
    int densityReturned,
  ) {
    if (opening < 0 || closing < opening) {
      throw ArgumentError('Check the opening and closing meter readings.');
    }
    if ([
      ordinaryDispensed,
      ordinaryReturned,
      densityDispensed,
      densityReturned,
    ].any((value) => value < 0)) {
      throw ArgumentError('Testing quantities cannot be negative.');
    }
    if (ordinaryReturned > ordinaryDispensed ||
        densityReturned > densityDispensed) {
      throw ArgumentError('Testing returned cannot exceed testing dispensed.');
    }
  }
}
