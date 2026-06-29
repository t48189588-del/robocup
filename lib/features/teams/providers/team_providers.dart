import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/database/app_database.dart';
import '../data/team_repository.dart';

final appDatabaseProvider = Provider<AppDatabase>((ref) {
  return AppDatabase();
});

final teamRepositoryProvider = Provider<TeamRepository>((ref) {
  final db = ref.read(appDatabaseProvider);
  return TeamRepository(db);
});

final teamListProvider = FutureProvider((ref) async {
  final repo = ref.read(teamRepositoryProvider);
  return repo.getAll();
});
