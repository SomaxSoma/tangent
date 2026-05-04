import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../db/database.dart';
import '../models/srs_schedule.dart';
import '../srs/sm2.dart';

part 'srs_repository.g.dart';

class SrsRepository {
  SrsRepository(this._db);
  final AppDatabase _db;

  Future<SrsSchedule> getOrInit(String topicId) async {
    final SrsRow? row = await (_db.select(_db.srsScheduleT)
          ..where(($SrsScheduleTTable s) => s.topicId.equals(topicId)))
        .getSingleOrNull();
    if (row == null) return SrsSchedule(topicId: topicId);
    return _toSchedule(row);
  }

  Future<void> upsert(SrsSchedule s) =>
      _db.into(_db.srsScheduleT).insertOnConflictUpdate(
            SrsScheduleTCompanion.insert(
              topicId: s.topicId,
              easiness: Value<double>(s.easiness),
              intervalDays: Value<int>(s.intervalDays),
              repetitions: Value<int>(s.repetitions),
              dueAt: Value<DateTime?>(s.dueAt),
            ),
          );

  /// Records a lesson outcome by SM-2 [quality] (0..5). Reads the current
  /// schedule (or initializes one), runs the SM-2 step, and persists.
  Future<void> applyOutcome(String topicId, int quality) async {
    final SrsSchedule prev = await getOrInit(topicId);
    final SrsSchedule next = nextSchedule(prev, quality);
    await upsert(next);
  }

  /// Topics whose SRS schedule is due now-or-earlier (or never scheduled),
  /// ascending by [SrsSchedule.dueAt]. NULLs first so brand-new topics
  /// surface immediately after their first study.
  Future<List<String>> dueTopicIds({int limit = 5}) async {
    final DateTime now = DateTime.now();
    final List<SrsRow> rows = await (_db.select(_db.srsScheduleT)
          ..where(($SrsScheduleTTable s) =>
              s.dueAt.isSmallerOrEqualValue(now) | s.dueAt.isNull())
          ..orderBy(<OrderClauseGenerator<$SrsScheduleTTable>>[
            (s) => OrderingTerm.asc(s.dueAt),
          ])
          ..limit(limit))
        .get();
    return rows.map((SrsRow r) => r.topicId).toList();
  }

  SrsSchedule _toSchedule(SrsRow r) => SrsSchedule(
        topicId: r.topicId,
        easiness: r.easiness,
        intervalDays: r.intervalDays,
        repetitions: r.repetitions,
        dueAt: r.dueAt,
      );
}

@Riverpod(keepAlive: true)
SrsRepository srsRepository(Ref ref) =>
    SrsRepository(ref.watch(appDatabaseProvider));
