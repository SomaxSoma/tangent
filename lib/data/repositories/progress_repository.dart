import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../core/constants/gamification.dart';
import '../db/database.dart';
import '../models/attempt.dart';
import '../models/progress.dart';
import 'profile_repository.dart';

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

  Future<List<UserProgress>> all() async {
    final List<ProgressRow> rows = await _db.select(_db.userProgressT).get();
    return rows.map(_toProgress).toList();
  }

  /// XP earned today, derived from [UserProgress.lastAttemptAt]. Counts
  /// topics that completed at least one lesson session in the calendar day,
  /// each worth [kXpPerLesson]. Approximation that matches what we actually
  /// award at lesson completion (vs. raw attempt counts).
  Future<int> xpEarnedToday({DateTime? now}) async {
    final DateTime n = now ?? DateTime.now();
    final DateTime start = DateTime(n.year, n.month, n.day);
    final List<ProgressRow> rows = await (_db.select(_db.userProgressT)
          ..where(($UserProgressTTable p) =>
              p.lastAttemptAt.isBiggerOrEqualValue(start)))
        .get();
    return rows.length * kXpPerLesson;
  }

  /// Distinct calendar days with at least one attempt in the trailing
  /// [days] window. Used by Progress's streak calendar.
  Future<Set<DateTime>> activeDaysSince({int days = 14}) async {
    final DateTime cutoff =
        DateTime.now().subtract(Duration(days: days));
    final List<AttemptRow> rows = await (_db.select(_db.exerciseAttempts)
          ..where(($ExerciseAttemptsTable a) =>
              a.attemptedAt.isBiggerOrEqualValue(cutoff)))
        .get();
    return <DateTime>{
      for (final AttemptRow r in rows)
        DateTime(r.attemptedAt.year, r.attemptedAt.month, r.attemptedAt.day),
    };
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

/// Map of topicId -> [UserProgress] for every topic the user has touched.
/// Re-fetches when the profile changes (lesson completion invalidates the
/// profile, which also invalidates this).
@riverpod
Future<Map<String, UserProgress>> allProgress(Ref ref) async {
  // Subscribe to profile updates so this rebuilds after lesson completion.
  ref.watch(currentProfileProvider);
  final List<UserProgress> rows =
      await ref.watch(progressRepositoryProvider).all();
  return <String, UserProgress>{
    for (final UserProgress p in rows) p.topicId: p,
  };
}

/// XP earned today, recomputed when profile changes (lesson completion).
@riverpod
Future<int> xpEarnedToday(Ref ref) {
  ref.watch(currentProfileProvider);
  return ref.watch(progressRepositoryProvider).xpEarnedToday();
}

/// Set of calendar days with activity in the trailing 14 days.
@riverpod
Future<Set<DateTime>> activeDays(Ref ref) {
  ref.watch(currentProfileProvider);
  return ref.watch(progressRepositoryProvider).activeDaysSince();
}

/// Recent incorrect attempts (most recent first), deduped by topic so the
/// feed surfaces unique weak spots rather than flooding from one topic.
@riverpod
Future<List<ExerciseAttempt>> recentMistakes(Ref ref, {int limit = 10}) async {
  ref.watch(currentProfileProvider);
  final List<ExerciseAttempt> raw =
      await ref.watch(progressRepositoryProvider).recentMistakes(limit: 50);
  final Set<String> seen = <String>{};
  final List<ExerciseAttempt> out = <ExerciseAttempt>[];
  for (final ExerciseAttempt a in raw) {
    if (!seen.add(a.topicId)) continue;
    out.add(a);
    if (out.length >= limit) break;
  }
  return out;
}
