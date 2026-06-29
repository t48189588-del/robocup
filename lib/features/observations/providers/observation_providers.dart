import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/database/app_database.dart';
import '../data/observation_repository.dart';

final appDatabaseProvider = Provider<AppDatabase>((ref) {
  return AppDatabase();
});

final observationRepositoryProvider = Provider<ObservationRepository>((ref) {
  final db = ref.read(appDatabaseProvider);
  return ObservationRepository(db);
});

final observationListProvider = FutureProvider((ref) async {
  final repo = ref.read(observationRepositoryProvider);
  return repo.getAll();
});
