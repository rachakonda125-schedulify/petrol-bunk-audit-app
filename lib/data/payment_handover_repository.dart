import 'package:drift/drift.dart';

import '../domain/app_role.dart';
import 'app_database.dart';
import 'authentication_repository.dart';
import 'repository_authorization.dart';
class PaymentHandoverRepository {
  PaymentHandoverRepository(
    this.database,
    this.authentication, {
    DateTime Function()? clock,
    String Function()? createId,
  }) : _clock = clock ?? DateTime.now,
       _createId = createId ?? _defaultId;

  final AppDatabase database;
  final AuthenticationRepository authentication;
  final DateTime Function() _clock;
  final String Function() _createId;

  Future<PaymentHandover> recordHandover({
    required AuthenticatedSession? actor,
    required String id,
    required String shiftId,
    required int cashCollectedPaise,
    required int upiPaise,
    required int cardPaise,
    required int otherNonCashPaise,
    required int actualCashHandedOverPaise,
    String? responsibleEmployeeId,
    String? explanation,
  }) async {
    await requireActorPermission(
      authentication,
      actor,
      AppPermission.recordPaymentHandover,
    );
    _validateAmounts(
      cashCollectedPaise,
      upiPaise,
      cardPaise,
      otherNonCashPaise,
      actualCashHandedOverPaise,
    );
    final recorder = actor!;
    return database.transaction(() async {
      await verifyActorInTransaction(database, recorder, {
        AppRole.owner,
        AppRole.manager,
        AppRole.accountant,
      });
      final shift = await (database.select(
        database.shifts,
      )..where((s) => s.id.equals(shiftId))).getSingleOrNull();
      if (shift == null || shift.outletId != recorder.outletId) {
        throw StateError('Select a shift that belongs to this outlet.');
      }
      final existing =
          await (database.select(database.paymentHandovers)
                ..where((h) => h.shiftId.equals(shiftId)))
              .getSingleOrNull();
      if (existing != null) {
        throw StateError('A payment handover is already recorded for this shift.');
      }
      final assignments = await (database.select(
        database.shiftNozzleAssignments,
      )..where((a) => a.shiftId.equals(shiftId))).get();
      if (assignments.isEmpty) {
        throw StateError('Cannot record handover without nozzle assignments.');
      }
      var totalSalesPaise = 0;
      for (final assignment in assignments) {
        final reading =
            await (database.select(database.nozzleReadings)..where(
                  (r) =>
                      r.shiftId.equals(shiftId) &
                      r.nozzleId.equals(assignment.nozzleId),
                ))
                .getSingleOrNull();
        if (reading == null) {
          throw StateError(
            'Every assigned nozzle must have a saved reading before handover.',
          );
        }
        totalSalesPaise += reading.salesAmountPaise;
      }
      String? employeeId = responsibleEmployeeId;
      if (employeeId != null) {
        final assigned =
            await (database.select(database.shiftEmployees)..where(
                  (e) =>
                      e.shiftId.equals(shiftId) & e.employeeId.equals(employeeId!),
                ))
                .getSingleOrNull();
        if (assigned == null) {
          throw StateError('Responsible employee is not assigned to this shift.');
        }
      } else {
        final first =
            await (database.select(database.shiftEmployees)
                  ..where((e) => e.shiftId.equals(shiftId))
                  ..orderBy([(e) => OrderingTerm.asc(e.slot)])
                  ..limit(1))
                .getSingleOrNull();
        employeeId = first?.employeeId;
      }
      final nonCash = upiPaise + cardPaise + otherNonCashPaise;
      final expectedCash = totalSalesPaise - nonCash;
      final difference = actualCashHandedOverPaise - expectedCash;
      final note = explanation?.trim();
      if (difference != 0 && (note == null || note.isEmpty)) {
        throw ArgumentError(
          'Explain the cash difference before saving the handover.',
        );
      }
      final now = _clock();
      await database
          .into(database.paymentHandovers)
          .insert(
            PaymentHandoversCompanion.insert(
              id: id,
              shiftId: shiftId,
              outletId: shift.outletId,
              recordedByAccountId: recorder.accountId,
              responsibleEmployeeId: Value(employeeId),
              cashCollectedPaise: cashCollectedPaise,
              upiPaise: upiPaise,
              cardPaise: cardPaise,
              otherNonCashPaise: otherNonCashPaise,
              actualCashHandedOverPaise: actualCashHandedOverPaise,
              totalSalesPaise: totalSalesPaise,
              expectedCashPaise: expectedCash,
              cashDifferencePaise: difference,
              explanation: Value(note == null || note.isEmpty ? null : note),
              recordedAt: now,
            ),
          );
      await database
          .into(database.paymentHandoverAuditEvents)
          .insert(
            PaymentHandoverAuditEventsCompanion.insert(
              id: _createId(),
              handoverId: id,
              outletId: shift.outletId,
              actorAccountId: recorder.accountId,
              actorRole: recorder.role.name,
              eventType: 'HANDOVER_RECORDED',
              details: Value(
                'Expected cash $expectedCash paise; difference $difference paise.',
              ),
              occurredAt: now,
            ),
          );
      return (database.select(
        database.paymentHandovers,
      )..where((h) => h.id.equals(id))).getSingle();
    });
  }

  Future<PaymentHandover?> getHandoverForShift(String shiftId) {
    return (database.select(
      database.paymentHandovers,
    )..where((h) => h.shiftId.equals(shiftId))).getSingleOrNull();
  }

  Future<List<PaymentHandover>> getOutletHandovers(String outletId) {
    return (database.select(database.paymentHandovers)
          ..where((h) => h.outletId.equals(outletId))
          ..orderBy([(h) => OrderingTerm.desc(h.recordedAt)]))
        .get();
  }

  Future<int> totalSalesPaiseForShift(String shiftId) async {
    final readings = await (database.select(
      database.nozzleReadings,
    )..where((r) => r.shiftId.equals(shiftId))).get();
    return readings.fold<int>(0, (sum, reading) => sum + reading.salesAmountPaise);
  }

  void _validateAmounts(
    int cash,
    int upi,
    int card,
    int other,
    int actualCash,
  ) {
    if ([cash, upi, card, other, actualCash].any((value) => value < 0)) {
      throw ArgumentError('Payment amounts cannot be negative.');
    }
  }

  static String _defaultId() =>
      'handover_event_${DateTime.now().microsecondsSinceEpoch}';
}
