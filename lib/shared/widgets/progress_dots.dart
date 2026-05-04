import 'package:flutter/material.dart';

/// Horizontal segmented progress for the practice pane: one cell per
/// exercise; the cell up to and including [current] is filled accent.
class ProgressDots extends StatelessWidget {
  const ProgressDots({
    required this.current,
    required this.total,
    super.key,
  });

  final int current;
  final int total;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    if (total <= 0) return const SizedBox.shrink();
    return Row(
      children: <Widget>[
        for (int i = 0; i < total; i++) ...<Widget>[
          Expanded(
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 220),
              height: 4,
              decoration: BoxDecoration(
                color: i <= current
                    ? theme.colorScheme.primary
                    : theme.dividerColor,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          if (i < total - 1) const SizedBox(width: 4),
        ],
      ],
    );
  }
}
