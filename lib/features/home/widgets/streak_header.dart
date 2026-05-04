import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/constants/gamification.dart';
import '../../../core/theme/theme.dart';
import '../../../data/models/profile.dart';
import '../../../data/repositories/profile_repository.dart';
import '../../../data/repositories/progress_repository.dart';

/// Top strip on the Path tab: streak flame, XP earned today, daily-goal
/// progress ring. Self-watching — reads `currentProfileProvider` for
/// streak, `xpEarnedTodayProvider` for today's XP, and derives lessons
/// completed today from `xpToday ÷ kXpPerLesson`.
class StreakHeader extends ConsumerWidget {
  const StreakHeader({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ThemeData theme = Theme.of(context);
    final UserProfile? profile =
        ref.watch(currentProfileProvider).valueOrNull;
    final AsyncValue<int> xpAsync = ref.watch(xpEarnedTodayProvider);

    final int streakDays = profile?.currentStreak ?? 0;
    final int xpToday = xpAsync.valueOrNull ?? 0;
    final int dailyGoal = profile?.dailyGoalLessons ?? 2;
    // Lessons today derived from XP — every completed lesson awards exactly
    // [kXpPerLesson], so the integer division is exact.
    final int lessonsToday = xpToday ~/ kXpPerLesson;
    final double progress = dailyGoal == 0
        ? 0
        : (lessonsToday / dailyGoal).clamp(0.0, 1.0);

    return Container(
      margin: const EdgeInsets.fromLTRB(20, 8, 20, 8),
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
      decoration: BoxDecoration(
        color: theme.codeBg,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: <Widget>[
          _Pill(
            icon: Icons.local_fire_department,
            value: '$streakDays',
            label: streakDays == 1 ? 'day' : 'days',
            tone: streakDays > 0 ? theme.colorScheme.primary : theme.inkMuted,
          ),
          const SizedBox(width: 12),
          _Pill(
            icon: Icons.bolt_outlined,
            value: '$xpToday',
            label: 'XP today',
            tone: xpToday > 0 ? theme.colorScheme.onSurface : theme.inkMuted,
          ),
          const Spacer(),
          _GoalRing(
            progress: progress,
            label: '$lessonsToday/$dailyGoal',
          ),
        ],
      ),
    );
  }
}

class _Pill extends StatelessWidget {
  const _Pill({
    required this.icon,
    required this.value,
    required this.label,
    required this.tone,
  });
  final IconData icon;
  final String value;
  final String label;
  final Color tone;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return Row(
      children: <Widget>[
        Icon(icon, size: 18, color: tone),
        const SizedBox(width: 6),
        Text(value,
            style: theme.textTheme.titleMedium?.copyWith(color: tone)),
        const SizedBox(width: 4),
        Text(label,
            style: theme.textTheme.labelMedium
                ?.copyWith(color: theme.inkMuted)),
      ],
    );
  }
}

class _GoalRing extends StatelessWidget {
  const _GoalRing({required this.progress, required this.label});
  final double progress;
  final String label;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return SizedBox(
      width: 44,
      height: 44,
      child: Stack(
        alignment: Alignment.center,
        children: <Widget>[
          SizedBox.expand(
            child: CircularProgressIndicator(
              value: progress,
              strokeWidth: 4,
              backgroundColor: theme.dividerColor,
              valueColor: AlwaysStoppedAnimation<Color>(
                  theme.colorScheme.primary),
            ),
          ),
          Text(label,
              style: theme.textTheme.labelMedium?.copyWith(
                  color: theme.colorScheme.onSurface,
                  fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }
}
