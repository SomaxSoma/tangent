import '../models/srs_schedule.dart';

/// Maximum interval cap (days). Prevents one-shot perfect runs from pushing
/// reviews a year out. Roughly "if you've been getting it right for ~6 months,
/// we don't need to test you again until next year".
const int _maxIntervalDays = 180;

/// Simplified SM-2.
///
/// [quality] is on the canonical 0..5 scale. <3 is a fail (recall not strong
/// enough); >=3 is a pass.
///
/// Returns the next [SrsSchedule] for [prev]. [now] is injected for tests.
SrsSchedule nextSchedule(SrsSchedule prev, int quality, {DateTime? now}) {
  final DateTime base = now ?? DateTime.now();
  final int q = quality.clamp(0, 5);

  if (q < 3) {
    return SrsSchedule(
      topicId: prev.topicId,
      easiness: prev.easiness,
      intervalDays: 1,
      repetitions: 0,
      dueAt: base.add(const Duration(days: 1)),
    );
  }

  final int newRep = prev.repetitions + 1;
  final int newInterval;
  if (newRep == 1) {
    newInterval = 1;
  } else if (newRep == 2) {
    newInterval = 6;
  } else {
    newInterval = (prev.intervalDays * prev.easiness)
        .round()
        .clamp(1, _maxIntervalDays);
  }

  // Easiness factor — clamped to [1.3, 3.0].
  final double newEasiness = (prev.easiness +
          (0.1 - (5 - q) * (0.08 + (5 - q) * 0.02)))
      .clamp(1.3, 3.0);

  return SrsSchedule(
    topicId: prev.topicId,
    easiness: newEasiness,
    intervalDays: newInterval,
    repetitions: newRep,
    dueAt: base.add(Duration(days: newInterval)),
  );
}

/// Maps lesson accuracy (0..1) to SM-2 quality. Three buckets:
///   accuracy >= 0.9 → 5  (great recall)
///   0.6 <= a < 0.9   → 3  (passable recall)
///   a < 0.6         → 1  (fail; reset interval)
int qualityFromAccuracy(double accuracy) {
  if (accuracy >= 0.9) return 5;
  if (accuracy >= 0.6) return 3;
  return 1;
}

/// Mastery delta for [UserProgress.masteryLevel]. Same buckets as
/// [qualityFromAccuracy] but mapped to {-1, 0, +1}.
int masteryDeltaFor(double accuracy) {
  if (accuracy >= 0.9) return 1;
  if (accuracy < 0.6) return -1;
  return 0;
}
