import 'package:flutter/material.dart';
import 'package:flutter_math_fork/flutter_math.dart';

import '../../core/theme/theme.dart';

/// Renders a LaTeX expression in a tinted card. [caption] sits below the
/// math in muted body type.
class MathBlock extends StatelessWidget {
  const MathBlock({
    required this.latex,
    this.caption,
    super.key,
  });

  final String latex;
  final String? caption;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(14, 16, 14, 14),
      decoration: BoxDecoration(
        color: theme.codeBg,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: theme.dividerColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: <Widget>[
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Math.tex(
              latex,
              mathStyle: MathStyle.display,
              textStyle: TextStyle(
                fontSize: 18,
                color: theme.colorScheme.onSurface,
              ),
              onErrorFallback: (FlutterMathException e) => Text(
                latex,
                style: theme.textTheme.bodyMedium
                    ?.copyWith(color: theme.colorScheme.error),
              ),
            ),
          ),
          if (caption != null) ...<Widget>[
            const SizedBox(height: 8),
            Text(
              caption!,
              textAlign: TextAlign.center,
              style: theme.textTheme.labelMedium
                  ?.copyWith(color: theme.inkMuted),
            ),
          ],
        ],
      ),
    );
  }
}

/// Inline LaTeX, sized to fit body type. Falls back to the raw string if
/// parsing fails.
class InlineMath extends StatelessWidget {
  const InlineMath(this.latex, {super.key});
  final String latex;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return Math.tex(
      latex,
      mathStyle: MathStyle.text,
      textStyle: theme.textTheme.bodyLarge,
      onErrorFallback: (_) =>
          Text(latex, style: theme.textTheme.bodyLarge),
    );
  }
}
