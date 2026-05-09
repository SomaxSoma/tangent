import 'package:flutter/material.dart';

import '../../core/theme/theme.dart';
import 'rich_markdown.dart';

/// Per-option visual state on an MCQ.
enum ChipMode { idle, selected, correct, incorrect, missed }

/// Tappable option for MCQ. Wide, full-width pill. After grading, the chip
/// renders one of [ChipMode.correct] / [ChipMode.incorrect] / [ChipMode.missed]
/// for the picked + actually-correct answers respectively.
class AnswerChip extends StatelessWidget {
  const AnswerChip({
    required this.label,
    required this.mode,
    required this.onTap,
    super.key,
  });

  final String label;
  final ChipMode mode;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final Color accent = theme.colorScheme.primary;
    final Color error = theme.colorScheme.error;
    final Color ok = const Color(0xFF3F8F4D); // calm green

    final (Color bg, Color border, Color fg, IconData? icon) = switch (mode) {
      ChipMode.idle => (
        Colors.transparent,
        theme.dividerColor,
        theme.colorScheme.onSurface,
        null,
      ),
      ChipMode.selected => (
        theme.accentSoft,
        accent,
        theme.colorScheme.onSurface,
        null,
      ),
      ChipMode.correct => (
        ok.withValues(alpha: 0.10),
        ok,
        theme.colorScheme.onSurface,
        Icons.check_rounded,
      ),
      ChipMode.incorrect => (
        error.withValues(alpha: 0.10),
        error,
        theme.colorScheme.onSurface,
        Icons.close_rounded,
      ),
      ChipMode.missed => (
        Colors.transparent,
        ok,
        theme.colorScheme.onSurface,
        Icons.check_rounded,
      ),
    };

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 160),
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: border,
            width: mode == ChipMode.idle ? 1 : 2,
          ),
        ),
        child: Row(
          children: <Widget>[
            Expanded(
              child: label.contains(r'$')
                  ? RichMarkdown(data: label)
                  : Text(
                      label,
                      style: theme.textTheme.bodyLarge?.copyWith(color: fg),
                    ),
            ),
            if (icon != null) ...<Widget>[
              const SizedBox(width: 8),
              Icon(icon, size: 20, color: border),
            ],
          ],
        ),
      ),
    );
  }
}
