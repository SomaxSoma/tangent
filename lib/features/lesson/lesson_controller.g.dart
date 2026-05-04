// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'lesson_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$lessonControllerHash() => r'd596197a9e294b1dac82ad0ba9869a020f5be35e';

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

abstract class _$LessonController
    extends BuildlessAutoDisposeAsyncNotifier<LessonState> {
  late final String topicId;

  FutureOr<LessonState> build(String topicId);
}

/// Per-topic lesson session. Family-keyed by topicId so each topic has
/// independent state — moving between lessons doesn't lose progress on a
/// half-finished one within the same app run.
///
/// Copied from [LessonController].
@ProviderFor(LessonController)
const lessonControllerProvider = LessonControllerFamily();

/// Per-topic lesson session. Family-keyed by topicId so each topic has
/// independent state — moving between lessons doesn't lose progress on a
/// half-finished one within the same app run.
///
/// Copied from [LessonController].
class LessonControllerFamily extends Family<AsyncValue<LessonState>> {
  /// Per-topic lesson session. Family-keyed by topicId so each topic has
  /// independent state — moving between lessons doesn't lose progress on a
  /// half-finished one within the same app run.
  ///
  /// Copied from [LessonController].
  const LessonControllerFamily();

  /// Per-topic lesson session. Family-keyed by topicId so each topic has
  /// independent state — moving between lessons doesn't lose progress on a
  /// half-finished one within the same app run.
  ///
  /// Copied from [LessonController].
  LessonControllerProvider call(String topicId) {
    return LessonControllerProvider(topicId);
  }

  @override
  LessonControllerProvider getProviderOverride(
    covariant LessonControllerProvider provider,
  ) {
    return call(provider.topicId);
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'lessonControllerProvider';
}

/// Per-topic lesson session. Family-keyed by topicId so each topic has
/// independent state — moving between lessons doesn't lose progress on a
/// half-finished one within the same app run.
///
/// Copied from [LessonController].
class LessonControllerProvider
    extends
        AutoDisposeAsyncNotifierProviderImpl<LessonController, LessonState> {
  /// Per-topic lesson session. Family-keyed by topicId so each topic has
  /// independent state — moving between lessons doesn't lose progress on a
  /// half-finished one within the same app run.
  ///
  /// Copied from [LessonController].
  LessonControllerProvider(String topicId)
    : this._internal(
        () => LessonController()..topicId = topicId,
        from: lessonControllerProvider,
        name: r'lessonControllerProvider',
        debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
            ? null
            : _$lessonControllerHash,
        dependencies: LessonControllerFamily._dependencies,
        allTransitiveDependencies:
            LessonControllerFamily._allTransitiveDependencies,
        topicId: topicId,
      );

  LessonControllerProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.topicId,
  }) : super.internal();

  final String topicId;

  @override
  FutureOr<LessonState> runNotifierBuild(covariant LessonController notifier) {
    return notifier.build(topicId);
  }

  @override
  Override overrideWith(LessonController Function() create) {
    return ProviderOverride(
      origin: this,
      override: LessonControllerProvider._internal(
        () => create()..topicId = topicId,
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        topicId: topicId,
      ),
    );
  }

  @override
  AutoDisposeAsyncNotifierProviderElement<LessonController, LessonState>
  createElement() {
    return _LessonControllerProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is LessonControllerProvider && other.topicId == topicId;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, topicId.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin LessonControllerRef on AutoDisposeAsyncNotifierProviderRef<LessonState> {
  /// The parameter `topicId` of this provider.
  String get topicId;
}

class _LessonControllerProviderElement
    extends
        AutoDisposeAsyncNotifierProviderElement<LessonController, LessonState>
    with LessonControllerRef {
  _LessonControllerProviderElement(super.provider);

  @override
  String get topicId => (origin as LessonControllerProvider).topicId;
}

// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
