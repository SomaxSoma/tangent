import 'package:flutter/material.dart';
import 'package:flutter_markdown_plus/flutter_markdown_plus.dart';

import '../../core/theme/theme.dart';

/// Slide-in strip shown at the bottom of the practice pane after the user
/// submits an answer. Color-coded green/red, with an inline-markdown
/// explanation.
class FeedbackStrip extends StatelessWidget {
  const FeedbackStrip({
    required this.correct,
    required this.explanationMd,
    super.key,
  });

  final bool correct;
  final String explanationMd;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final Color accent = correct ? const Color(0xFF3F8F4D) : theme.colorScheme.error;
    final Color bg = accent.withValues(alpha: 0.08);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
      decoration: BoxDecoration(
        color: bg,
        border: Border(top: BorderSide(color: accent, width: 2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              Icon(
                correct ? Icons.check_circle_rounded : Icons.cancel_rounded,
                color: accent,
                size: 22,
              ),
              const SizedBox(width: 8),
              Text(
                correct ? 'Nice.' : 'Not quite.',
                style: theme.textTheme.titleMedium?.copyWith(color: accent),
              ),
            ],
          ),
          const SizedBox(height: 6),
          MarkdownBody(
            data: explanationMd,
            shrinkWrap: true,
            styleSheet: MarkdownStyleSheet.fromTheme(theme).copyWith(
              p: theme.textTheme.bodyMedium,
              code: theme.textTheme.bodyMedium?.copyWith(
                fontFamily: 'JetBrainsMono',
                backgroundColor: theme.codeBg,
              ),
              codeblockDecoration: BoxDecoration(
                color: theme.codeBg,
                borderRadius: BorderRadius.circular(8),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
