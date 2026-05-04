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
              totalXp: Value<int>(p.totalXp),
              currentStreak: Value<int>(p.currentStreak),
              longestStreak: Value<int>(p.longestStreak),
              lastActiveDate: Value<DateTime?>(p.lastActiveDate),
            ),
          );

  /// Streams the current profile, emitting null until a row exists.
  Stream<UserProfile?> watch() => (_db.select(_db.userProfileT)
        ..where(($UserProfileTTable p) => p.id.equals('user')))
      .watchSingleOrNull()
      .map((ProfileRow? row) => row == null ? null : _toProfile(row));

  /// Adds [amount] XP to the running total. Used at lesson/review/checkpoint
  /// completion. No-op if no profile yet (shouldn't happen post-onboarding).
  Future<void> addXp(int amount) async {
    final UserProfile? p = await get();
    if (p == null) return;
    await upsert(p.copyWith(totalXp: p.totalXp + amount));
  }

  /// Updates streak counters based on today's date vs. [lastActiveDate].
  ///   • same day → no-op (already counted)
  ///   • exactly one day later → +1, update longest if needed
  ///   • two-or-more day gap → reset to 1
  Future<void> touchStreak({DateTime? today}) async {
    final UserProfile? p = await get();
    if (p == null) return;
    final DateTime now = today ?? DateTime.now();
    final DateTime t = DateTime(now.year, now.month, now.day);

    if (p.lastActiveDate != null) {
      final DateTime l = DateTime(p.lastActiveDate!.year,
          p.lastActiveDate!.month, p.lastActiveDate!.day);
      final int diff = t.difference(l).inDays;
      if (diff == 0) return;
      if (diff == 1) {
        final int next = p.currentStreak + 1;
        await upsert(p.copyWith(
          currentStreak: next,
          longestStreak: next > p.longestStreak ? next : p.longestStreak,
          lastActiveDate: t,
        ));
        return;
      }
    }
    // First-ever activity OR gap of 2+ days
    await upsert(p.copyWith(
      currentStreak: 1,
      longestStreak: p.longestStreak < 1 ? 1 : p.longestStreak,
      lastActiveDate: t,
    ));
  }

  /// Wipes profile + all user-state tables. Used by Settings → "Reset all".
  /// Content tables (Domains/Modules/Topics/Exercises) are left intact —
  /// the seed loader is idempotent and won't re-write them.
  Future<void> reset() async {
    await _db.transaction(() async {
      await _db.delete(_db.userProfileT).go();
      await _db.delete(_db.userProgressT).go();
      await _db.delete(_db.exerciseAttempts).go();
      await _db.delete(_db.srsScheduleT).go();
    });
  }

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
        totalXp: r.totalXp,
        currentStreak: r.currentStreak,
        longestStreak: r.longestStreak,
        lastActiveDate: r.lastActiveDate,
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
