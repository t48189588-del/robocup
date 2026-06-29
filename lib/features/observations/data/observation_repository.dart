import 'package:drift/drift.dart';
import '../../../../core/database/app_database.dart';

class ObservationRepository {
  final AppDatabase db;

  ObservationRepository(this.db);

  Future<int> createObservation({
    required int competitionId,
    int? teamId,
    required String mode,
    String? note,
  }) {
    return db
        .into(db.observations)
        .insert(
          ObservationsCompanion.insert(
            competitionId: competitionId,
            teamId: Value(teamId),
            mode: mode,
            note: Value(note),
          ),
        );
  }

  Future<List<Observation>> getAll() {
    return db.select(db.observations).get();
  }

  Future<List<Observation>> getByTeam(int teamId) {
    return (db.select(
      db.observations,
    )..where((o) => o.teamId.equals(teamId))).get();
  }

  Future<int> createJudgeObservation({
    required int competitionId,
    required int teamId,
  }) {
    return db
        .into(db.observations)
        .insert(
          ObservationsCompanion.insert(
            competitionId: competitionId,
            teamId: Value(teamId),
            mode: "judge",
          ),
        );
  }

  Future<void> incrementCheckpoint(Observation o) {
    return (db.update(db.observations)..where((t) => t.id.equals(o.id))).write(
      ObservationsCompanion(checkpointCount: Value(o.checkpointCount + 1)),
    );
  }

  Future<void> incrementVictim(Observation o) {
    return (db.update(db.observations)..where((t) => t.id.equals(o.id))).write(
      ObservationsCompanion(victimCount: Value(o.victimCount + 1)),
    );
  }

  Future<void> incrementPenalty(Observation o) {
    return (db.update(db.observations)..where((t) => t.id.equals(o.id))).write(
      ObservationsCompanion(penaltyCount: Value(o.penaltyCount + 1)),
    );
  }

  Future<Observation?> getById(int id) {
    return (db.select(
      db.observations,
    )..where((t) => t.id.equals(id))).getSingleOrNull();
  }

  Future<void> decrementCheckpoint(Observation o) {
    if (o.checkpointCount <= 0) return Future.value();

    return (db.update(db.observations)..where((t) => t.id.equals(o.id))).write(
      ObservationsCompanion(checkpointCount: Value(o.checkpointCount - 1)),
    );
  }

  Future<void> decrementVictim(Observation o) {
    if (o.victimCount <= 0) return Future.value();

    return (db.update(db.observations)..where((t) => t.id.equals(o.id))).write(
      ObservationsCompanion(victimCount: Value(o.victimCount - 1)),
    );
  }

  Future<void> decrementPenalty(Observation o) {
    if (o.penaltyCount <= 0) return Future.value();

    return (db.update(db.observations)..where((t) => t.id.equals(o.id))).write(
      ObservationsCompanion(penaltyCount: Value(o.penaltyCount - 1)),
    );
  }
}
