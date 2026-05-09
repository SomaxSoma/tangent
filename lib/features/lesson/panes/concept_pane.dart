import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_markdown_plus/flutter_markdown_plus.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../core/theme/theme.dart';
import '../../../data/models/topic.dart';
import '../../../shared/widgets/rich_markdown.dart';

/// First pane: the concept blurb + the AI-safety use-case framing for the
/// topic. Two stacked markdown blocks separated by a soft divider.
class ConceptPane extends StatelessWidget {
  const ConceptPane({required this.topic, super.key});
  final Topic topic;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final MarkdownStyleSheet style = MarkdownStyleSheet.fromTheme(theme).copyWith(
      p: theme.textTheme.bodyLarge?.copyWith(height: 1.55),
      h1: theme.textTheme.displayMedium,
      h2: theme.textTheme.headlineSmall,
      strong: theme.textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w700),
      code: theme.textTheme.bodyMedium?.copyWith(
        fontFamily: GoogleFonts.jetBrainsMono().fontFamily,
        backgroundColor: theme.codeBg,
      ),
      codeblockDecoration: BoxDecoration(
        color: theme.codeBg,
        borderRadius: BorderRadius.circular(10),
      ),
    );

    final List<Widget> children = <Widget>[
      Text(topic.title, style: theme.textTheme.displayMedium),
      const SizedBox(height: 12),
      Text('Concept',
          style: theme.textTheme.labelLarge
              ?.copyWith(color: theme.inkMuted, letterSpacing: 1.5)),
      const SizedBox(height: 8),
      RichMarkdown(data: topic.conceptMarkdown, styleSheet: style),
      const SizedBox(height: 26),
      Container(
        padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
        decoration: BoxDecoration(
          color: theme.accentSoft,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Row(
              children: <Widget>[
                Icon(Icons.shield_outlined,
                    size: 18, color: theme.colorScheme.primary),
                const SizedBox(width: 6),
                Text('Why this for AI safety',
                    style: theme.textTheme.labelLarge?.copyWith(
                      color: theme.colorScheme.primary,
                      letterSpacing: 1.2,
                    )),
              ],
            ),
            const SizedBox(height: 6),
            RichMarkdown(data: topic.useCaseMarkdown, styleSheet: style),
          ],
        ),
      ),
    ];

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
      children: <Widget>[
        for (int i = 0; i < children.length; i++)
          children[i]
              .animate(delay: (i * 60).ms)
              .fadeIn(duration: 360.ms, curve: Curves.easeOut)
              .moveY(begin: 12, end: 0, curve: Curves.easeOut),
      ],
    );
  }
}
