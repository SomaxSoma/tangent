import 'package:flutter_test/flutter_test.dart';
import 'package:tangent/data/models/srs_schedule.dart';
import 'package:tangent/data/srs/sm2.dart';

void main() {
  group('qualityFromAccuracy', () {
    test('>=0.9 → 5', () {
      expect(qualityFromAccuracy(1.0), 5);
      expect(qualityFromAccuracy(0.9), 5);
    });
    test('[0.6, 0.9) → 3', () {
      expect(qualityFromAccuracy(0.6), 3);
      expect(qualityFromAccuracy(0.85), 3);
    });
    test('<0.6 → 1', () {
      expect(qualityFromAccuracy(0.59), 1);
      expect(qualityFromAccuracy(0.0), 1);
    });
  });

  group('masteryDeltaFor', () {
    test('>=0.9 → +1', () => expect(masteryDeltaFor(0.95), 1));
    test('mid → 0', () => expect(masteryDeltaFor(0.7), 0));
    test('<0.6 → -1', () => expect(masteryDeltaFor(0.3), -1));
  });

  group('nextSchedule (SM-2)', () {
    final DateTime now = DateTime(2026, 5, 1);

    test('first pass, quality 5: interval=1, reps=1, easiness ↑', () {
      final SrsSchedule prev = SrsSchedule(topicId: 't1');
      final SrsSchedule next = nextSchedule(prev, 5, now: now);
      expect(next.repetitions, 1);
      expect(next.intervalDays, 1);
      expect(next.dueAt, now.add(const Duration(days: 1)));
      expect(next.easiness, greaterThan(prev.easiness));
    });

    test('second pass, quality 5: interval=6, reps=2', () {
      final SrsSchedule prev = SrsSchedule(
        topicId: 't1',
        repetitions: 1,
        intervalDays: 1,
        easiness: 2.6,
      );
      final SrsSchedule next = nextSchedule(prev, 5, now: now);
      expect(next.repetitions, 2);
      expect(next.intervalDays, 6);
      expect(next.dueAt, now.add(const Duration(days: 6)));
    });

    test('third pass uses interval × easiness', () {
      final SrsSchedule prev = SrsSchedule(
        topicId: 't1',
        repetitions: 2,
        intervalDays: 6,
        easiness: 2.5,
      );
      final SrsSchedule next = nextSchedule(prev, 5, now: now);
      // 6 * 2.5 = 15; easiness goes up slightly with quality 5
      expect(next.repetitions, 3);
      expect(next.intervalDays, 15);
    });

    test('quality < 3 resets repetitions and interval to 1', () {
      final SrsSchedule prev = SrsSchedule(
        topicId: 't1',
        repetitions: 5,
        intervalDays: 30,
        easiness: 2.4,
      );
      final SrsSchedule next = nextSchedule(prev, 1, now: now);
      expect(next.repetitions, 0);
      expect(next.intervalDays, 1);
      expect(next.dueAt, now.add(const Duration(days: 1)));
      // Easiness preserved on fail (we don't punish twice — interval is the punishment).
      expect(next.easiness, prev.easiness);
    });

    test('easiness floor is 1.3', () {
      final SrsSchedule prev = SrsSchedule(topicId: 't1', easiness: 1.4);
      // Quality 3 nudges easiness down by ~(0.1 - 2*(0.12)) = -0.14, hitting floor.
      final SrsSchedule next = nextSchedule(prev, 3, now: now);
      expect(next.easiness, greaterThanOrEqualTo(1.3));
    });

    test('interval cap respected', () {
      final SrsSchedule prev = SrsSchedule(
        topicId: 't1',
        repetitions: 10,
        intervalDays: 200,
        easiness: 2.5,
      );
      final SrsSchedule next = nextSchedule(prev, 5, now: now);
      expect(next.intervalDays, lessThanOrEqualTo(180));
    });
  });
}
