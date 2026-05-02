// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$modulesForDomainHash() => r'4db70383ecccba145d648c8261301fe9ae380139';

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

/// Modules + topics + exercises for one domain, keyed by slug. Family
/// provider so different tabs cache independently.
///
/// Copied from [modulesForDomain].
@ProviderFor(modulesForDomain)
const modulesForDomainProvider = ModulesForDomainFamily();

/// Modules + topics + exercises for one domain, keyed by slug. Family
/// provider so different tabs cache independently.
///
/// Copied from [modulesForDomain].
class ModulesForDomainFamily extends Family<AsyncValue<List<Module>>> {
  /// Modules + topics + exercises for one domain, keyed by slug. Family
  /// provider so different tabs cache independently.
  ///
  /// Copied from [modulesForDomain].
  const ModulesForDomainFamily();

  /// Modules + topics + exercises for one domain, keyed by slug. Family
  /// provider so different tabs cache independently.
  ///
  /// Copied from [modulesForDomain].
  ModulesForDomainProvider call(String domainSlug) {
    return ModulesForDomainProvider(domainSlug);
  }

  @override
  ModulesForDomainProvider getProviderOverride(
    covariant ModulesForDomainProvider provider,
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
  String? get name => r'modulesForDomainProvider';
}

/// Modules + topics + exercises for one domain, keyed by slug. Family
/// provider so different tabs cache independently.
///
/// Copied from [modulesForDomain].
class ModulesForDomainProvider extends AutoDisposeFutureProvider<List<Module>> {
  /// Modules + topics + exercises for one domain, keyed by slug. Family
  /// provider so different tabs cache independently.
  ///
  /// Copied from [modulesForDomain].
  ModulesForDomainProvider(String domainSlug)
    : this._internal(
        (ref) => modulesForDomain(ref as ModulesForDomainRef, domainSlug),
        from: modulesForDomainProvider,
        name: r'modulesForDomainProvider',
        debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
            ? null
            : _$modulesForDomainHash,
        dependencies: ModulesForDomainFamily._dependencies,
        allTransitiveDependencies:
            ModulesForDomainFamily._allTransitiveDependencies,
        domainSlug: domainSlug,
      );

  ModulesForDomainProvider._internal(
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
    FutureOr<List<Module>> Function(ModulesForDomainRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: ModulesForDomainProvider._internal(
        (ref) => create(ref as ModulesForDomainRef),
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
  AutoDisposeFutureProviderElement<List<Module>> createElement() {
    return _ModulesForDomainProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is ModulesForDomainProvider && other.domainSlug == domainSlug;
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
mixin ModulesForDomainRef on AutoDisposeFutureProviderRef<List<Module>> {
  /// The parameter `domainSlug` of this provider.
  String get domainSlug;
}

class _ModulesForDomainProviderElement
    extends AutoDisposeFutureProviderElement<List<Module>>
    with ModulesForDomainRef {
  _ModulesForDomainProviderElement(super.provider);

  @override
  String get domainSlug => (origin as ModulesForDomainProvider).domainSlug;
}

String _$currentDomainSlugHash() => r'79c6edf547ada557dc78b19e96fa0bff0d48882d';

/// Slug of the domain whose path is currently visible on Home. Defaults to
/// the first slug in [UserProfile.selectedDomainSlugs].
///
/// Copied from [CurrentDomainSlug].
@ProviderFor(CurrentDomainSlug)
final currentDomainSlugProvider =
    AutoDisposeNotifierProvider<CurrentDomainSlug, String>.internal(
      CurrentDomainSlug.new,
      name: r'currentDomainSlugProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$currentDomainSlugHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

typedef _$CurrentDomainSlug = AutoDisposeNotifier<String>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
