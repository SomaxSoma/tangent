// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'progress_repository.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$progressRepositoryHash() =>
    r'755b25217b8643ba84de444efce946cd62a1bc73';

/// See also [progressRepository].
@ProviderFor(progressRepository)
final progressRepositoryProvider = Provider<ProgressRepository>.internal(
  progressRepository,
  name: r'progressRepositoryProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$progressRepositoryHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef ProgressRepositoryRef = ProviderRef<ProgressRepository>;
String _$allProgressHash() => r'8e0af71858bcfcc668b377867673f1a83f26ddd0';

/// Map of topicId -> [UserProgress] for every topic the user has touched.
/// Re-fetches when the profile changes (lesson completion invalidates the
/// profile, which also invalidates this).
///
/// Copied from [allProgress].
@ProviderFor(allProgress)
final allProgressProvider =
    AutoDisposeFutureProvider<Map<String, UserProgress>>.internal(
      allProgress,
      name: r'allProgressProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$allProgressHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef AllProgressRef =
    AutoDisposeFutureProviderRef<Map<String, UserProgress>>;
String _$xpEarnedTodayHash() => r'92f1f960007c2bb343a02165b0ccd71e890e2455';

/// XP earned today, recomputed when profile changes (lesson completion).
///
/// Copied from [xpEarnedToday].
@ProviderFor(xpEarnedToday)
final xpEarnedTodayProvider = AutoDisposeFutureProvider<int>.internal(
  xpEarnedToday,
  name: r'xpEarnedTodayProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$xpEarnedTodayHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef XpEarnedTodayRef = AutoDisposeFutureProviderRef<int>;
String _$activeDaysHash() => r'258f1b806efdc0c64d719414b9737e3c7a2a9891';

/// Set of calendar days with activity in the trailing 14 days.
///
/// Copied from [activeDays].
@ProviderFor(activeDays)
final activeDaysProvider = AutoDisposeFutureProvider<Set<DateTime>>.internal(
  activeDays,
  name: r'activeDaysProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$activeDaysHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef ActiveDaysRef = AutoDisposeFutureProviderRef<Set<DateTime>>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
