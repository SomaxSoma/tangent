import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/theme/theme.dart';
import '../../data/models/attempt.dart';
import '../../data/models/profile.dart';
import '../../data/models/progress.dart';
import '../../data/models/topic.dart';
import '../../data/repositories/content_repository.dart';
import '../../data/repositories/profile_repository.dart';
import '../../data/repositories/progress_repository.dart';

/// Progress tab — overall stats + per-domain mastery summary.
class ProgressScreen extends ConsumerWidget {
  const ProgressScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ThemeData theme = Theme.of(context);
    final AsyncValue<UserProfile?> profileAsync =
        ref.watch(currentProfileProvider);
    final AsyncValue<Map<String, UserProgress>> progressAsync =
        ref.watch(allProgressProvider);
    final AsyncValue<Set<DateTime>> activeDaysAsync =
        ref.watch(activeDaysProvider);

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
        children: <Widget>[
          Text('Progress', style: theme.textTheme.displayMedium),
          const SizedBox(height: 6),
          Text(
            'Where you are, what\'s next, and what to revisit.',
            style: theme.textTheme.bodyLarge?.copyWith(color: theme.inkMuted),
          ),
          const SizedBox(height: 24),
          _StatsRow(profile: profileAsync.valueOrNull),
          const SizedBox(height: 20),
          _StreakStrip(activeDays: activeDaysAsync.valueOrNull ?? const <DateTime>{}),
          const SizedBox(height: 24),
          _SectionLabel(text: 'MASTERY'),
          const SizedBox(height: 8),
          _MasteryByDomain(
            progress: progressAsync.valueOrNull ?? const <String, UserProgress>{},
          ),
          const SizedBox(height: 24),
          _SectionLabel(text: 'RECENT MISTAKES'),
          const SizedBox(height: 8),
          const _MistakesFeed(),
        ],
      ),
    );
  }
}

class _MistakesFeed extends ConsumerWidget {
  const _MistakesFeed();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ThemeData theme = Theme.of(context);
    final AsyncValue<List<ExerciseAttempt>> async =
        ref.watch(recentMistakesProvider());

    return async.when(
      loading: () => const Padding(
        padding: EdgeInsets.symmetric(vertical: 24),
        child: Center(child: CircularProgressIndicator()),
      ),
      error: (Object e, _) => Text(
        'Couldn\'t load: $e',
        style: theme.textTheme.bodyMedium
            ?.copyWith(color: theme.colorScheme.error),
      ),
      data: (List<ExerciseAttempt> attempts) {
        if (attempts.isEmpty) {
          return Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: theme.codeBg,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: theme.dividerColor),
            ),
            child: Text(
              'No mistakes yet — they\'ll show up here so you can revisit weak spots.',
              style: theme.textTheme.bodyMedium
                  ?.copyWith(color: theme.inkMuted),
            ),
          );
        }
        return Column(
          children: <Widget>[
            for (final ExerciseAttempt a in attempts) ...<Widget>[
              _MistakeRow(attempt: a),
              const SizedBox(height: 8),
            ],
          ],
        );
      },
    );
  }
}

class _MistakeRow extends ConsumerWidget {
  const _MistakeRow({required this.attempt});
  final ExerciseAttempt attempt;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ThemeData theme = Theme.of(context);
    final ContentRepository repo = ref.watch(contentRepositoryProvider);

    return FutureBuilder<Topic?>(
      future: repo.topicById(attempt.topicId),
      builder: (BuildContext context, AsyncSnapshot<Topic?> snap) {
        final String title = snap.data?.title ?? attempt.topicId;
        return InkWell(
          onTap: () => context.push('/lesson/${attempt.topicId}'),
          borderRadius: BorderRadius.circular(14),
          child: Container(
            padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
            decoration: BoxDecoration(
              color: theme.colorScheme.surface,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: theme.dividerColor),
            ),
            child: Row(
              children: <Widget>[
                Container(
                  width: 32,
                  height: 32,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: theme.colorScheme.error.withValues(alpha: 0.10),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(Icons.close_rounded,
                      size: 16, color: theme.colorScheme.error),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(title, style: theme.textTheme.titleMedium),
                      const SizedBox(height: 2),
                      Text(
                        _relative(attempt.attemptedAt),
                        style: theme.textTheme.labelMedium
                            ?.copyWith(color: theme.inkMuted),
                      ),
                    ],
                  ),
                ),
                Icon(Icons.chevron_right_rounded, color: theme.inkMuted),
              ],
            ),
          ),
        );
      },
    );
  }

  String _relative(DateTime t) {
    final Duration d = DateTime.now().difference(t);
    if (d.inMinutes < 1) return 'just now';
    if (d.inHours < 1) return '${d.inMinutes}m ago';
    if (d.inDays < 1) return '${d.inHours}h ago';
    if (d.inDays < 7) return '${d.inDays}d ago';
    return '${(d.inDays / 7).floor()}w ago';
  }
}

class _StatsRow extends StatelessWidget {
  const _StatsRow({required this.profile});
  final UserProfile? profile;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final UserProfile p = profile ?? const UserProfile();
    return Row(
      children: <Widget>[
        Expanded(
            child: _StatTile(
                label: 'TOTAL XP',
                value: '${p.totalXp}',
                color: theme.colorScheme.primary)),
        const SizedBox(width: 10),
        Expanded(
            child: _StatTile(
                label: 'STREAK',
                value: '${p.currentStreak}d',
                color: theme.colorScheme.onSurface)),
        const SizedBox(width: 10),
        Expanded(
            child: _StatTile(
                label: 'LONGEST',
                value: '${p.longestStreak}d',
                color: theme.colorScheme.onSurface)),
      ],
    );
  }
}

class _StatTile extends StatelessWidget {
  const _StatTile({
    required this.label,
    required this.value,
    required this.color,
  });
  final String label;
  final String value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.fromLTRB(14, 12, 14, 14),
      decoration: BoxDecoration(
        color: theme.codeBg,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: theme.dividerColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(label,
              style: theme.textTheme.labelMedium?.copyWith(
                color: theme.inkMuted,
                letterSpacing: 1.4,
              )),
          const SizedBox(height: 6),
          Text(value,
              style: theme.textTheme.headlineSmall?.copyWith(color: color)),
        ],
      ),
    );
  }
}

class _StreakStrip extends StatelessWidget {
  const _StreakStrip({required this.activeDays});
  final Set<DateTime> activeDays;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final DateTime today = DateTime.now();
    final List<DateTime> days = List<DateTime>.generate(14, (int i) {
      final DateTime d = today.subtract(Duration(days: 13 - i));
      return DateTime(d.year, d.month, d.day);
    });
    return Container(
      padding: const EdgeInsets.fromLTRB(14, 12, 14, 14),
      decoration: BoxDecoration(
        color: theme.codeBg,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: theme.dividerColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text('LAST 14 DAYS',
              style: theme.textTheme.labelMedium?.copyWith(
                color: theme.inkMuted,
                letterSpacing: 1.4,
              )),
          const SizedBox(height: 10),
          Row(
            children: <Widget>[
              for (final DateTime d in days) ...<Widget>[
                Expanded(
                  child: AspectRatio(
                    aspectRatio: 1,
                    child: Container(
                      decoration: BoxDecoration(
                        color: activeDays.contains(d)
                            ? theme.colorScheme.primary
                            : theme.dividerColor,
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                  ),
                ),
                if (d != days.last) const SizedBox(width: 4),
              ],
            ],
          ),
        ],
      ),
    );
  }
}

class _MasteryByDomain extends ConsumerWidget {
  const _MasteryByDomain({required this.progress});
  final Map<String, UserProgress> progress;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Mastery rows are computed below from the global allProgress map; this
    // keeps the widget independent of any specific domain query — simple
    // bucket count per domain prefix in the topicId. (Topic IDs follow the
    // convention "<domainSlug>/<moduleId>/<topicSlug>".)
    final ThemeData theme = Theme.of(context);
    if (progress.isEmpty) {
      return Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: theme.codeBg,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: theme.dividerColor),
        ),
        child: Text(
          'No attempts yet — finish a lesson to start tracking mastery.',
          style: theme.textTheme.bodyMedium?.copyWith(color: theme.inkMuted),
        ),
      );
    }

    final Map<String, List<UserProgress>> byDomain =
        <String, List<UserProgress>>{};
    for (final UserProgress p in progress.values) {
      final String slug = p.topicId.contains('/')
          ? p.topicId.split('/').first
          : 'unknown';
      byDomain.putIfAbsent(slug, () => <UserProgress>[]).add(p);
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        for (final MapEntry<String, List<UserProgress>> e in byDomain.entries) ...<Widget>[
          _DomainMasteryCard(
            slug: e.key,
            rows: e.value,
          ),
          const SizedBox(height: 10),
        ],
      ],
    );
  }
}

class _DomainMasteryCard extends StatelessWidget {
  const _DomainMasteryCard({required this.slug, required this.rows});
  final String slug;
  final List<UserProgress> rows;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final int mastered =
        rows.where((UserProgress p) => p.masteryLevel >= 1).length;
    return Container(
      padding: const EdgeInsets.fromLTRB(14, 12, 14, 14),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: theme.dividerColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              Expanded(
                child: Text(_displayName(slug),
                    style: theme.textTheme.titleMedium),
              ),
              Text('$mastered / ${rows.length} mastered',
                  style: theme.textTheme.labelMedium
                      ?.copyWith(color: theme.inkMuted)),
            ],
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: <Widget>[
              for (final UserProgress p in rows) _MasteryDot(level: p.masteryLevel),
            ],
          ),
        ],
      ),
    );
  }

  String _displayName(String slug) => switch (slug) {
        'pandas' => 'Pandas',
        'matplotlib' => 'Matplotlib',
        'linear_algebra' => 'Linear Algebra',
        'differential_calculus' => 'Differential Calculus',
        _ => slug,
      };
}

class _MasteryDot extends StatelessWidget {
  const _MasteryDot({required this.level});
  final int level;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final Color base = theme.colorScheme.primary;
    final double alpha = switch (level.clamp(0, 3)) {
      0 => 0.10,
      1 => 0.40,
      2 => 0.70,
      3 => 1.00,
      _ => 0.10,
    };
    return Container(
      width: 12,
      height: 12,
      decoration: BoxDecoration(
        color: base.withValues(alpha: alpha),
        shape: BoxShape.circle,
      ),
    );
  }
}

class _SectionLabel extends StatelessWidget {
  const _SectionLabel({required this.text});
  final String text;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return Text(
      text,
      style: theme.textTheme.labelLarge?.copyWith(
        color: theme.inkMuted,
        letterSpacing: 1.6,
      ),
    );
  }
}
