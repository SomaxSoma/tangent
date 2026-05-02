import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../db/database.dart';
import '../models/profile.dart';

part 'profile_repository.g.dart';

class ProfileRepository {
  ProfileRepository(this._db);
  final AppDatabase _db;

  Future<UserProfile?> get() async {
    final ProfileRow? row = await (_db.select(_db.userProfileT)
          ..where(($UserProfileTTable p) => p.id.equals('user')))
        .getSingleOrNull();
    return row == null ? null : _toProfile(row);
  }

  /// Reads the single profile row, creating an empty one if absent.
  Future<UserProfile> getOrCreate() async {
    final UserProfile? existing = await get();
    if (existing != null) return existing;
    final UserProfile fresh = UserProfile(createdAt: DateTime.now());
    await upsert(fresh);
    return fresh;
  }

  Future<void> upsert(UserProfile p) =>
      _db.into(_db.userProfileT).insertOnConflictUpdate(
            UserProfileTCompanion.insert(
              id: Value<String>(p.id),
              displayName: Value<String?>(p.displayName),
              themePref: Value<String>(p.themePref),
              dailyGoalLessons: Value<int>(p.dailyGoalLessons),
              sound: Value<bool>(p.sound),
              haptics: Value<bool>(p.haptics),
              createdAt: Value<DateTime?>(p.createdAt),
              seededAt: Value<DateTime?>(p.seededAt),
              selectedDomainSlugsJson:
                  Value<String>(jsonEncode(p.selectedDomainSlugs)),
              skillLevelsJson: Value<String>(jsonEncode(p.skillLevels)),
            ),
          );

  /// Streams the current profile, emitting null until a row exists. Used by
  /// the router redirect to drive onboarding gating.
  Stream<UserProfile?> watch() => (_db.select(_db.userProfileT)
        ..where(($UserProfileTTable p) => p.id.equals('user')))
      .watchSingleOrNull()
      .map((ProfileRow? row) => row == null ? null : _toProfile(row));

  UserProfile _toProfile(ProfileRow r) => UserProfile(
        id: r.id,
        displayName: r.displayName,
        themePref: r.themePref,
        dailyGoalLessons: r.dailyGoalLessons,
        sound: r.sound,
        haptics: r.haptics,
        createdAt: r.createdAt,
        seededAt: r.seededAt,
        selectedDomainSlugs:
            (jsonDecode(r.selectedDomainSlugsJson) as List<dynamic>)
                .cast<String>(),
        skillLevels: (jsonDecode(r.skillLevelsJson) as Map<String, dynamic>)
            .map<String, String>(
                (String k, Object? v) => MapEntry<String, String>(k, v! as String)),
      );
}

@Riverpod(keepAlive: true)
ProfileRepository profileRepository(Ref ref) =>
    ProfileRepository(ref.watch(appDatabaseProvider));

/// Async snapshot of the single profile row. Null while loading or before
/// first onboarding completes; non-null afterwards. The router redirect
/// keys off this to gate the Onboarding screen.
@Riverpod(keepAlive: true)
Future<UserProfile?> currentProfile(Ref ref) =>
    ref.watch(profileRepositoryProvider).get();
