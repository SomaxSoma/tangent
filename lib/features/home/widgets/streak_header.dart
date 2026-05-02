import 'package:flutter/material.dart';

import '../../../core/theme/theme.dart';

/// Top strip on Home: streak flame, XP today, daily-goal progress.
/// MVP renders placeholder zeroes — Phase 5 will wire real values.
class StreakHeader extends StatelessWidget {
  const StreakHeader({
    this.streakDays = 0,
    this.xpToday = 0,
    this.dailyGoalLessons = 2,
    this.lessonsToday = 0,
    super.key,
  });

  final int streakDays;
  final int xpToday;
  final int dailyGoalLessons;
  final int lessonsToday;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final double progress = dailyGoalLessons == 0
        ? 0
        : (lessonsToday / dailyGoalLessons).clamp(0.0, 1.0);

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
            tone: streakDays > 0
                ? theme.colorScheme.primary
                : theme.inkMuted,
          ),
          const SizedBox(width: 12),
          _Pill(
            icon: Icons.bolt_outlined,
            value: '$xpToday',
            label: 'XP today',
            tone: theme.inkMuted,
          ),
          const Spacer(),
          _GoalRing(progress: progress, label: '$lessonsToday/$dailyGoalLessons'),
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
