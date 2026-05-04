import 'package:freezed_annotation/freezed_annotation.dart';

part 'profile.freezed.dart';
part 'profile.g.dart';

/// Single-row settings + onboarding output. [seededAt] is set after
/// ContentLoader copies the bundled JSON into the database; first-launch
/// flow checks for null to decide whether to show onboarding.
@freezed
abstract class UserProfile with _$UserProfile {
  const factory UserProfile({
    @Default('user') String id,
    String? displayName,
    @Default('system') String themePref,
    @Default(2) int dailyGoalLessons,
    @Default(true) bool sound,
    @Default(true) bool haptics,
    DateTime? createdAt,
    DateTime? seededAt,
    @Default(<String>[]) List<String> selectedDomainSlugs,
    @Default(<String, String>{}) Map<String, String> skillLevels,
    @Default(0) int totalXp,
    @Default(0) int currentStreak,
    @Default(0) int longestStreak,
    DateTime? lastActiveDate,
  }) = _UserProfile;

  factory UserProfile.fromJson(Map<String, dynamic> json) =>
      _$UserProfileFromJson(json);
}
