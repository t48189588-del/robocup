import 'package:drift/drift.dart';
import '../../../../core/database/app_database.dart';

class TeamRepository {
  final AppDatabase db;

  TeamRepository(this.db);

  Future<int> createTeam({
    required int competitionId,
    required int number,
    required String name,
    required String country,
    int? table,
  }) {
    return db
        .into(db.teams)
        .insert(
          TeamsCompanion.insert(
            competitionId: competitionId,
            number: number,
            name: name,
            country: country,
            table: Value(table),
          ),
        );
  }

  Future<List<Team>> getAll() {
    return db.select(db.teams).get();
  }

  Future<List<Team>> getByCompetition(int competitionId) {
    return (db.select(
      db.teams,
    )..where((t) => t.competitionId.equals(competitionId))).get();
  }
}
