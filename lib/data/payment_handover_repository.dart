import 'package:drift/drift.dart';

import '../domain/app_role.dart';
import 'app_database.dart';
import 'authentication_repository.dart';
import 'repository_authorization.dart';
class EffectivePaymentHandover {
  const EffectivePaymentHandover({
    required this.original,
    required this.cashCollectedPaise,
    required this.upiPaise,
    required this.cardPaise,
    required this.otherNonCashPaise,
    required this.actualCashHandedOverPaise,
    required this.expectedCashPaise,
    required this.cashDifferencePaise,
  });

  final PaymentHandover original;
  final int cashCollectedPaise;
  final int upiPaise;
  final int cardPaise;
  final int otherNonCashPaise;
  final int actualCashHandedOverPaise;
  final int expectedCashPaise;
  final int cashDifferencePaise;

  factory EffectivePaymentHandover.from(
    PaymentHandover handover,
    PaymentHandoverCorrection? correction,
  ) {
    return EffectivePaymentHandover(
      original: handover,
      cashCollectedPaise:
          correction?.replacementCashCollectedPaise ??
          handover.cashCollectedPaise,
      upiPaise: correction?.replacementUpiPaise ?? handover.upiPaise,
      cardPaise: correction?.replacementCardPaise ?? handover.cardPaise,
      otherNonCashPaise:
          correction?.replacementOtherNonCashPaise ?? handover.otherNonCashPaise,
      actualCashHandedOverPaise:
          correction?.replacementActualCashHandedOverPaise ??
          handover.actualCashHandedOverPaise,
      expectedCashPaise:
          correction?.replacementExpectedCashPaise ?? handover.expectedCashPaise,
      cashDifferencePaise:
          correction?.replacementCashDifferencePaise ??
          handover.cashDifferencePaise,
    );
  }
}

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
      await _recordDutyLessIfNeeded(
        actor: recorder,
        handoverId: id,
        outletId: shift.outletId,
        employeeId: employeeId,
        expectedCashPaise: expectedCash,
        actualCashPaise: actualCashHandedOverPaise,
        at: now,
      );
      return (database.select(
        database.paymentHandovers,
      )..where((h) => h.id.equals(id))).getSingle();
    });
  }

  Future<PaymentHandoverCorrection> correctHandover({
    required AuthenticatedSession? actor,
    required String handoverId,
    required int cashCollectedPaise,
    required int upiPaise,
    required int cardPaise,
    required int otherNonCashPaise,
    required int actualCashHandedOverPaise,
    required String reason,
  }) async {
    final normalizedReason = reason.trim();
    if (normalizedReason.isEmpty) {
      throw ArgumentError('A reason is required for a handover correction.');
    }
    await requireActorPermission(
      authentication,
      actor,
      AppPermission.correctPaymentHandover,
    );
    _validateAmounts(
      cashCollectedPaise,
      upiPaise,
      cardPaise,
      otherNonCashPaise,
      actualCashHandedOverPaise,
    );
    final editor = actor!;
    return database.transaction(() async {
      await verifyActorInTransaction(database, editor, {
        AppRole.owner,
        AppRole.manager,
        AppRole.accountant,
      });
      final handover = await (database.select(
        database.paymentHandovers,
      )..where((h) => h.id.equals(handoverId))).getSingleOrNull();
      if (handover == null || handover.outletId != editor.outletId) {
        throw StateError('Payment handover was not found for this outlet.');
      }
      final latest =
          await (database.select(database.paymentHandoverCorrections)
                ..where((c) => c.handoverId.equals(handoverId))
                ..orderBy([(c) => OrderingTerm.desc(c.revisionNumber)])
                ..limit(1))
              .getSingleOrNull();
      final previousCash =
          latest?.replacementCashCollectedPaise ?? handover.cashCollectedPaise;
      final previousUpi = latest?.replacementUpiPaise ?? handover.upiPaise;
      final previousCard = latest?.replacementCardPaise ?? handover.cardPaise;
      final previousOther =
          latest?.replacementOtherNonCashPaise ?? handover.otherNonCashPaise;
      final previousActual =
          latest?.replacementActualCashHandedOverPaise ??
          handover.actualCashHandedOverPaise;
      final previousExpected =
          latest?.replacementExpectedCashPaise ?? handover.expectedCashPaise;
      final previousDifference =
          latest?.replacementCashDifferencePaise ?? handover.cashDifferencePaise;
      final nonCash = upiPaise + cardPaise + otherNonCashPaise;
      final expectedCash = handover.totalSalesPaise - nonCash;
      final difference = actualCashHandedOverPaise - expectedCash;
      final now = _clock();
      final correctionId = _createId();
      await database
          .into(database.paymentHandoverCorrections)
          .insert(
            PaymentHandoverCorrectionsCompanion.insert(
              id: correctionId,
              handoverId: handover.id,
              outletId: handover.outletId,
              revisionNumber: (latest?.revisionNumber ?? 0) + 1,
              previousCashCollectedPaise: previousCash,
              previousUpiPaise: previousUpi,
              previousCardPaise: previousCard,
              previousOtherNonCashPaise: previousOther,
              previousActualCashHandedOverPaise: previousActual,
              previousExpectedCashPaise: previousExpected,
              previousCashDifferencePaise: previousDifference,
              replacementCashCollectedPaise: cashCollectedPaise,
              replacementUpiPaise: upiPaise,
              replacementCardPaise: cardPaise,
              replacementOtherNonCashPaise: otherNonCashPaise,
              replacementActualCashHandedOverPaise: actualCashHandedOverPaise,
              replacementExpectedCashPaise: expectedCash,
              replacementCashDifferencePaise: difference,
              reason: normalizedReason,
              actorAccountId: editor.accountId,
              actorRole: editor.role.name,
              correctedAt: now,
            ),
          );
      await database
          .into(database.paymentHandoverAuditEvents)
          .insert(
            PaymentHandoverAuditEventsCompanion.insert(
              id: _createId(),
              handoverId: handover.id,
              outletId: handover.outletId,
              actorAccountId: editor.accountId,
              actorRole: editor.role.name,
              eventType: 'HANDOVER_CORRECTED',
              details: Value(normalizedReason),
              occurredAt: now,
            ),
          );
      await _adjustDutyLessAfterCorrection(
        actor: editor,
        handover: handover,
        correctionId: correctionId,
        expectedCashPaise: expectedCash,
        actualCashPaise: actualCashHandedOverPaise,
        reason: normalizedReason,
        at: now,
      );
      return (database.select(
        database.paymentHandoverCorrections,
      )..where((c) => c.id.equals(correctionId))).getSingle();
    });
  }

  Future<EffectivePaymentHandover> getEffectiveHandover(String handoverId) async {
    final handover = await (database.select(
      database.paymentHandovers,
    )..where((h) => h.id.equals(handoverId))).getSingle();
    final latest =
        await (database.select(database.paymentHandoverCorrections)
              ..where((c) => c.handoverId.equals(handoverId))
              ..orderBy([(c) => OrderingTerm.desc(c.revisionNumber)])
              ..limit(1))
            .getSingleOrNull();
    return EffectivePaymentHandover.from(handover, latest);
  }

  Future<List<PaymentHandoverCorrection>> getCorrections(String handoverId) {
    return (database.select(database.paymentHandoverCorrections)
          ..where((c) => c.handoverId.equals(handoverId))
          ..orderBy([(c) => OrderingTerm.asc(c.revisionNumber)]))
        .get();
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

  Future<void> _recordDutyLessIfNeeded({
    required AuthenticatedSession actor,
    required String handoverId,
    required String outletId,
    required String? employeeId,
    required int expectedCashPaise,
    required int actualCashPaise,
    required DateTime at,
    String? correctionId,
  }) async {
    final amount = expectedCashPaise - actualCashPaise;
    if (amount <= 0 || employeeId == null) return;
    final entryId = _createId();
    await database
        .into(database.dutyLessEntries)
        .insert(
          DutyLessEntriesCompanion.insert(
            id: entryId,
            outletId: outletId,
            employeeId: employeeId,
            handoverId: handoverId,
            correctionId: Value(correctionId),
            amountPaise: amount,
            status: 'PENDING',
            actorAccountId: actor.accountId,
            recordedAt: at,
          ),
        );
    await database
        .into(database.dutyLessAuditEvents)
        .insert(
          DutyLessAuditEventsCompanion.insert(
            id: _createId(),
            dutyLessEntryId: entryId,
            outletId: outletId,
            newStatus: 'PENDING',
            amountPaise: amount,
            reason: correctionId == null
                ? 'Duty Less recorded from payment handover.'
                : 'Duty Less recorded from authorized handover correction.',
            actorAccountId: actor.accountId,
            actorRole: actor.role.name,
            occurredAt: at,
          ),
        );
  }

  Future<void> _adjustDutyLessAfterCorrection({
    required AuthenticatedSession actor,
    required PaymentHandover handover,
    required String correctionId,
    required int expectedCashPaise,
    required int actualCashPaise,
    required String reason,
    required DateTime at,
  }) async {
    final pending =
        await (database.select(database.dutyLessEntries)..where(
              (e) =>
                  e.handoverId.equals(handover.id) & e.status.equals('PENDING'),
            ))
            .get();
    for (final entry in pending) {
      await (database.update(
        database.dutyLessEntries,
      )..where((e) => e.id.equals(entry.id))).write(
        const DutyLessEntriesCompanion(status: Value('ADJUSTED')),
      );
      await database
          .into(database.dutyLessAuditEvents)
          .insert(
            DutyLessAuditEventsCompanion.insert(
              id: _createId(),
              dutyLessEntryId: entry.id,
              outletId: handover.outletId,
              previousStatus: const Value('PENDING'),
              newStatus: 'ADJUSTED',
              amountPaise: entry.amountPaise,
              reason: reason,
              actorAccountId: actor.accountId,
              actorRole: actor.role.name,
              occurredAt: at,
            ),
          );
    }
    await _recordDutyLessIfNeeded(
      actor: actor,
      handoverId: handover.id,
      outletId: handover.outletId,
      employeeId: handover.responsibleEmployeeId,
      expectedCashPaise: expectedCashPaise,
      actualCashPaise: actualCashPaise,
      at: at,
      correctionId: correctionId,
    );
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
