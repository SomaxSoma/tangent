// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$checkpointReadyHash() => r'411cf1dd46c1cc2c8303f7dbe2b47ddd84b0b9d6';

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

/// True when every topic in [domainSlug] has mastery ≥ 2.
///
/// Copied from [checkpointReady].
@ProviderFor(checkpointReady)
const checkpointReadyProvider = CheckpointReadyFamily();

/// True when every topic in [domainSlug] has mastery ≥ 2.
///
/// Copied from [checkpointReady].
class CheckpointReadyFamily extends Family<AsyncValue<bool>> {
  /// True when every topic in [domainSlug] has mastery ≥ 2.
  ///
  /// Copied from [checkpointReady].
  const CheckpointReadyFamily();

  /// True when every topic in [domainSlug] has mastery ≥ 2.
  ///
  /// Copied from [checkpointReady].
  CheckpointReadyProvider call(String domainSlug) {
    return CheckpointReadyProvider(domainSlug);
  }

  @override
  CheckpointReadyProvider getProviderOverride(
    covariant CheckpointReadyProvider provider,
  ) {
    return call(provider.domainSlug);
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'checkpointReadyProvider';
}

/// True when every topic in [domainSlug] has mastery ≥ 2.
///
/// Copied from [checkpointReady].
class CheckpointReadyProvider extends AutoDisposeFutureProvider<bool> {
  /// True when every topic in [domainSlug] has mastery ≥ 2.
  ///
  /// Copied from [checkpointReady].
  CheckpointReadyProvider(String domainSlug)
    : this._internal(
        (ref) => checkpointReady(ref as CheckpointReadyRef, domainSlug),
        from: checkpointReadyProvider,
        name: r'checkpointReadyProvider',
        debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
            ? null
            : _$checkpointReadyHash,
        dependencies: CheckpointReadyFamily._dependencies,
        allTransitiveDependencies:
            CheckpointReadyFamily._allTransitiveDependencies,
        domainSlug: domainSlug,
      );

  CheckpointReadyProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.domainSlug,
  }) : super.internal();

  final String domainSlug;

  @override
  Override overrideWith(
    FutureOr<bool> Function(CheckpointReadyRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: CheckpointReadyProvider._internal(
        (ref) => create(ref as CheckpointReadyRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        domainSlug: domainSlug,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<bool> createElement() {
    return _CheckpointReadyProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is CheckpointReadyProvider && other.domainSlug == domainSlug;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, domainSlug.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin CheckpointReadyRef on AutoDisposeFutureProviderRef<bool> {
  /// The parameter `domainSlug` of this provider.
  String get domainSlug;
}

class _CheckpointReadyProviderElement
    extends AutoDisposeFutureProviderElement<bool>
    with CheckpointReadyRef {
  _CheckpointReadyProviderElement(super.provider);

  @override
  String get domainSlug => (origin as CheckpointReadyProvider).domainSlug;
}

String _$initialCheckpointStateHash() =>
    r'23b7ad02347cdde9d92203000651e662815a6c6d';

/// Builds the initial [CheckpointState] for a domain by sampling exercises
/// per topic. Deterministic shuffle (seed = domain hash) so retaking the
/// checkpoint without progress doesn't keep generating identical orderings
/// on every rebuild during a session — but does mix order across domains.
///
/// Copied from [initialCheckpointState].
@ProviderFor(initialCheckpointState)
const initialCheckpointStateProvider = InitialCheckpointStateFamily();

/// Builds the initial [CheckpointState] for a domain by sampling exercises
/// per topic. Deterministic shuffle (seed = domain hash) so retaking the
/// checkpoint without progress doesn't keep generating identical orderings
/// on every rebuild during a session — but does mix order across domains.
///
/// Copied from [initialCheckpointState].
class InitialCheckpointStateFamily extends Family<AsyncValue<CheckpointState>> {
  /// Builds the initial [CheckpointState] for a domain by sampling exercises
  /// per topic. Deterministic shuffle (seed = domain hash) so retaking the
  /// checkpoint without progress doesn't keep generating identical orderings
  /// on every rebuild during a session — but does mix order across domains.
  ///
  /// Copied from [initialCheckpointState].
  const InitialCheckpointStateFamily();

  /// Builds the initial [CheckpointState] for a domain by sampling exercises
  /// per topic. Deterministic shuffle (seed = domain hash) so retaking the
  /// checkpoint without progress doesn't keep generating identical orderings
  /// on every rebuild during a session — but does mix order across domains.
  ///
  /// Copied from [initialCheckpointState].
  InitialCheckpointStateProvider call(String domainSlug) {
    return InitialCheckpointStateProvider(domainSlug);
  }

  @override
  InitialCheckpointStateProvider getProviderOverride(
    covariant InitialCheckpointStateProvider provider,
  ) {
    return call(provider.domainSlug);
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'initialCheckpointStateProvider';
}

/// Builds the initial [CheckpointState] for a domain by sampling exercises
/// per topic. Deterministic shuffle (seed = domain hash) so retaking the
/// checkpoint without progress doesn't keep generating identical orderings
/// on every rebuild during a session — but does mix order across domains.
///
/// Copied from [initialCheckpointState].
class InitialCheckpointStateProvider
    extends AutoDisposeFutureProvider<CheckpointState> {
  /// Builds the initial [CheckpointState] for a domain by sampling exercises
  /// per topic. Deterministic shuffle (seed = domain hash) so retaking the
  /// checkpoint without progress doesn't keep generating identical orderings
  /// on every rebuild during a session — but does mix order across domains.
  ///
  /// Copied from [initialCheckpointState].
  InitialCheckpointStateProvider(String domainSlug)
    : this._internal(
        (ref) => initialCheckpointState(
          ref as InitialCheckpointStateRef,
          domainSlug,
        ),
        from: initialCheckpointStateProvider,
        name: r'initialCheckpointStateProvider',
        debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
            ? null
            : _$initialCheckpointStateHash,
        dependencies: InitialCheckpointStateFamily._dependencies,
        allTransitiveDependencies:
            InitialCheckpointStateFamily._allTransitiveDependencies,
        domainSlug: domainSlug,
      );

  InitialCheckpointStateProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.domainSlug,
  }) : super.internal();

  final String domainSlug;

  @override
  Override overrideWith(
    FutureOr<CheckpointState> Function(InitialCheckpointStateRef provider)
    create,
  ) {
    return ProviderOverride(
      origin: this,
      override: InitialCheckpointStateProvider._internal(
        (ref) => create(ref as InitialCheckpointStateRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        domainSlug: domainSlug,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<CheckpointState> createElement() {
    return _InitialCheckpointStateProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is InitialCheckpointStateProvider &&
        other.domainSlug == domainSlug;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, domainSlug.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin InitialCheckpointStateRef
    on AutoDisposeFutureProviderRef<CheckpointState> {
  /// The parameter `domainSlug` of this provider.
  String get domainSlug;
}

class _InitialCheckpointStateProviderElement
    extends AutoDisposeFutureProviderElement<CheckpointState>
    with InitialCheckpointStateRef {
  _InitialCheckpointStateProviderElement(super.provider);

  @override
  String get domainSlug =>
      (origin as InitialCheckpointStateProvider).domainSlug;
}

// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
