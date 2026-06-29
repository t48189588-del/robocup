import 'package:drift/drift.dart';
import '../../../../core/database/app_database.dart';

class CompetitionRepository {
  final AppDatabase db;

  CompetitionRepository(this.db);

  Future<int> createCompetition({
    required String name,
    required String league,
    required String arena,
    required String shift,
  }) {
    return db
        .into(db.competitions)
        .insert(
          CompetitionsCompanion.insert(
            name: name,
            league: league,
            arena: arena,
            shift: shift,
          ),
        );
  }

  Future<List<Competition>> getAll() {
    return db.select(db.competitions).get();
  }
}
