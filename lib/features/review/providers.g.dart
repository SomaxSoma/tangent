// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$dueReviewTopicsHash() => r'c01e3e9cb00260476e3af7325767656b4d28f946';

/// Topics whose SRS schedule is due now (or never scheduled — i.e. brand
/// new after first study). Up to 10 surfaced; tapping one opens its
/// lesson player. Provider re-fetches when [currentProfileProvider] is
/// invalidated by lesson completion.
///
/// Copied from [dueReviewTopics].
@ProviderFor(dueReviewTopics)
final dueReviewTopicsProvider = AutoDisposeFutureProvider<List<Topic>>.internal(
  dueReviewTopics,
  name: r'dueReviewTopicsProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$dueReviewTopicsHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef DueReviewTopicsRef = AutoDisposeFutureProviderRef<List<Topic>>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
