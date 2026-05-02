import 'package:freezed_annotation/freezed_annotation.dart';

part 'srs_schedule.freezed.dart';
part 'srs_schedule.g.dart';

/// Spaced repetition state per topic. Simplified SM-2:
/// next interval grows with [easiness] on quality 4-5, stays/shrinks on 0-3.
/// [dueAt] null means never scheduled (treat as due now after first study).
@freezed
abstract class SrsSchedule with _$SrsSchedule {
  const factory SrsSchedule({
    required String topicId,
    @Default(2.5) double easiness,
    @Default(0) int intervalDays,
    @Default(0) int repetitions,
    DateTime? dueAt,
  }) = _SrsSchedule;

  factory SrsSchedule.fromJson(Map<String, dynamic> json) =>
      _$SrsScheduleFromJson(json);
}
