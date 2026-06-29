// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $CompetitionsTable extends Competitions
    with TableInfo<$CompetitionsTable, Competition> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CompetitionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _leagueMeta = const VerificationMeta('league');
  @override
  late final GeneratedColumn<String> league = GeneratedColumn<String>(
    'league',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _arenaMeta = const VerificationMeta('arena');
  @override
  late final GeneratedColumn<String> arena = GeneratedColumn<String>(
    'arena',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _shiftMeta = const VerificationMeta('shift');
  @override
  late final GeneratedColumn<String> shift = GeneratedColumn<String>(
    'shift',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, name, league, arena, shift];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'competitions';
  @override
  VerificationContext validateIntegrity(
    Insertable<Competition> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('league')) {
      context.handle(
        _leagueMeta,
        league.isAcceptableOrUnknown(data['league']!, _leagueMeta),
      );
    } else if (isInserting) {
      context.missing(_leagueMeta);
    }
    if (data.containsKey('arena')) {
      context.handle(
        _arenaMeta,
        arena.isAcceptableOrUnknown(data['arena']!, _arenaMeta),
      );
    } else if (isInserting) {
      context.missing(_arenaMeta);
    }
    if (data.containsKey('shift')) {
      context.handle(
        _shiftMeta,
        shift.isAcceptableOrUnknown(data['shift']!, _shiftMeta),
      );
    } else if (isInserting) {
      context.missing(_shiftMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Competition map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Competition(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      league: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}league'],
      )!,
      arena: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}arena'],
      )!,
      shift: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}shift'],
      )!,
    );
  }

  @override
  $CompetitionsTable createAlias(String alias) {
    return $CompetitionsTable(attachedDatabase, alias);
  }
}

class Competition extends DataClass implements Insertable<Competition> {
  final int id;
  final String name;
  final String league;
  final String arena;
  final String shift;
  const Competition({
    required this.id,
    required this.name,
    required this.league,
    required this.arena,
    required this.shift,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['league'] = Variable<String>(league);
    map['arena'] = Variable<String>(arena);
    map['shift'] = Variable<String>(shift);
    return map;
  }

  CompetitionsCompanion toCompanion(bool nullToAbsent) {
    return CompetitionsCompanion(
      id: Value(id),
      name: Value(name),
      league: Value(league),
      arena: Value(arena),
      shift: Value(shift),
    );
  }

  factory Competition.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Competition(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      league: serializer.fromJson<String>(json['league']),
      arena: serializer.fromJson<String>(json['arena']),
      shift: serializer.fromJson<String>(json['shift']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'league': serializer.toJson<String>(league),
      'arena': serializer.toJson<String>(arena),
      'shift': serializer.toJson<String>(shift),
    };
  }

  Competition copyWith({
    int? id,
    String? name,
    String? league,
    String? arena,
    String? shift,
  }) => Competition(
    id: id ?? this.id,
    name: name ?? this.name,
    league: league ?? this.league,
    arena: arena ?? this.arena,
    shift: shift ?? this.shift,
  );
  Competition copyWithCompanion(CompetitionsCompanion data) {
    return Competition(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      league: data.league.present ? data.league.value : this.league,
      arena: data.arena.present ? data.arena.value : this.arena,
      shift: data.shift.present ? data.shift.value : this.shift,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Competition(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('league: $league, ')
          ..write('arena: $arena, ')
          ..write('shift: $shift')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, league, arena, shift);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Competition &&
          other.id == this.id &&
          other.name == this.name &&
          other.league == this.league &&
          other.arena == this.arena &&
          other.shift == this.shift);
}

class CompetitionsCompanion extends UpdateCompanion<Competition> {
  final Value<int> id;
  final Value<String> name;
  final Value<String> league;
  final Value<String> arena;
  final Value<String> shift;
  const CompetitionsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.league = const Value.absent(),
    this.arena = const Value.absent(),
    this.shift = const Value.absent(),
  });
  CompetitionsCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required String league,
    required String arena,
    required String shift,
  }) : name = Value(name),
       league = Value(league),
       arena = Value(arena),
       shift = Value(shift);
  static Insertable<Competition> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? league,
    Expression<String>? arena,
    Expression<String>? shift,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (league != null) 'league': league,
      if (arena != null) 'arena': arena,
      if (shift != null) 'shift': shift,
    });
  }

  CompetitionsCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<String>? league,
    Value<String>? arena,
    Value<String>? shift,
  }) {
    return CompetitionsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      league: league ?? this.league,
      arena: arena ?? this.arena,
      shift: shift ?? this.shift,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (league.present) {
      map['league'] = Variable<String>(league.value);
    }
    if (arena.present) {
      map['arena'] = Variable<String>(arena.value);
    }
    if (shift.present) {
      map['shift'] = Variable<String>(shift.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CompetitionsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('league: $league, ')
          ..write('arena: $arena, ')
          ..write('shift: $shift')
          ..write(')'))
        .toString();
  }
}

class $TeamsTable extends Teams with TableInfo<$TeamsTable, Team> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TeamsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _competitionIdMeta = const VerificationMeta(
    'competitionId',
  );
  @override
  late final GeneratedColumn<int> competitionId = GeneratedColumn<int>(
    'competition_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _numberMeta = const VerificationMeta('number');
  @override
  late final GeneratedColumn<int> number = GeneratedColumn<int>(
    'number',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _countryMeta = const VerificationMeta(
    'country',
  );
  @override
  late final GeneratedColumn<String> country = GeneratedColumn<String>(
    'country',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _tableMeta = const VerificationMeta('table');
  @override
  late final GeneratedColumn<int> table = GeneratedColumn<int>(
    'table',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    competitionId,
    name,
    number,
    country,
    table,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'teams';
  @override
  VerificationContext validateIntegrity(
    Insertable<Team> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('competition_id')) {
      context.handle(
        _competitionIdMeta,
        competitionId.isAcceptableOrUnknown(
          data['competition_id']!,
          _competitionIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_competitionIdMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('number')) {
      context.handle(
        _numberMeta,
        number.isAcceptableOrUnknown(data['number']!, _numberMeta),
      );
    } else if (isInserting) {
      context.missing(_numberMeta);
    }
    if (data.containsKey('country')) {
      context.handle(
        _countryMeta,
        country.isAcceptableOrUnknown(data['country']!, _countryMeta),
      );
    } else if (isInserting) {
      context.missing(_countryMeta);
    }
    if (data.containsKey('table')) {
      context.handle(
        _tableMeta,
        table.isAcceptableOrUnknown(data['table']!, _tableMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Team map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Team(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      competitionId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}competition_id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      number: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}number'],
      )!,
      country: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}country'],
      )!,
      table: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}table'],
      ),
    );
  }

  @override
  $TeamsTable createAlias(String alias) {
    return $TeamsTable(attachedDatabase, alias);
  }
}

class Team extends DataClass implements Insertable<Team> {
  final int id;
  final int competitionId;
  final String name;
  final int number;
  final String country;
  final int? table;
  const Team({
    required this.id,
    required this.competitionId,
    required this.name,
    required this.number,
    required this.country,
    this.table,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['competition_id'] = Variable<int>(competitionId);
    map['name'] = Variable<String>(name);
    map['number'] = Variable<int>(number);
    map['country'] = Variable<String>(country);
    if (!nullToAbsent || table != null) {
      map['table'] = Variable<int>(table);
    }
    return map;
  }

  TeamsCompanion toCompanion(bool nullToAbsent) {
    return TeamsCompanion(
      id: Value(id),
      competitionId: Value(competitionId),
      name: Value(name),
      number: Value(number),
      country: Value(country),
      table: table == null && nullToAbsent
          ? const Value.absent()
          : Value(table),
    );
  }

  factory Team.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Team(
      id: serializer.fromJson<int>(json['id']),
      competitionId: serializer.fromJson<int>(json['competitionId']),
      name: serializer.fromJson<String>(json['name']),
      number: serializer.fromJson<int>(json['number']),
      country: serializer.fromJson<String>(json['country']),
      table: serializer.fromJson<int?>(json['table']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'competitionId': serializer.toJson<int>(competitionId),
      'name': serializer.toJson<String>(name),
      'number': serializer.toJson<int>(number),
      'country': serializer.toJson<String>(country),
      'table': serializer.toJson<int?>(table),
    };
  }

  Team copyWith({
    int? id,
    int? competitionId,
    String? name,
    int? number,
    String? country,
    Value<int?> table = const Value.absent(),
  }) => Team(
    id: id ?? this.id,
    competitionId: competitionId ?? this.competitionId,
    name: name ?? this.name,
    number: number ?? this.number,
    country: country ?? this.country,
    table: table.present ? table.value : this.table,
  );
  Team copyWithCompanion(TeamsCompanion data) {
    return Team(
      id: data.id.present ? data.id.value : this.id,
      competitionId: data.competitionId.present
          ? data.competitionId.value
          : this.competitionId,
      name: data.name.present ? data.name.value : this.name,
      number: data.number.present ? data.number.value : this.number,
      country: data.country.present ? data.country.value : this.country,
      table: data.table.present ? data.table.value : this.table,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Team(')
          ..write('id: $id, ')
          ..write('competitionId: $competitionId, ')
          ..write('name: $name, ')
          ..write('number: $number, ')
          ..write('country: $country, ')
          ..write('table: $table')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, competitionId, name, number, country, table);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Team &&
          other.id == this.id &&
          other.competitionId == this.competitionId &&
          other.name == this.name &&
          other.number == this.number &&
          other.country == this.country &&
          other.table == this.table);
}

class TeamsCompanion extends UpdateCompanion<Team> {
  final Value<int> id;
  final Value<int> competitionId;
  final Value<String> name;
  final Value<int> number;
  final Value<String> country;
  final Value<int?> table;
  const TeamsCompanion({
    this.id = const Value.absent(),
    this.competitionId = const Value.absent(),
    this.name = const Value.absent(),
    this.number = const Value.absent(),
    this.country = const Value.absent(),
    this.table = const Value.absent(),
  });
  TeamsCompanion.insert({
    this.id = const Value.absent(),
    required int competitionId,
    required String name,
    required int number,
    required String country,
    this.table = const Value.absent(),
  }) : competitionId = Value(competitionId),
       name = Value(name),
       number = Value(number),
       country = Value(country);
  static Insertable<Team> custom({
    Expression<int>? id,
    Expression<int>? competitionId,
    Expression<String>? name,
    Expression<int>? number,
    Expression<String>? country,
    Expression<int>? table,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (competitionId != null) 'competition_id': competitionId,
      if (name != null) 'name': name,
      if (number != null) 'number': number,
      if (country != null) 'country': country,
      if (table != null) 'table': table,
    });
  }

  TeamsCompanion copyWith({
    Value<int>? id,
    Value<int>? competitionId,
    Value<String>? name,
    Value<int>? number,
    Value<String>? country,
    Value<int?>? table,
  }) {
    return TeamsCompanion(
      id: id ?? this.id,
      competitionId: competitionId ?? this.competitionId,
      name: name ?? this.name,
      number: number ?? this.number,
      country: country ?? this.country,
      table: table ?? this.table,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (competitionId.present) {
      map['competition_id'] = Variable<int>(competitionId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (number.present) {
      map['number'] = Variable<int>(number.value);
    }
    if (country.present) {
      map['country'] = Variable<String>(country.value);
    }
    if (table.present) {
      map['table'] = Variable<int>(table.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TeamsCompanion(')
          ..write('id: $id, ')
          ..write('competitionId: $competitionId, ')
          ..write('name: $name, ')
          ..write('number: $number, ')
          ..write('country: $country, ')
          ..write('table: $table')
          ..write(')'))
        .toString();
  }
}

class $ObservationsTable extends Observations
    with TableInfo<$ObservationsTable, Observation> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ObservationsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _competitionIdMeta = const VerificationMeta(
    'competitionId',
  );
  @override
  late final GeneratedColumn<int> competitionId = GeneratedColumn<int>(
    'competition_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _teamIdMeta = const VerificationMeta('teamId');
  @override
  late final GeneratedColumn<int> teamId = GeneratedColumn<int>(
    'team_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _modeMeta = const VerificationMeta('mode');
  @override
  late final GeneratedColumn<String> mode = GeneratedColumn<String>(
    'mode',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _checkpointCountMeta = const VerificationMeta(
    'checkpointCount',
  );
  @override
  late final GeneratedColumn<int> checkpointCount = GeneratedColumn<int>(
    'checkpoint_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _victimCountMeta = const VerificationMeta(
    'victimCount',
  );
  @override
  late final GeneratedColumn<int> victimCount = GeneratedColumn<int>(
    'victim_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _penaltyCountMeta = const VerificationMeta(
    'penaltyCount',
  );
  @override
  late final GeneratedColumn<int> penaltyCount = GeneratedColumn<int>(
    'penalty_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _rescueKitCountMeta = const VerificationMeta(
    'rescueKitCount',
  );
  @override
  late final GeneratedColumn<int> rescueKitCount = GeneratedColumn<int>(
    'rescue_kit_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _timestampMeta = const VerificationMeta(
    'timestamp',
  );
  @override
  late final GeneratedColumn<DateTime> timestamp = GeneratedColumn<DateTime>(
    'timestamp',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    competitionId,
    teamId,
    mode,
    note,
    checkpointCount,
    victimCount,
    penaltyCount,
    rescueKitCount,
    timestamp,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'observations';
  @override
  VerificationContext validateIntegrity(
    Insertable<Observation> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('competition_id')) {
      context.handle(
        _competitionIdMeta,
        competitionId.isAcceptableOrUnknown(
          data['competition_id']!,
          _competitionIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_competitionIdMeta);
    }
    if (data.containsKey('team_id')) {
      context.handle(
        _teamIdMeta,
        teamId.isAcceptableOrUnknown(data['team_id']!, _teamIdMeta),
      );
    }
    if (data.containsKey('mode')) {
      context.handle(
        _modeMeta,
        mode.isAcceptableOrUnknown(data['mode']!, _modeMeta),
      );
    } else if (isInserting) {
      context.missing(_modeMeta);
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
      );
    }
    if (data.containsKey('checkpoint_count')) {
      context.handle(
        _checkpointCountMeta,
        checkpointCount.isAcceptableOrUnknown(
          data['checkpoint_count']!,
          _checkpointCountMeta,
        ),
      );
    }
    if (data.containsKey('victim_count')) {
      context.handle(
        _victimCountMeta,
        victimCount.isAcceptableOrUnknown(
          data['victim_count']!,
          _victimCountMeta,
        ),
      );
    }
    if (data.containsKey('penalty_count')) {
      context.handle(
        _penaltyCountMeta,
        penaltyCount.isAcceptableOrUnknown(
          data['penalty_count']!,
          _penaltyCountMeta,
        ),
      );
    }
    if (data.containsKey('rescue_kit_count')) {
      context.handle(
        _rescueKitCountMeta,
        rescueKitCount.isAcceptableOrUnknown(
          data['rescue_kit_count']!,
          _rescueKitCountMeta,
        ),
      );
    }
    if (data.containsKey('timestamp')) {
      context.handle(
        _timestampMeta,
        timestamp.isAcceptableOrUnknown(data['timestamp']!, _timestampMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Observation map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Observation(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      competitionId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}competition_id'],
      )!,
      teamId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}team_id'],
      ),
      mode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}mode'],
      )!,
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      ),
      checkpointCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}checkpoint_count'],
      )!,
      victimCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}victim_count'],
      )!,
      penaltyCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}penalty_count'],
      )!,
      rescueKitCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}rescue_kit_count'],
      )!,
      timestamp: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}timestamp'],
      )!,
    );
  }

  @override
  $ObservationsTable createAlias(String alias) {
    return $ObservationsTable(attachedDatabase, alias);
  }
}

class Observation extends DataClass implements Insertable<Observation> {
  final int id;
  final int competitionId;
  final int? teamId;
  final String mode;
  final String? note;
  final int checkpointCount;
  final int victimCount;
  final int penaltyCount;
  final int rescueKitCount;
  final DateTime timestamp;
  const Observation({
    required this.id,
    required this.competitionId,
    this.teamId,
    required this.mode,
    this.note,
    required this.checkpointCount,
    required this.victimCount,
    required this.penaltyCount,
    required this.rescueKitCount,
    required this.timestamp,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['competition_id'] = Variable<int>(competitionId);
    if (!nullToAbsent || teamId != null) {
      map['team_id'] = Variable<int>(teamId);
    }
    map['mode'] = Variable<String>(mode);
    if (!nullToAbsent || note != null) {
      map['note'] = Variable<String>(note);
    }
    map['checkpoint_count'] = Variable<int>(checkpointCount);
    map['victim_count'] = Variable<int>(victimCount);
    map['penalty_count'] = Variable<int>(penaltyCount);
    map['rescue_kit_count'] = Variable<int>(rescueKitCount);
    map['timestamp'] = Variable<DateTime>(timestamp);
    return map;
  }

  ObservationsCompanion toCompanion(bool nullToAbsent) {
    return ObservationsCompanion(
      id: Value(id),
      competitionId: Value(competitionId),
      teamId: teamId == null && nullToAbsent
          ? const Value.absent()
          : Value(teamId),
      mode: Value(mode),
      note: note == null && nullToAbsent ? const Value.absent() : Value(note),
      checkpointCount: Value(checkpointCount),
      victimCount: Value(victimCount),
      penaltyCount: Value(penaltyCount),
      rescueKitCount: Value(rescueKitCount),
      timestamp: Value(timestamp),
    );
  }

  factory Observation.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Observation(
      id: serializer.fromJson<int>(json['id']),
      competitionId: serializer.fromJson<int>(json['competitionId']),
      teamId: serializer.fromJson<int?>(json['teamId']),
      mode: serializer.fromJson<String>(json['mode']),
      note: serializer.fromJson<String?>(json['note']),
      checkpointCount: serializer.fromJson<int>(json['checkpointCount']),
      victimCount: serializer.fromJson<int>(json['victimCount']),
      penaltyCount: serializer.fromJson<int>(json['penaltyCount']),
      rescueKitCount: serializer.fromJson<int>(json['rescueKitCount']),
      timestamp: serializer.fromJson<DateTime>(json['timestamp']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'competitionId': serializer.toJson<int>(competitionId),
      'teamId': serializer.toJson<int?>(teamId),
      'mode': serializer.toJson<String>(mode),
      'note': serializer.toJson<String?>(note),
      'checkpointCount': serializer.toJson<int>(checkpointCount),
      'victimCount': serializer.toJson<int>(victimCount),
      'penaltyCount': serializer.toJson<int>(penaltyCount),
      'rescueKitCount': serializer.toJson<int>(rescueKitCount),
      'timestamp': serializer.toJson<DateTime>(timestamp),
    };
  }

  Observation copyWith({
    int? id,
    int? competitionId,
    Value<int?> teamId = const Value.absent(),
    String? mode,
    Value<String?> note = const Value.absent(),
    int? checkpointCount,
    int? victimCount,
    int? penaltyCount,
    int? rescueKitCount,
    DateTime? timestamp,
  }) => Observation(
    id: id ?? this.id,
    competitionId: competitionId ?? this.competitionId,
    teamId: teamId.present ? teamId.value : this.teamId,
    mode: mode ?? this.mode,
    note: note.present ? note.value : this.note,
    checkpointCount: checkpointCount ?? this.checkpointCount,
    victimCount: victimCount ?? this.victimCount,
    penaltyCount: penaltyCount ?? this.penaltyCount,
    rescueKitCount: rescueKitCount ?? this.rescueKitCount,
    timestamp: timestamp ?? this.timestamp,
  );
  Observation copyWithCompanion(ObservationsCompanion data) {
    return Observation(
      id: data.id.present ? data.id.value : this.id,
      competitionId: data.competitionId.present
          ? data.competitionId.value
          : this.competitionId,
      teamId: data.teamId.present ? data.teamId.value : this.teamId,
      mode: data.mode.present ? data.mode.value : this.mode,
      note: data.note.present ? data.note.value : this.note,
      checkpointCount: data.checkpointCount.present
          ? data.checkpointCount.value
          : this.checkpointCount,
      victimCount: data.victimCount.present
          ? data.victimCount.value
          : this.victimCount,
      penaltyCount: data.penaltyCount.present
          ? data.penaltyCount.value
          : this.penaltyCount,
      rescueKitCount: data.rescueKitCount.present
          ? data.rescueKitCount.value
          : this.rescueKitCount,
      timestamp: data.timestamp.present ? data.timestamp.value : this.timestamp,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Observation(')
          ..write('id: $id, ')
          ..write('competitionId: $competitionId, ')
          ..write('teamId: $teamId, ')
          ..write('mode: $mode, ')
          ..write('note: $note, ')
          ..write('checkpointCount: $checkpointCount, ')
          ..write('victimCount: $victimCount, ')
          ..write('penaltyCount: $penaltyCount, ')
          ..write('rescueKitCount: $rescueKitCount, ')
          ..write('timestamp: $timestamp')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    competitionId,
    teamId,
    mode,
    note,
    checkpointCount,
    victimCount,
    penaltyCount,
    rescueKitCount,
    timestamp,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Observation &&
          other.id == this.id &&
          other.competitionId == this.competitionId &&
          other.teamId == this.teamId &&
          other.mode == this.mode &&
          other.note == this.note &&
          other.checkpointCount == this.checkpointCount &&
          other.victimCount == this.victimCount &&
          other.penaltyCount == this.penaltyCount &&
          other.rescueKitCount == this.rescueKitCount &&
          other.timestamp == this.timestamp);
}

class ObservationsCompanion extends UpdateCompanion<Observation> {
  final Value<int> id;
  final Value<int> competitionId;
  final Value<int?> teamId;
  final Value<String> mode;
  final Value<String?> note;
  final Value<int> checkpointCount;
  final Value<int> victimCount;
  final Value<int> penaltyCount;
  final Value<int> rescueKitCount;
  final Value<DateTime> timestamp;
  const ObservationsCompanion({
    this.id = const Value.absent(),
    this.competitionId = const Value.absent(),
    this.teamId = const Value.absent(),
    this.mode = const Value.absent(),
    this.note = const Value.absent(),
    this.checkpointCount = const Value.absent(),
    this.victimCount = const Value.absent(),
    this.penaltyCount = const Value.absent(),
    this.rescueKitCount = const Value.absent(),
    this.timestamp = const Value.absent(),
  });
  ObservationsCompanion.insert({
    this.id = const Value.absent(),
    required int competitionId,
    this.teamId = const Value.absent(),
    required String mode,
    this.note = const Value.absent(),
    this.checkpointCount = const Value.absent(),
    this.victimCount = const Value.absent(),
    this.penaltyCount = const Value.absent(),
    this.rescueKitCount = const Value.absent(),
    this.timestamp = const Value.absent(),
  }) : competitionId = Value(competitionId),
       mode = Value(mode);
  static Insertable<Observation> custom({
    Expression<int>? id,
    Expression<int>? competitionId,
    Expression<int>? teamId,
    Expression<String>? mode,
    Expression<String>? note,
    Expression<int>? checkpointCount,
    Expression<int>? victimCount,
    Expression<int>? penaltyCount,
    Expression<int>? rescueKitCount,
    Expression<DateTime>? timestamp,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (competitionId != null) 'competition_id': competitionId,
      if (teamId != null) 'team_id': teamId,
      if (mode != null) 'mode': mode,
      if (note != null) 'note': note,
      if (checkpointCount != null) 'checkpoint_count': checkpointCount,
      if (victimCount != null) 'victim_count': victimCount,
      if (penaltyCount != null) 'penalty_count': penaltyCount,
      if (rescueKitCount != null) 'rescue_kit_count': rescueKitCount,
      if (timestamp != null) 'timestamp': timestamp,
    });
  }

  ObservationsCompanion copyWith({
    Value<int>? id,
    Value<int>? competitionId,
    Value<int?>? teamId,
    Value<String>? mode,
    Value<String?>? note,
    Value<int>? checkpointCount,
    Value<int>? victimCount,
    Value<int>? penaltyCount,
    Value<int>? rescueKitCount,
    Value<DateTime>? timestamp,
  }) {
    return ObservationsCompanion(
      id: id ?? this.id,
      competitionId: competitionId ?? this.competitionId,
      teamId: teamId ?? this.teamId,
      mode: mode ?? this.mode,
      note: note ?? this.note,
      checkpointCount: checkpointCount ?? this.checkpointCount,
      victimCount: victimCount ?? this.victimCount,
      penaltyCount: penaltyCount ?? this.penaltyCount,
      rescueKitCount: rescueKitCount ?? this.rescueKitCount,
      timestamp: timestamp ?? this.timestamp,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (competitionId.present) {
      map['competition_id'] = Variable<int>(competitionId.value);
    }
    if (teamId.present) {
      map['team_id'] = Variable<int>(teamId.value);
    }
    if (mode.present) {
      map['mode'] = Variable<String>(mode.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (checkpointCount.present) {
      map['checkpoint_count'] = Variable<int>(checkpointCount.value);
    }
    if (victimCount.present) {
      map['victim_count'] = Variable<int>(victimCount.value);
    }
    if (penaltyCount.present) {
      map['penalty_count'] = Variable<int>(penaltyCount.value);
    }
    if (rescueKitCount.present) {
      map['rescue_kit_count'] = Variable<int>(rescueKitCount.value);
    }
    if (timestamp.present) {
      map['timestamp'] = Variable<DateTime>(timestamp.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ObservationsCompanion(')
          ..write('id: $id, ')
          ..write('competitionId: $competitionId, ')
          ..write('teamId: $teamId, ')
          ..write('mode: $mode, ')
          ..write('note: $note, ')
          ..write('checkpointCount: $checkpointCount, ')
          ..write('victimCount: $victimCount, ')
          ..write('penaltyCount: $penaltyCount, ')
          ..write('rescueKitCount: $rescueKitCount, ')
          ..write('timestamp: $timestamp')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $CompetitionsTable competitions = $CompetitionsTable(this);
  late final $TeamsTable teams = $TeamsTable(this);
  late final $ObservationsTable observations = $ObservationsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    competitions,
    teams,
    observations,
  ];
}

typedef $$CompetitionsTableCreateCompanionBuilder =
    CompetitionsCompanion Function({
      Value<int> id,
      required String name,
      required String league,
      required String arena,
      required String shift,
    });
typedef $$CompetitionsTableUpdateCompanionBuilder =
    CompetitionsCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<String> league,
      Value<String> arena,
      Value<String> shift,
    });

class $$CompetitionsTableFilterComposer
    extends Composer<_$AppDatabase, $CompetitionsTable> {
  $$CompetitionsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get league => $composableBuilder(
    column: $table.league,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get arena => $composableBuilder(
    column: $table.arena,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get shift => $composableBuilder(
    column: $table.shift,
    builder: (column) => ColumnFilters(column),
  );
}

class $$CompetitionsTableOrderingComposer
    extends Composer<_$AppDatabase, $CompetitionsTable> {
  $$CompetitionsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get league => $composableBuilder(
    column: $table.league,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get arena => $composableBuilder(
    column: $table.arena,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get shift => $composableBuilder(
    column: $table.shift,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CompetitionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $CompetitionsTable> {
  $$CompetitionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get league =>
      $composableBuilder(column: $table.league, builder: (column) => column);

  GeneratedColumn<String> get arena =>
      $composableBuilder(column: $table.arena, builder: (column) => column);

  GeneratedColumn<String> get shift =>
      $composableBuilder(column: $table.shift, builder: (column) => column);
}

class $$CompetitionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CompetitionsTable,
          Competition,
          $$CompetitionsTableFilterComposer,
          $$CompetitionsTableOrderingComposer,
          $$CompetitionsTableAnnotationComposer,
          $$CompetitionsTableCreateCompanionBuilder,
          $$CompetitionsTableUpdateCompanionBuilder,
          (
            Competition,
            BaseReferences<_$AppDatabase, $CompetitionsTable, Competition>,
          ),
          Competition,
          PrefetchHooks Function()
        > {
  $$CompetitionsTableTableManager(_$AppDatabase db, $CompetitionsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CompetitionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CompetitionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CompetitionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> league = const Value.absent(),
                Value<String> arena = const Value.absent(),
                Value<String> shift = const Value.absent(),
              }) => CompetitionsCompanion(
                id: id,
                name: name,
                league: league,
                arena: arena,
                shift: shift,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                required String league,
                required String arena,
                required String shift,
              }) => CompetitionsCompanion.insert(
                id: id,
                name: name,
                league: league,
                arena: arena,
                shift: shift,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$CompetitionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CompetitionsTable,
      Competition,
      $$CompetitionsTableFilterComposer,
      $$CompetitionsTableOrderingComposer,
      $$CompetitionsTableAnnotationComposer,
      $$CompetitionsTableCreateCompanionBuilder,
      $$CompetitionsTableUpdateCompanionBuilder,
      (
        Competition,
        BaseReferences<_$AppDatabase, $CompetitionsTable, Competition>,
      ),
      Competition,
      PrefetchHooks Function()
    >;
typedef $$TeamsTableCreateCompanionBuilder =
    TeamsCompanion Function({
      Value<int> id,
      required int competitionId,
      required String name,
      required int number,
      required String country,
      Value<int?> table,
    });
typedef $$TeamsTableUpdateCompanionBuilder =
    TeamsCompanion Function({
      Value<int> id,
      Value<int> competitionId,
      Value<String> name,
      Value<int> number,
      Value<String> country,
      Value<int?> table,
    });

class $$TeamsTableFilterComposer extends Composer<_$AppDatabase, $TeamsTable> {
  $$TeamsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get competitionId => $composableBuilder(
    column: $table.competitionId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get number => $composableBuilder(
    column: $table.number,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get country => $composableBuilder(
    column: $table.country,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get table => $composableBuilder(
    column: $table.table,
    builder: (column) => ColumnFilters(column),
  );
}

class $$TeamsTableOrderingComposer
    extends Composer<_$AppDatabase, $TeamsTable> {
  $$TeamsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get competitionId => $composableBuilder(
    column: $table.competitionId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get number => $composableBuilder(
    column: $table.number,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get country => $composableBuilder(
    column: $table.country,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get table => $composableBuilder(
    column: $table.table,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$TeamsTableAnnotationComposer
    extends Composer<_$AppDatabase, $TeamsTable> {
  $$TeamsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get competitionId => $composableBuilder(
    column: $table.competitionId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<int> get number =>
      $composableBuilder(column: $table.number, builder: (column) => column);

  GeneratedColumn<String> get country =>
      $composableBuilder(column: $table.country, builder: (column) => column);

  GeneratedColumn<int> get table =>
      $composableBuilder(column: $table.table, builder: (column) => column);
}

class $$TeamsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TeamsTable,
          Team,
          $$TeamsTableFilterComposer,
          $$TeamsTableOrderingComposer,
          $$TeamsTableAnnotationComposer,
          $$TeamsTableCreateCompanionBuilder,
          $$TeamsTableUpdateCompanionBuilder,
          (Team, BaseReferences<_$AppDatabase, $TeamsTable, Team>),
          Team,
          PrefetchHooks Function()
        > {
  $$TeamsTableTableManager(_$AppDatabase db, $TeamsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TeamsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TeamsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TeamsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> competitionId = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<int> number = const Value.absent(),
                Value<String> country = const Value.absent(),
                Value<int?> table = const Value.absent(),
              }) => TeamsCompanion(
                id: id,
                competitionId: competitionId,
                name: name,
                number: number,
                country: country,
                table: table,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int competitionId,
                required String name,
                required int number,
                required String country,
                Value<int?> table = const Value.absent(),
              }) => TeamsCompanion.insert(
                id: id,
                competitionId: competitionId,
                name: name,
                number: number,
                country: country,
                table: table,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$TeamsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TeamsTable,
      Team,
      $$TeamsTableFilterComposer,
      $$TeamsTableOrderingComposer,
      $$TeamsTableAnnotationComposer,
      $$TeamsTableCreateCompanionBuilder,
      $$TeamsTableUpdateCompanionBuilder,
      (Team, BaseReferences<_$AppDatabase, $TeamsTable, Team>),
      Team,
      PrefetchHooks Function()
    >;
typedef $$ObservationsTableCreateCompanionBuilder =
    ObservationsCompanion Function({
      Value<int> id,
      required int competitionId,
      Value<int?> teamId,
      required String mode,
      Value<String?> note,
      Value<int> checkpointCount,
      Value<int> victimCount,
      Value<int> penaltyCount,
      Value<int> rescueKitCount,
      Value<DateTime> timestamp,
    });
typedef $$ObservationsTableUpdateCompanionBuilder =
    ObservationsCompanion Function({
      Value<int> id,
      Value<int> competitionId,
      Value<int?> teamId,
      Value<String> mode,
      Value<String?> note,
      Value<int> checkpointCount,
      Value<int> victimCount,
      Value<int> penaltyCount,
      Value<int> rescueKitCount,
      Value<DateTime> timestamp,
    });

class $$ObservationsTableFilterComposer
    extends Composer<_$AppDatabase, $ObservationsTable> {
  $$ObservationsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get competitionId => $composableBuilder(
    column: $table.competitionId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get teamId => $composableBuilder(
    column: $table.teamId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get mode => $composableBuilder(
    column: $table.mode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get checkpointCount => $composableBuilder(
    column: $table.checkpointCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get victimCount => $composableBuilder(
    column: $table.victimCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get penaltyCount => $composableBuilder(
    column: $table.penaltyCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get rescueKitCount => $composableBuilder(
    column: $table.rescueKitCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get timestamp => $composableBuilder(
    column: $table.timestamp,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ObservationsTableOrderingComposer
    extends Composer<_$AppDatabase, $ObservationsTable> {
  $$ObservationsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get competitionId => $composableBuilder(
    column: $table.competitionId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get teamId => $composableBuilder(
    column: $table.teamId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get mode => $composableBuilder(
    column: $table.mode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get checkpointCount => $composableBuilder(
    column: $table.checkpointCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get victimCount => $composableBuilder(
    column: $table.victimCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get penaltyCount => $composableBuilder(
    column: $table.penaltyCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get rescueKitCount => $composableBuilder(
    column: $table.rescueKitCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get timestamp => $composableBuilder(
    column: $table.timestamp,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ObservationsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ObservationsTable> {
  $$ObservationsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get competitionId => $composableBuilder(
    column: $table.competitionId,
    builder: (column) => column,
  );

  GeneratedColumn<int> get teamId =>
      $composableBuilder(column: $table.teamId, builder: (column) => column);

  GeneratedColumn<String> get mode =>
      $composableBuilder(column: $table.mode, builder: (column) => column);

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  GeneratedColumn<int> get checkpointCount => $composableBuilder(
    column: $table.checkpointCount,
    builder: (column) => column,
  );

  GeneratedColumn<int> get victimCount => $composableBuilder(
    column: $table.victimCount,
    builder: (column) => column,
  );

  GeneratedColumn<int> get penaltyCount => $composableBuilder(
    column: $table.penaltyCount,
    builder: (column) => column,
  );

  GeneratedColumn<int> get rescueKitCount => $composableBuilder(
    column: $table.rescueKitCount,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get timestamp =>
      $composableBuilder(column: $table.timestamp, builder: (column) => column);
}

class $$ObservationsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ObservationsTable,
          Observation,
          $$ObservationsTableFilterComposer,
          $$ObservationsTableOrderingComposer,
          $$ObservationsTableAnnotationComposer,
          $$ObservationsTableCreateCompanionBuilder,
          $$ObservationsTableUpdateCompanionBuilder,
          (
            Observation,
            BaseReferences<_$AppDatabase, $ObservationsTable, Observation>,
          ),
          Observation,
          PrefetchHooks Function()
        > {
  $$ObservationsTableTableManager(_$AppDatabase db, $ObservationsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ObservationsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ObservationsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ObservationsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> competitionId = const Value.absent(),
                Value<int?> teamId = const Value.absent(),
                Value<String> mode = const Value.absent(),
                Value<String?> note = const Value.absent(),
                Value<int> checkpointCount = const Value.absent(),
                Value<int> victimCount = const Value.absent(),
                Value<int> penaltyCount = const Value.absent(),
                Value<int> rescueKitCount = const Value.absent(),
                Value<DateTime> timestamp = const Value.absent(),
              }) => ObservationsCompanion(
                id: id,
                competitionId: competitionId,
                teamId: teamId,
                mode: mode,
                note: note,
                checkpointCount: checkpointCount,
                victimCount: victimCount,
                penaltyCount: penaltyCount,
                rescueKitCount: rescueKitCount,
                timestamp: timestamp,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int competitionId,
                Value<int?> teamId = const Value.absent(),
                required String mode,
                Value<String?> note = const Value.absent(),
                Value<int> checkpointCount = const Value.absent(),
                Value<int> victimCount = const Value.absent(),
                Value<int> penaltyCount = const Value.absent(),
                Value<int> rescueKitCount = const Value.absent(),
                Value<DateTime> timestamp = const Value.absent(),
              }) => ObservationsCompanion.insert(
                id: id,
                competitionId: competitionId,
                teamId: teamId,
                mode: mode,
                note: note,
                checkpointCount: checkpointCount,
                victimCount: victimCount,
                penaltyCount: penaltyCount,
                rescueKitCount: rescueKitCount,
                timestamp: timestamp,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ObservationsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ObservationsTable,
      Observation,
      $$ObservationsTableFilterComposer,
      $$ObservationsTableOrderingComposer,
      $$ObservationsTableAnnotationComposer,
      $$ObservationsTableCreateCompanionBuilder,
      $$ObservationsTableUpdateCompanionBuilder,
      (
        Observation,
        BaseReferences<_$AppDatabase, $ObservationsTable, Observation>,
      ),
      Observation,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$CompetitionsTableTableManager get competitions =>
      $$CompetitionsTableTableManager(_db, _db.competitions);
  $$TeamsTableTableManager get teams =>
      $$TeamsTableTableManager(_db, _db.teams);
  $$ObservationsTableTableManager get observations =>
      $$ObservationsTableTableManager(_db, _db.observations);
}
