import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'database.g.dart';

// ─── Content tables (filled by ContentLoader on first run) ────────────────

@DataClassName('DomainRow')
class Domains extends Table {
  TextColumn get id => text()();
  TextColumn get slug => text()();
  TextColumn get name => text()();
  TextColumn get blurb => text()();
  TextColumn get accentColor => text()();
  TextColumn get iconKey => text()();
  IntColumn get sortOrder => integer().withDefault(const Constant(0))();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

@DataClassName('ModuleRow')
class Modules extends Table {
  TextColumn get id => text()();
  TextColumn get domainId => text().references(Domains, #id)();
  IntColumn get sortOrder => integer()();
  TextColumn get title => text()();
  TextColumn get blurb => text()();
  TextColumn get prerequisiteIdsJson =>
      text().withDefault(const Constant('[]'))();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

@DataClassName('TopicRow')
class Topics extends Table {
  TextColumn get id => text()();
  TextColumn get moduleId => text().references(Modules, #id)();
  IntColumn get sortOrder => integer()();
  TextColumn get title => text()();
  TextColumn get conceptMd => text()();
  TextColumn get useCaseMd => text()();
  TextColumn get walkthroughBlocksJson => text()();
  IntColumn get estMinutes => integer().withDefault(const Constant(3))();
  TextColumn get tagsJson => text().withDefault(const Constant('[]'))();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

/// One row per concrete exercise. Shape varies by [kind] — payload is JSON
/// matching the freezed Exercise sub-types' to/fromJson contract.
@DataClassName('ExerciseRow')
class Exercises extends Table {
  TextColumn get id => text()();
  TextColumn get topicId => text().references(Topics, #id)();
  TextColumn get kind => text()();
  TextColumn get payloadJson => text()();
  IntColumn get difficulty => integer().withDefault(const Constant(2))();
  TextColumn get tagsJson => text().withDefault(const Constant('[]'))();
  IntColumn get sortOrder => integer().withDefault(const Constant(0))();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

// ─── User-state tables (mutated as the user practices) ────────────────────

@DataClassName('AttemptRow')
class ExerciseAttempts extends Table {
  TextColumn get id => text()();
  TextColumn get exerciseId => text()();
  TextColumn get topicId => text()();
  BoolColumn get isCorrect => boolean()();
  IntColumn get timeMs => integer()();
  DateTimeColumn get attemptedAt => dateTime()();
  TextColumn get response => text().nullable()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

@DataClassName('ProfileRow')
class UserProfileT extends Table {
  TextColumn get id => text().withDefault(const Constant('user'))();
  TextColumn get displayName => text().nullable()();
  TextColumn get themePref => text().withDefault(const Constant('system'))();
  IntColumn get dailyGoalLessons =>
      integer().withDefault(const Constant(2))();
  BoolColumn get sound => boolean().withDefault(const Constant(true))();
  BoolColumn get haptics => boolean().withDefault(const Constant(true))();
  DateTimeColumn get createdAt => dateTime().nullable()();
  DateTimeColumn get seededAt => dateTime().nullable()();
  TextColumn get selectedDomainSlugsJson =>
      text().withDefault(const Constant('[]'))();
  TextColumn get skillLevelsJson =>
      text().withDefault(const Constant('{}'))();
  IntColumn get totalXp => integer().withDefault(const Constant(0))();
  IntColumn get currentStreak => integer().withDefault(const Constant(0))();
  IntColumn get longestStreak => integer().withDefault(const Constant(0))();
  DateTimeColumn get lastActiveDate => dateTime().nullable()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

@DataClassName('ProgressRow')
class UserProgressT extends Table {
  TextColumn get topicId => text()();
  IntColumn get masteryLevel => integer().withDefault(const Constant(0))();
  IntColumn get totalAttempts => integer().withDefault(const Constant(0))();
  IntColumn get correctAttempts =>
      integer().withDefault(const Constant(0))();
  DateTimeColumn get lastAttemptAt => dateTime().nullable()();

  @override
  Set<Column<Object>> get primaryKey => {topicId};
}

@DataClassName('SrsRow')
class SrsScheduleT extends Table {
  TextColumn get topicId => text()();
  RealColumn get easiness => real().withDefault(const Constant(2.5))();
  IntColumn get intervalDays => integer().withDefault(const Constant(0))();
  IntColumn get repetitions => integer().withDefault(const Constant(0))();
  DateTimeColumn get dueAt => dateTime().nullable()();

  @override
  Set<Column<Object>> get primaryKey => {topicId};
}

// ─── Database ─────────────────────────────────────────────────────────────

@DriftDatabase(
  tables: <Type>[
    Domains,
    Modules,
    Topics,
    Exercises,
    ExerciseAttempts,
    UserProfileT,
    UserProgressT,
    SrsScheduleT,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor])
      : super(executor ?? driftDatabase(
              name: 'tangent',
              web: DriftWebOptions(
                sqlite3Wasm: Uri.parse('sqlite3.wasm'),
                driftWorker: Uri.parse('drift_worker.js'),
              ),
            ));

  /// In-memory constructor for tests.
  AppDatabase.memory() : super(driftDatabase(name: 'tangent_test'));

  @override
  int get schemaVersion => 2;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onCreate: (Migrator m) => m.createAll(),
        onUpgrade: (Migrator m, int from, int to) async {
          if (from < 2) {
            await m.addColumn(userProfileT, userProfileT.totalXp);
            await m.addColumn(userProfileT, userProfileT.currentStreak);
            await m.addColumn(userProfileT, userProfileT.longestStreak);
            await m.addColumn(userProfileT, userProfileT.lastActiveDate);
          }
        },
      );
}

@Riverpod(keepAlive: true)
AppDatabase appDatabase(Ref ref) {
  final AppDatabase db = AppDatabase();
  ref.onDispose(db.close);
  return db;
}
