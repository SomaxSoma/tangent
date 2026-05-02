import 'package:flutter/material.dart';

import '../../core/theme/theme.dart';

/// Tappable domain card used on Onboarding step 1. Toggles between
/// "outlined" (unselected) and "filled-soft + terracotta border + check"
/// (selected) states.
class DomainCard extends StatelessWidget {
  const DomainCard({
    required this.title,
    required this.blurb,
    required this.iconKey,
    required this.selected,
    required this.onTap,
    super.key,
  });

  final String title;
  final String blurb;
  final String iconKey;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final Color accent = theme.colorScheme.primary;
    final Color border = selected ? accent : theme.dividerColor;
    final Color bg = selected ? theme.accentSoft : theme.colorScheme.surface;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        curve: Curves.easeOut,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: border, width: selected ? 2 : 1),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: selected ? accent : theme.codeBg,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                _iconFromKey(iconKey),
                color: selected
                    ? theme.colorScheme.onPrimary
                    : theme.colorScheme.onSurface,
                size: 22,
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(title, style: theme.textTheme.titleMedium),
                  const SizedBox(height: 4),
                  Text(
                    blurb,
                    style: theme.textTheme.bodyMedium
                        ?.copyWith(color: theme.inkMuted),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 180),
              child: selected
                  ? Icon(Icons.check_circle, color: accent, key: const ValueKey<bool>(true))
                  : Icon(Icons.circle_outlined,
                      color: theme.dividerColor, key: const ValueKey<bool>(false)),
            ),
          ],
        ),
      ),
    );
  }

  IconData _iconFromKey(String key) => switch (key) {
        'table' => Icons.table_chart_outlined,
        'chart_line' => Icons.show_chart_outlined,
        'vector' => Icons.timeline_outlined,
        'function' => Icons.functions_outlined,
        _ => Icons.book_outlined,
      };
}
