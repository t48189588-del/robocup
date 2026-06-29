import 'dart:io';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

part 'app_database.g.dart';

class Teams extends Table {
  IntColumn get id => integer().autoIncrement()();

  IntColumn get competitionId => integer()();

  TextColumn get name => text()();

  IntColumn get number => integer()();

  TextColumn get country => text()();

  IntColumn get table => integer().nullable()();
}

class Observations extends Table {
  IntColumn get id => integer().autoIncrement()();

  IntColumn get competitionId => integer()();

  IntColumn get teamId => integer().nullable()();

  TextColumn get mode => text()();
  // "judge" or "explorer"

  TextColumn get note => text().nullable()();

  IntColumn get checkpointCount => integer().withDefault(const Constant(0))();

  IntColumn get victimCount => integer().withDefault(const Constant(0))();

  IntColumn get penaltyCount => integer().withDefault(const Constant(0))();

  IntColumn get rescueKitCount => integer().withDefault(const Constant(0))();

  DateTimeColumn get timestamp => dateTime().withDefault(currentDateAndTime)();
}

class Competitions extends Table {
  IntColumn get id => integer().autoIncrement()();

  TextColumn get name => text()();

  TextColumn get league => text()();

  TextColumn get arena => text()();

  TextColumn get shift => text()();
}

@DriftDatabase(tables: [Competitions, Teams, Observations])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 1;
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbFolder.path, 'robocup_judge.sqlite'));
    return NativeDatabase(file);
  });
}
