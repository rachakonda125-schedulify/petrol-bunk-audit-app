import 'package:drift/drift.dart';

import '../domain/app_role.dart';
import 'app_database.dart';
import 'authentication_repository.dart';
import 'repository_authorization.dart';

class CalibrationRepository {
  CalibrationRepository(
    this.database,
    this.authentication, {
    DateTime Function()? clock,
  }) : _clock = clock ?? DateTime.now;

  final AppDatabase database;
  final AuthenticationRepository authentication;
  final DateTime Function() _clock;
  int _idSequence = 0;

  Future<CalibrationVersion> publishCalibration({
    required AuthenticatedSession? actor,
    required String tankId,
    required int minimumWholeMillimetre,
    required int maximumWholeMillimetre,
    required int perMillimetreMilliLitres,
    required Map<int, int> chartValuesMilliLitres,
    String? chartReference,
  }) async {
    if (minimumWholeMillimetre < 0 ||
        maximumWholeMillimetre < minimumWholeMillimetre) {
      throw ArgumentError('Calibration range is invalid.');
    }
    if (perMillimetreMilliLitres < 0) {
      throw ArgumentError('Per-1-mm value cannot be negative.');
    }
    if (chartValuesMilliLitres.isEmpty) {
      throw ArgumentError('Enter at least one calibration chart point.');
    }
    for (final entry in chartValuesMilliLitres.entries) {
      if (entry.key < minimumWholeMillimetre ||
          entry.key > maximumWholeMillimetre ||
          entry.value < 0) {
        throw ArgumentError('Calibration chart points are invalid.');
      }
    }
    await requireActorPermission(
      authentication,
      actor,
      AppPermission.manageCalibration,
    );
    final editor = actor!;
    return database.transaction(() async {
      await verifyActorInTransaction(database, editor, {
        AppRole.owner,
        AppRole.manager,
      });
      final tank =
          await (database.select(database.tanks)..where(
                (t) =>
                    t.id.equals(tankId) &
                    t.outletId.equals(editor.outletId) &
                    t.isActive.equals(true),
              ))
              .getSingleOrNull();
      if (tank == null) throw StateError('Tank is unavailable for this outlet.');
      final latest =
          await (database.select(database.calibrationVersions)
                ..where((v) => v.tankId.equals(tankId))
                ..orderBy([(v) => OrderingTerm.desc(v.versionNumber)])
                ..limit(1))
              .getSingleOrNull();
      final versionId = _id('cal');
      final now = _clock();
      await database
          .into(database.calibrationVersions)
          .insert(
            CalibrationVersionsCompanion.insert(
              id: versionId,
              tankId: tankId,
              versionNumber: (latest?.versionNumber ?? 0) + 1,
              minimumWholeMillimetre: minimumWholeMillimetre,
              maximumWholeMillimetre: maximumWholeMillimetre,
              perMillimetreMilliLitres: perMillimetreMilliLitres,
              chartReference: Value(
                chartReference?.trim().isEmpty ?? true
                    ? null
                    : chartReference!.trim(),
              ),
              createdByAccountId: editor.accountId,
              createdAt: now,
            ),
          );
      for (final entry in chartValuesMilliLitres.entries) {
        await database
            .into(database.calibrationPoints)
            .insert(
              CalibrationPointsCompanion.insert(
                calibrationVersionId: versionId,
                wholeMillimetre: entry.key,
                chartValueMilliLitres: entry.value,
              ),
            );
      }
      final current = await (database.select(
        database.currentTankCalibrations,
      )..where((c) => c.tankId.equals(tankId))).getSingleOrNull();
      if (current == null) {
        await database
            .into(database.currentTankCalibrations)
            .insert(
              CurrentTankCalibrationsCompanion.insert(
                tankId: tankId,
                calibrationVersionId: versionId,
                publishedByAccountId: editor.accountId,
                publishedAt: now,
              ),
            );
      } else {
        await (database.update(
          database.currentTankCalibrations,
        )..where((c) => c.tankId.equals(tankId))).write(
          CurrentTankCalibrationsCompanion(
            calibrationVersionId: Value(versionId),
            publishedByAccountId: Value(editor.accountId),
            publishedAt: Value(now),
          ),
        );
      }
      return (database.select(
        database.calibrationVersions,
      )..where((v) => v.id.equals(versionId))).getSingle();
    });
  }

  Future<void> updatePerMillimetre({
    required AuthenticatedSession? actor,
    required String calibrationVersionId,
    required int correctedMilliLitres,
  }) async {
    if (correctedMilliLitres < 0) {
      throw ArgumentError.value(correctedMilliLitres, 'correctedMilliLitres');
    }
    await _editScalar(
      actor: actor,
      calibrationVersionId: calibrationVersionId,
      fieldName: 'PER_MM_MILLI_LITRES',
      correctedValue: correctedMilliLitres,
      readPrevious: (version) => version.perMillimetreMilliLitres,
      update: (value) =>
          CalibrationVersionsCompanion(perMillimetreMilliLitres: Value(value)),
    );
  }

  Future<void> updateRange({
    required AuthenticatedSession? actor,
    required String calibrationVersionId,
    required int minimumWholeMillimetre,
    required int maximumWholeMillimetre,
  }) async {
    if (minimumWholeMillimetre < 0 ||
        maximumWholeMillimetre < minimumWholeMillimetre) {
      throw ArgumentError('Calibration range is invalid.');
    }
    await requireActorPermission(
      authentication,
      actor,
      AppPermission.manageCalibration,
    );
    final editor = actor!;
    await database.transaction(() async {
      await verifyActorInTransaction(database, editor, {
        AppRole.owner,
        AppRole.manager,
      });
      final version = await _loadVersionForActor(editor, calibrationVersionId);
      final points =
          await (database.select(database.calibrationPoints)..where(
                (p) => p.calibrationVersionId.equals(calibrationVersionId),
              ))
              .get();
      if (points.any(
        (point) =>
            point.wholeMillimetre < minimumWholeMillimetre ||
            point.wholeMillimetre > maximumWholeMillimetre,
      )) {
        throw StateError(
          'The new calibration range excludes existing chart points.',
        );
      }
      if (version.minimumWholeMillimetre == minimumWholeMillimetre &&
          version.maximumWholeMillimetre == maximumWholeMillimetre) {
        throw StateError('Calibration range is unchanged.');
      }
      if (minimumWholeMillimetre != version.minimumWholeMillimetre) {
        await _audit(
          editor,
          version,
          field: 'MINIMUM_WHOLE_MM',
          previous: version.minimumWholeMillimetre,
          corrected: minimumWholeMillimetre,
        );
      }
      if (maximumWholeMillimetre != version.maximumWholeMillimetre) {
        await _audit(
          editor,
          version,
          field: 'MAXIMUM_WHOLE_MM',
          previous: version.maximumWholeMillimetre,
          corrected: maximumWholeMillimetre,
        );
      }
      await (database.update(
        database.calibrationVersions,
      )..where((v) => v.id.equals(version.id))).write(
        CalibrationVersionsCompanion(
          minimumWholeMillimetre: Value(minimumWholeMillimetre),
          maximumWholeMillimetre: Value(maximumWholeMillimetre),
        ),
      );
    });
  }

  Future<void> updateChartValue({
    required AuthenticatedSession? actor,
    required String calibrationVersionId,
    required int wholeMillimetre,
    required int correctedMilliLitres,
  }) async {
    if (wholeMillimetre < 0 || correctedMilliLitres < 0) {
      throw ArgumentError('Calibration values cannot be negative.');
    }
    await requireActorPermission(
      authentication,
      actor,
      AppPermission.manageCalibration,
    );
    final editor = actor!;
    await database.transaction(() async {
      await verifyActorInTransaction(database, editor, {
        AppRole.owner,
        AppRole.manager,
      });
      final version = await _loadVersionForActor(editor, calibrationVersionId);
      if (wholeMillimetre < version.minimumWholeMillimetre ||
          wholeMillimetre > version.maximumWholeMillimetre) {
        throw ArgumentError('Calibration point is outside the declared range.');
      }
      final point =
          await (database.select(database.calibrationPoints)..where(
                (p) =>
                    p.calibrationVersionId.equals(calibrationVersionId) &
                    p.wholeMillimetre.equals(wholeMillimetre),
              ))
              .getSingleOrNull();
      if (point == null) {
        throw StateError('No calibration value exists at $wholeMillimetre mm.');
      }
      if (point.chartValueMilliLitres == correctedMilliLitres) {
        throw StateError('Calibration value is unchanged.');
      }
      await _audit(
        editor,
        version,
        field: 'CHART_VALUE_MILLI_LITRES',
        previous: point.chartValueMilliLitres,
        corrected: correctedMilliLitres,
        wholeMillimetre: wholeMillimetre,
      );
      final updated =
          await (database.update(database.calibrationPoints)..where(
                (p) =>
                    p.calibrationVersionId.equals(calibrationVersionId) &
                    p.wholeMillimetre.equals(wholeMillimetre),
              ))
              .write(
                CalibrationPointsCompanion(
                  chartValueMilliLitres: Value(correctedMilliLitres),
                ),
              );
      if (updated != 1) throw StateError('Calibration value update failed.');
    });
  }

  Future<void> _editScalar({
    required AuthenticatedSession? actor,
    required String calibrationVersionId,
    required String fieldName,
    required int correctedValue,
    required int Function(CalibrationVersion) readPrevious,
    required CalibrationVersionsCompanion Function(int) update,
  }) async {
    await requireActorPermission(
      authentication,
      actor,
      AppPermission.manageCalibration,
    );
    final editor = actor!;
    await database.transaction(() async {
      await verifyActorInTransaction(database, editor, {
        AppRole.owner,
        AppRole.manager,
      });
      final version = await _loadVersionForActor(editor, calibrationVersionId);
      final previous = readPrevious(version);
      if (previous == correctedValue) {
        throw StateError('Calibration value is unchanged.');
      }
      await _audit(
        editor,
        version,
        field: fieldName,
        previous: previous,
        corrected: correctedValue,
      );
      final updated = await (database.update(
        database.calibrationVersions,
      )..where((v) => v.id.equals(version.id))).write(update(correctedValue));
      if (updated != 1) throw StateError('Calibration update failed.');
    });
  }

  Future<CalibrationVersion> _loadVersionForActor(
    AuthenticatedSession actor,
    String calibrationVersionId,
  ) async {
    final version = await (database.select(
      database.calibrationVersions,
    )..where((v) => v.id.equals(calibrationVersionId))).getSingleOrNull();
    if (version == null) throw StateError('Calibration was not found.');
    final tank = await (database.select(
      database.tanks,
    )..where((t) => t.id.equals(version.tankId))).getSingleOrNull();
    if (tank == null || tank.outletId != actor.outletId) {
      throw StateError('Calibration does not belong to this outlet.');
    }
    return version;
  }

  Future<void> _audit(
    AuthenticatedSession actor,
    CalibrationVersion version, {
    required String field,
    required int previous,
    required int corrected,
    int? wholeMillimetre,
  }) async {
    await database
        .into(database.calibrationEditAuditEvents)
        .insert(
          CalibrationEditAuditEventsCompanion.insert(
            id: _id('cal-edit'),
            tankId: version.tankId,
            calibrationVersionId: version.id,
            fieldName: field,
            wholeMillimetre: Value(wholeMillimetre),
            previousValue: previous,
            correctedValue: corrected,
            actorAccountId: actor.accountId,
            actorRole: actor.role.name.toUpperCase(),
            occurredAt: _clock(),
          ),
        );
  }

  String _id(String prefix) =>
      '$prefix-${_clock().microsecondsSinceEpoch}-${_idSequence++}';
}
