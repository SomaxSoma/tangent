import 'package:flutter/material.dart';
import 'package:flutter_markdown_plus/flutter_markdown_plus.dart';

import '../../../core/theme/theme.dart';
import '../../../data/models/exercise.dart';
import '../../../shared/widgets/answer_chip.dart';
import '../../../shared/widgets/code_block.dart';
import '../../../shared/widgets/math_block.dart';
import '../../../shared/widgets/rich_markdown.dart';

/// Renders an MCQ. Single- or multi-select based on `correctIndices.length`.
/// After grading, every chip turns into one of correct/incorrect/missed.
class McqWidget extends StatelessWidget {
  const McqWidget({
    required this.exercise,
    required this.selected,
    required this.graded,
    required this.onChanged,
    super.key,
  });

  final ExerciseMcq exercise;
  final List<int> selected;
  final bool graded;
  final ValueChanged<List<int>> onChanged;

  bool get _multiSelect => exercise.correctIndices.length > 1;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 8),
      children: <Widget>[
        RichMarkdown(
          data: exercise.promptMd,
          styleSheet: MarkdownStyleSheet.fromTheme(theme).copyWith(
            p: theme.textTheme.titleLarge?.copyWith(height: 1.4),
          ),
        ),
        if (exercise.supportingCode != null) ...<Widget>[
          const SizedBox(height: 14),
          CodeBlock(code: exercise.supportingCode!),
        ],
        if (exercise.supportingLatex != null) ...<Widget>[
          const SizedBox(height: 14),
          MathBlock(latex: exercise.supportingLatex!),
        ],
        const SizedBox(height: 18),
        for (int i = 0; i < exercise.options.length; i++) ...<Widget>[
          AnswerChip(
            label: exercise.options[i],
            mode: _modeFor(i),
            onTap: graded ? null : () => _toggle(i),
          ),
          const SizedBox(height: 10),
        ],
        if (!_multiSelect)
          Padding(
            padding: const EdgeInsets.only(top: 4),
            child: Text(
              'Choose one.',
              style: theme.textTheme.labelMedium
                  ?.copyWith(color: theme.inkMuted),
            ),
          )
        else
          Padding(
            padding: const EdgeInsets.only(top: 4),
            child: Text(
              'Choose all that apply.',
              style: theme.textTheme.labelMedium
                  ?.copyWith(color: theme.inkMuted),
            ),
          ),
      ],
    );
  }

  void _toggle(int i) {
    final List<int> next;
    if (_multiSelect) {
      next = List<int>.from(selected);
      if (!next.remove(i)) next.add(i);
    } else {
      next = <int>[i];
    }
    onChanged(next);
  }

  ChipMode _modeFor(int i) {
    if (!graded) {
      return selected.contains(i) ? ChipMode.selected : ChipMode.idle;
    }
    final bool isCorrectAnswer = exercise.correctIndices.contains(i);
    final bool wasPicked = selected.contains(i);
    if (wasPicked && isCorrectAnswer) return ChipMode.correct;
    if (wasPicked && !isCorrectAnswer) return ChipMode.incorrect;
    if (!wasPicked && isCorrectAnswer) return ChipMode.missed;
    return ChipMode.idle;
  }
}
