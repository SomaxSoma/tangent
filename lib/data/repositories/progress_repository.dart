import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../db/database.dart';
import '../models/attempt.dart';
import '../models/progress.dart';

part 'progress_repository.g.dart';

class ProgressRepository {
  ProgressRepository(this._db);
  final AppDatabase _db;

  Future<UserProgress> getOrInit(String topicId) async {
    final ProgressRow? row = await (_db.select(_db.userProgressT)
          ..where(($UserProgressTTable p) => p.topicId.equals(topicId)))
        .getSingleOrNull();
    if (row == null) return UserProgress(topicId: topicId);
    return _toProgress(row);
  }

  Future<List<UserProgress>> allByTopicIds(List<String> topicIds) async {
    if (topicIds.isEmpty) return const <UserProgress>[];
    final List<ProgressRow> rows = await (_db.select(_db.userProgressT)
          ..where(($UserProgressTTable p) => p.topicId.isIn(topicIds)))
        .get();
    return rows.map(_toProgress).toList();
  }

  Future<void> upsert(UserProgress p) =>
      _db.into(_db.userProgressT).insertOnConflictUpdate(
            UserProgressTCompanion.insert(
              topicId: p.topicId,
              masteryLevel: Value<int>(p.masteryLevel),
              totalAttempts: Value<int>(p.totalAttempts),
              correctAttempts: Value<int>(p.correctAttempts),
              lastAttemptAt: Value<DateTime?>(p.lastAttemptAt),
            ),
          );

  Future<void> recordAttempt(ExerciseAttempt a) =>
      _db.into(_db.exerciseAttempts).insert(
            ExerciseAttemptsCompanion.insert(
              id: a.id,
              exerciseId: a.exerciseId,
              topicId: a.topicId,
              isCorrect: a.isCorrect,
              timeMs: a.timeMs,
              attemptedAt: a.attemptedAt,
              response: Value<String?>(a.response),
            ),
          );

  /// Inserts a batch of attempts in one transaction. Skips rows whose `id`
  /// collides with an existing row (idempotent; supports retry on flaky
  /// network later).
  Future<void> recordAttempts(List<ExerciseAttempt> attempts) async {
    if (attempts.isEmpty) return;
    await _db.batch((Batch b) {
      for (final ExerciseAttempt a in attempts) {
        b.insert(
          _db.exerciseAttempts,
          ExerciseAttemptsCompanion.insert(
            id: a.id,
            exerciseId: a.exerciseId,
            topicId: a.topicId,
            isCorrect: a.isCorrect,
            timeMs: a.timeMs,
            attemptedAt: a.attemptedAt,
            response: Value<String?>(a.response),
          ),
          mode: InsertMode.insertOrIgnore,
        );
      }
    });
  }

  /// Applies the outcome of one lesson session to [UserProgress] for
  /// [topicId]: bumps mastery by [delta] (clamped 0..3), increments attempt
  /// counters, sets `lastAttemptAt` to now.
  Future<void> applyLessonOutcome({
    required String topicId,
    required int delta,
    required int correctInSession,
    required int totalInSession,
  }) async {
    final UserProgress current = await getOrInit(topicId);
    final UserProgress updated = UserProgress(
      topicId: topicId,
      masteryLevel: (current.masteryLevel + delta).clamp(0, 3),
      totalAttempts: current.totalAttempts + totalInSession,
      correctAttempts: current.correctAttempts + correctInSession,
      lastAttemptAt: DateTime.now(),
    );
    await upsert(updated);
  }

  Future<List<ExerciseAttempt>> recentMistakes({int limit = 20}) async {
    final List<AttemptRow> rows = await (_db.select(_db.exerciseAttempts)
          ..where(($ExerciseAttemptsTable a) => a.isCorrect.equals(false))
          ..orderBy(<OrderClauseGenerator<$ExerciseAttemptsTable>>[
            (a) => OrderingTerm.desc(a.attemptedAt),
          ])
          ..limit(limit))
        .get();
    return rows.map(_toAttempt).toList();
  }

  UserProgress _toProgress(ProgressRow r) => UserProgress(
        topicId: r.topicId,
        masteryLevel: r.masteryLevel,
        totalAttempts: r.totalAttempts,
        correctAttempts: r.correctAttempts,
        lastAttemptAt: r.lastAttemptAt,
      );

  ExerciseAttempt _toAttempt(AttemptRow r) => ExerciseAttempt(
        id: r.id,
        exerciseId: r.exerciseId,
        topicId: r.topicId,
        isCorrect: r.isCorrect,
        timeMs: r.timeMs,
        attemptedAt: r.attemptedAt,
        response: r.response,
      );
}

@Riverpod(keepAlive: true)
ProgressRepository progressRepository(Ref ref) =>
    ProgressRepository(ref.watch(appDatabaseProvider));
