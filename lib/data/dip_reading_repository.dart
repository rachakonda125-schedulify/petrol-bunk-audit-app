import 'package:drift/drift.dart';

import '../domain/app_role.dart';
import '../domain/tank_dip_calculator.dart';
import 'app_database.dart';
import 'authentication_repository.dart';
import 'repository_authorization.dart';

class DipReadingResult {
  const DipReadingResult({
    required this.id,
    required this.tankId,
    required this.measurementTenthsMillimetre,
    required this.calculatedMilliLitres,
    required this.capacityMilliLitres,
    required this.calibrationVersionId,
    required this.chartValueMilliLitres,
    required this.perMillimetreMilliLitres,
    required this.decimalDigit,
  });

  final String id;
  final String tankId;
  final int measurementTenthsMillimetre;
  final int calculatedMilliLitres;
  final int capacityMilliLitres;
  final String calibrationVersionId;
  final int chartValueMilliLitres;
  final int perMillimetreMilliLitres;
  final int decimalDigit;
}

class DipReadingRepository {
  DipReadingRepository(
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

  Future<DipReadingResult> recordDailyDip({
    required AuthenticatedSession? actor,
    required String tankId,
    required int measurementTenthsMillimetre,
    required String submissionId,
  }) async {
    if (measurementTenthsMillimetre < 0) {
      throw ArgumentError('Dip measurement cannot be negative.');
    }
    await requireActorPermission(
      authentication,
      actor,
      AppPermission.manageDipReadings,
    );
    final accountant = actor!;
    return database.transaction(() async {
      await verifyActorInTransaction(database, accountant, {
        AppRole.accountant,
      });
      final existing = await (database.select(
        database.dipReadings,
      )..where((d) => d.id.equals(submissionId))).getSingleOrNull();
      if (existing != null) {
        throw StateError('This dip submission was already saved.');
      }
      final tank =
          await (database.select(database.tanks)..where(
                (t) =>
                    t.id.equals(tankId) &
                    t.outletId.equals(accountant.outletId) &
                    t.isActive.equals(true),
              ))
              .getSingleOrNull();
      if (tank == null) {
        throw StateError('Tank is unavailable for this outlet.');
      }
      final current = await (database.select(
        database.currentTankCalibrations,
      )..where((c) => c.tankId.equals(tankId))).getSingleOrNull();
      if (current == null) {
        throw StateError('This tank has no active calibration.');
      }
      final version =
          await (database.select(database.calibrationVersions)
                ..where((c) => c.id.equals(current.calibrationVersionId)))
              .getSingleOrNull();
      if (version == null || version.tankId != tankId) {
        throw StateError('Active calibration does not belong to this tank.');
      }
      final wholeMm = measurementTenthsMillimetre ~/ 10;
      final point =
          await (database.select(database.calibrationPoints)..where(
                (p) =>
                    p.calibrationVersionId.equals(version.id) &
                    p.wholeMillimetre.equals(wholeMm),
              ))
              .getSingleOrNull();
      if (point == null) {
        throw FormatException('Calibration value is missing at $wholeMm mm.');
      }
      final calculation = TankDipCalculator.calculate(
        dipTenthsMillimetre: measurementTenthsMillimetre,
        calibrationValuesMilliLitres: {wholeMm: point.chartValueMilliLitres},
        perMillimetreMilliLitres: version.perMillimetreMilliLitres,
        tankCapacityMilliLitres: tank.capacityMilliLitres,
      );
      final readingId = submissionId;
      await database
          .into(database.dipReadings)
          .insert(
            DipReadingsCompanion.insert(
              id: readingId,
              tankId: tankId,
              measurementTenthsMillimetre: measurementTenthsMillimetre,
              calculatedMilliLitres: calculation.calculatedMilliLitres,
              capacityAtReadingMilliLitres: tank.capacityMilliLitres,
              calibrationVersionId: version.id,
              chartValueAtReadingMilliLitres: point.chartValueMilliLitres,
              perMillimetreAtReadingMilliLitres:
                  version.perMillimetreMilliLitres,
              decimalDigitAtReading: calculation.decimalDigit,
              actorAccountId: accountant.accountId,
              recordedAt: _clock(),
            ),
          );
      return DipReadingResult(
        id: readingId,
        tankId: tankId,
        measurementTenthsMillimetre: measurementTenthsMillimetre,
        calculatedMilliLitres: calculation.calculatedMilliLitres,
        capacityMilliLitres: tank.capacityMilliLitres,
        calibrationVersionId: version.id,
        chartValueMilliLitres: point.chartValueMilliLitres,
        perMillimetreMilliLitres: version.perMillimetreMilliLitres,
        decimalDigit: calculation.decimalDigit,
      );
    });
  }

  Future<DipReadingCorrection> correctDipReading({
    required AuthenticatedSession? actor,
    required String dipReadingId,
    required int replacementMeasurementTenthsMillimetre,
    required String reason,
  }) async {
    final normalizedReason = reason.trim();
    if (normalizedReason.isEmpty) {
      throw ArgumentError('A reason is required for a dip correction.');
    }
    await requireActorPermission(
      authentication,
      actor,
      AppPermission.correctDipReadings,
    );
    final editor = actor!;
    return database.transaction(() async {
      await verifyActorInTransaction(database, editor, {
        AppRole.owner,
        AppRole.manager,
      });
      final dip = await (database.select(
        database.dipReadings,
      )..where((d) => d.id.equals(dipReadingId))).getSingleOrNull();
      if (dip == null) throw StateError('Dip reading was not found.');
      final tank = await (database.select(
        database.tanks,
      )..where((t) => t.id.equals(dip.tankId))).getSingleOrNull();
      if (tank == null || tank.outletId != editor.outletId) {
        throw StateError('Dip reading does not belong to this outlet.');
      }
      final latest =
          await (database.select(database.dipReadingCorrections)
                ..where((c) => c.dipReadingId.equals(dipReadingId))
                ..orderBy([(c) => OrderingTerm.desc(c.revisionNumber)])
                ..limit(1))
              .getSingleOrNull();
      final previousMeasurement =
          latest?.replacementMeasurementTenthsMillimetre ??
          dip.measurementTenthsMillimetre;
      final previousVolume =
          latest?.replacementCalculatedMilliLitres ?? dip.calculatedMilliLitres;
      final current = await (database.select(
        database.currentTankCalibrations,
      )..where((c) => c.tankId.equals(dip.tankId))).getSingleOrNull();
      if (current == null) throw StateError('Tank calibration is unavailable.');
      final version = await (database.select(
        database.calibrationVersions,
      )..where((v) => v.id.equals(current.calibrationVersionId))).getSingle();
      final wholeMm = replacementMeasurementTenthsMillimetre ~/ 10;
      final point =
          await (database.select(database.calibrationPoints)..where(
                (p) =>
                    p.calibrationVersionId.equals(version.id) &
                    p.wholeMillimetre.equals(wholeMm),
              ))
              .getSingleOrNull();
      if (point == null) {
        throw FormatException('Calibration value is missing at $wholeMm mm.');
      }
      final calculation = TankDipCalculator.calculate(
        dipTenthsMillimetre: replacementMeasurementTenthsMillimetre,
        calibrationValuesMilliLitres: {wholeMm: point.chartValueMilliLitres},
        perMillimetreMilliLitres: version.perMillimetreMilliLitres,
        tankCapacityMilliLitres: tank.capacityMilliLitres,
      );
      final correction = DipReadingCorrectionsCompanion.insert(
        id: _createId(),
        dipReadingId: dip.id,
        tankId: dip.tankId,
        revisionNumber: (latest?.revisionNumber ?? 0) + 1,
        previousMeasurementTenthsMillimetre: previousMeasurement,
        previousCalculatedMilliLitres: previousVolume,
        replacementMeasurementTenthsMillimetre:
            replacementMeasurementTenthsMillimetre,
        replacementCalculatedMilliLitres: calculation.calculatedMilliLitres,
        capacityAtCorrectionMilliLitres: tank.capacityMilliLitres,
        chartValueAtCorrectionMilliLitres: point.chartValueMilliLitres,
        perMillimetreAtCorrectionMilliLitres: version.perMillimetreMilliLitres,
        decimalDigitAtCorrection: calculation.decimalDigit,
        calibrationVersionId: version.id,
        actorAccountId: editor.accountId,
        correctedAt: _clock(),
        reason: normalizedReason,
      );
      await database.into(database.dipReadingCorrections).insert(correction);
      return (database.select(
        database.dipReadingCorrections,
      )..where((c) => c.id.equals(correction.id.value))).getSingle();
    });
  }

  Future<DipReadingResult> getEffectiveDip({
    required AuthenticatedSession? actor,
    required String dipReadingId,
  }) async {
    await requireActorPermission(
      authentication,
      actor,
      AppPermission.viewDipReadings,
    );
    final reader = actor!;
    return database.transaction(() async {
      await verifyActorInTransaction(database, reader, {
        AppRole.owner,
        AppRole.manager,
        AppRole.accountant,
      });
      final dip = await (database.select(
        database.dipReadings,
      )..where((d) => d.id.equals(dipReadingId))).getSingleOrNull();
      if (dip == null) throw StateError('Dip reading was not found.');
      final tank = await (database.select(
        database.tanks,
      )..where((t) => t.id.equals(dip.tankId))).getSingleOrNull();
      if (tank == null || tank.outletId != reader.outletId) {
        throw StateError('Dip reading does not belong to this outlet.');
      }
      final correction =
          await (database.select(database.dipReadingCorrections)
                ..where((c) => c.dipReadingId.equals(dipReadingId))
                ..orderBy([(c) => OrderingTerm.desc(c.revisionNumber)])
                ..limit(1))
              .getSingleOrNull();
      return DipReadingResult(
        id: dip.id,
        tankId: dip.tankId,
        measurementTenthsMillimetre:
            correction?.replacementMeasurementTenthsMillimetre ??
            dip.measurementTenthsMillimetre,
        calculatedMilliLitres:
            correction?.replacementCalculatedMilliLitres ??
            dip.calculatedMilliLitres,
        capacityMilliLitres:
            correction?.capacityAtCorrectionMilliLitres ??
            dip.capacityAtReadingMilliLitres,
        calibrationVersionId:
            correction?.calibrationVersionId ?? dip.calibrationVersionId,
        chartValueMilliLitres:
            correction?.chartValueAtCorrectionMilliLitres ??
            dip.chartValueAtReadingMilliLitres,
        perMillimetreMilliLitres:
            correction?.perMillimetreAtCorrectionMilliLitres ??
            dip.perMillimetreAtReadingMilliLitres,
        decimalDigit:
            correction?.decimalDigitAtCorrection ?? dip.decimalDigitAtReading,
      );
    });
  }

  Future<List<DipReading>> listOutletDipHistory({
    required AuthenticatedSession? actor,
  }) async {
    await requireActorPermission(
      authentication,
      actor,
      AppPermission.viewDipReadings,
    );
    final reader = actor!;
    await verifyActorInTransaction(database, reader, {
      AppRole.owner,
      AppRole.manager,
      AppRole.accountant,
    });
    final tanks = await (database.select(
      database.tanks,
    )..where((t) => t.outletId.equals(reader.outletId))).get();
    if (tanks.isEmpty) return const [];
    final tankIds = tanks.map((tank) => tank.id).toList();
    return (database.select(database.dipReadings)
          ..where((d) => d.tankId.isIn(tankIds))
          ..orderBy([(d) => OrderingTerm.desc(d.recordedAt)]))
        .get();
  }

  static String _defaultId() => 'dip-${DateTime.now().microsecondsSinceEpoch}';
}
