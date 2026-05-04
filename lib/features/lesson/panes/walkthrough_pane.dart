import 'package:flutter/material.dart';
import 'package:flutter_markdown_plus/flutter_markdown_plus.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../core/theme/theme.dart';
import '../../../data/models/topic.dart';
import '../../../data/models/walkthrough_block.dart';
import '../../../shared/widgets/code_block.dart';
import '../../../shared/widgets/math_block.dart';

/// Second pane: the topic's ordered walkthrough — text + code + math + table.
/// Charts are part of the schema but rendered only in Phase 6 (fl_chart).
class WalkthroughPane extends StatelessWidget {
  const WalkthroughPane({required this.topic, super.key});
  final Topic topic;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return ListView.separated(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
      itemCount: topic.walkthroughBlocks.length + 1,
      separatorBuilder: (_, _) => const SizedBox(height: 16),
      itemBuilder: (BuildContext context, int i) {
        if (i == 0) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 4),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text('Walkthrough',
                    style: theme.textTheme.labelLarge?.copyWith(
                      color: theme.inkMuted,
                      letterSpacing: 1.5,
                    )),
                const SizedBox(height: 4),
                Text(topic.title, style: theme.textTheme.headlineSmall),
              ],
            ),
          );
        }
        final WalkthroughBlock block = topic.walkthroughBlocks[i - 1];
        return _renderBlock(context, block);
      },
    );
  }

  Widget _renderBlock(BuildContext context, WalkthroughBlock block) {
    final ThemeData theme = Theme.of(context);
    return switch (block) {
      WalkthroughText(:final markdown) => MarkdownBody(
          data: markdown,
          styleSheet: MarkdownStyleSheet.fromTheme(theme).copyWith(
            p: theme.textTheme.bodyLarge?.copyWith(height: 1.55),
            code: theme.textTheme.bodyMedium?.copyWith(
              fontFamily: GoogleFonts.jetBrainsMono().fontFamily,
              backgroundColor: theme.codeBg,
            ),
          ),
        ),
      WalkthroughCode(:final code, :final language) =>
        CodeBlock(code: code, language: language),
      WalkthroughMath(:final latex, :final caption) =>
        MathBlock(latex: latex, caption: caption),
      WalkthroughTable(:final columns, :final rows, :final caption) =>
        _Table(columns: columns, rows: rows, caption: caption),
      WalkthroughChart() => Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: theme.codeBg,
            borderRadius: BorderRadius.circular(14),
          ),
          child: Text(
            '[chart — Phase 6]',
            style: theme.textTheme.bodyMedium
                ?.copyWith(color: theme.inkMuted),
          ),
        ),
    };
  }
}

class _Table extends StatelessWidget {
  const _Table({
    required this.columns,
    required this.rows,
    this.caption,
  });
  final List<String> columns;
  final List<List<String>> rows;
  final String? caption;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return Container(
      decoration: BoxDecoration(
        color: theme.codeBg,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: theme.dividerColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 10, 12, 10),
            child: Row(
              children: <Widget>[
                for (int c = 0; c < columns.length; c++)
                  Expanded(
                    child: Text(
                      columns[c],
                      style: theme.textTheme.labelLarge,
                    ),
                  ),
              ],
            ),
          ),
          Container(height: 1, color: theme.dividerColor),
          for (int r = 0; r < rows.length; r++) ...<Widget>[
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 10, 12, 10),
              child: Row(
                children: <Widget>[
                  for (int c = 0; c < rows[r].length; c++)
                    Expanded(
                      child: Text(
                        rows[r][c],
                        style: theme.textTheme.bodyMedium,
                      ),
                    ),
                ],
              ),
            ),
            if (r < rows.length - 1)
              Container(height: 1, color: theme.dividerColor.withValues(alpha: 0.4)),
          ],
          if (caption != null) ...<Widget>[
            Container(height: 1, color: theme.dividerColor),
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 8, 12, 10),
              child: Text(
                caption!,
                style: theme.textTheme.labelMedium
                    ?.copyWith(color: theme.inkMuted),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
