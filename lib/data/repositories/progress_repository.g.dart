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
String _$recentMistakesHash() => r'322ff4920e3887da6623ec3dcaea5d434c5a4677';

/// Copied from Dart SDK
class _SystemHash {
  _SystemHash._();

  static int combine(int hash, int value) {
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + value);
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + ((0x0007ffff & hash) << 10));
    return hash ^ (hash >> 6);
  }

  static int finish(int hash) {
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + ((0x03ffffff & hash) << 3));
    // ignore: parameter_assignments
    hash = hash ^ (hash >> 11);
    return 0x1fffffff & (hash + ((0x00003fff & hash) << 15));
  }
}

/// Recent incorrect attempts (most recent first), deduped by topic so the
/// feed surfaces unique weak spots rather than flooding from one topic.
///
/// Copied from [recentMistakes].
@ProviderFor(recentMistakes)
const recentMistakesProvider = RecentMistakesFamily();

/// Recent incorrect attempts (most recent first), deduped by topic so the
/// feed surfaces unique weak spots rather than flooding from one topic.
///
/// Copied from [recentMistakes].
class RecentMistakesFamily extends Family<AsyncValue<List<ExerciseAttempt>>> {
  /// Recent incorrect attempts (most recent first), deduped by topic so the
  /// feed surfaces unique weak spots rather than flooding from one topic.
  ///
  /// Copied from [recentMistakes].
  const RecentMistakesFamily();

  /// Recent incorrect attempts (most recent first), deduped by topic so the
  /// feed surfaces unique weak spots rather than flooding from one topic.
  ///
  /// Copied from [recentMistakes].
  RecentMistakesProvider call({int limit = 10}) {
    return RecentMistakesProvider(limit: limit);
  }

  @override
  RecentMistakesProvider getProviderOverride(
    covariant RecentMistakesProvider provider,
  ) {
    return call(limit: provider.limit);
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'recentMistakesProvider';
}

/// Recent incorrect attempts (most recent first), deduped by topic so the
/// feed surfaces unique weak spots rather than flooding from one topic.
///
/// Copied from [recentMistakes].
class RecentMistakesProvider
    extends AutoDisposeFutureProvider<List<ExerciseAttempt>> {
  /// Recent incorrect attempts (most recent first), deduped by topic so the
  /// feed surfaces unique weak spots rather than flooding from one topic.
  ///
  /// Copied from [recentMistakes].
  RecentMistakesProvider({int limit = 10})
    : this._internal(
        (ref) => recentMistakes(ref as RecentMistakesRef, limit: limit),
        from: recentMistakesProvider,
        name: r'recentMistakesProvider',
        debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
            ? null
            : _$recentMistakesHash,
        dependencies: RecentMistakesFamily._dependencies,
        allTransitiveDependencies:
            RecentMistakesFamily._allTransitiveDependencies,
        limit: limit,
      );

  RecentMistakesProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.limit,
  }) : super.internal();

  final int limit;

  @override
  Override overrideWith(
    FutureOr<List<ExerciseAttempt>> Function(RecentMistakesRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: RecentMistakesProvider._internal(
        (ref) => create(ref as RecentMistakesRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        limit: limit,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<List<ExerciseAttempt>> createElement() {
    return _RecentMistakesProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is RecentMistakesProvider && other.limit == limit;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, limit.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin RecentMistakesRef on AutoDisposeFutureProviderRef<List<ExerciseAttempt>> {
  /// The parameter `limit` of this provider.
  int get limit;
}

class _RecentMistakesProviderElement
    extends AutoDisposeFutureProviderElement<List<ExerciseAttempt>>
    with RecentMistakesRef {
  _RecentMistakesProviderElement(super.provider);

  @override
  int get limit => (origin as RecentMistakesProvider).limit;
}

// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
