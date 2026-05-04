// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'checkpoint_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$checkpointControllerHash() =>
    r'd514c5cb701c9c1c6e933d9d3a51007de5becf8f';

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

abstract class _$CheckpointController
    extends BuildlessAutoDisposeAsyncNotifier<CheckpointState> {
  late final String domainSlug;

  FutureOr<CheckpointState> build(String domainSlug);
}

/// Per-domain checkpoint session. Family-keyed by domainSlug so retaking is
/// a fresh start (Riverpod invalidates the family entry between attempts).
///
/// Copied from [CheckpointController].
@ProviderFor(CheckpointController)
const checkpointControllerProvider = CheckpointControllerFamily();

/// Per-domain checkpoint session. Family-keyed by domainSlug so retaking is
/// a fresh start (Riverpod invalidates the family entry between attempts).
///
/// Copied from [CheckpointController].
class CheckpointControllerFamily extends Family<AsyncValue<CheckpointState>> {
  /// Per-domain checkpoint session. Family-keyed by domainSlug so retaking is
  /// a fresh start (Riverpod invalidates the family entry between attempts).
  ///
  /// Copied from [CheckpointController].
  const CheckpointControllerFamily();

  /// Per-domain checkpoint session. Family-keyed by domainSlug so retaking is
  /// a fresh start (Riverpod invalidates the family entry between attempts).
  ///
  /// Copied from [CheckpointController].
  CheckpointControllerProvider call(String domainSlug) {
    return CheckpointControllerProvider(domainSlug);
  }

  @override
  CheckpointControllerProvider getProviderOverride(
    covariant CheckpointControllerProvider provider,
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
  String? get name => r'checkpointControllerProvider';
}

/// Per-domain checkpoint session. Family-keyed by domainSlug so retaking is
/// a fresh start (Riverpod invalidates the family entry between attempts).
///
/// Copied from [CheckpointController].
class CheckpointControllerProvider
    extends
        AutoDisposeAsyncNotifierProviderImpl<
          CheckpointController,
          CheckpointState
        > {
  /// Per-domain checkpoint session. Family-keyed by domainSlug so retaking is
  /// a fresh start (Riverpod invalidates the family entry between attempts).
  ///
  /// Copied from [CheckpointController].
  CheckpointControllerProvider(String domainSlug)
    : this._internal(
        () => CheckpointController()..domainSlug = domainSlug,
        from: checkpointControllerProvider,
        name: r'checkpointControllerProvider',
        debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
            ? null
            : _$checkpointControllerHash,
        dependencies: CheckpointControllerFamily._dependencies,
        allTransitiveDependencies:
            CheckpointControllerFamily._allTransitiveDependencies,
        domainSlug: domainSlug,
      );

  CheckpointControllerProvider._internal(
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
  FutureOr<CheckpointState> runNotifierBuild(
    covariant CheckpointController notifier,
  ) {
    return notifier.build(domainSlug);
  }

  @override
  Override overrideWith(CheckpointController Function() create) {
    return ProviderOverride(
      origin: this,
      override: CheckpointControllerProvider._internal(
        () => create()..domainSlug = domainSlug,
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
  AutoDisposeAsyncNotifierProviderElement<CheckpointController, CheckpointState>
  createElement() {
    return _CheckpointControllerProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is CheckpointControllerProvider &&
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
mixin CheckpointControllerRef
    on AutoDisposeAsyncNotifierProviderRef<CheckpointState> {
  /// The parameter `domainSlug` of this provider.
  String get domainSlug;
}

class _CheckpointControllerProviderElement
    extends
        AutoDisposeAsyncNotifierProviderElement<
          CheckpointController,
          CheckpointState
        >
    with CheckpointControllerRef {
  _CheckpointControllerProviderElement(super.provider);

  @override
  String get domainSlug => (origin as CheckpointControllerProvider).domainSlug;
}

// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
