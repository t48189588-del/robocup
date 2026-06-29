import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/database/app_database.dart';
import '../data/competition_repository.dart';

final appDatabaseProvider = Provider<AppDatabase>((ref) {
  return AppDatabase();
});

final competitionRepositoryProvider = Provider<CompetitionRepository>((ref) {
  final db = ref.read(appDatabaseProvider);
  return CompetitionRepository(db);
});

/// 👇 THIS is new: live read from DB
final competitionListProvider = FutureProvider((ref) async {
  final repo = ref.read(competitionRepositoryProvider);
  return repo.getAll();
});
