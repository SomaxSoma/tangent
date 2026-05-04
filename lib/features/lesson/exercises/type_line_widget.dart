import 'package:flutter/material.dart';
import 'package:flutter_markdown_plus/flutter_markdown_plus.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../core/theme/theme.dart';
import '../../../data/models/exercise.dart';

/// Single mono `TextField` exercise. After grading, the field's outline
/// turns green/red and becomes read-only.
class TypeLineWidget extends StatefulWidget {
  const TypeLineWidget({
    required this.exercise,
    required this.value,
    required this.graded,
    required this.lastCorrect,
    required this.onChanged,
    super.key,
  });

  final ExerciseTypeLine exercise;
  final String value;
  final bool graded;
  final bool? lastCorrect;
  final ValueChanged<String> onChanged;

  @override
  State<TypeLineWidget> createState() => _TypeLineWidgetState();
}

class _TypeLineWidgetState extends State<TypeLineWidget> {
  late final TextEditingController _ctl =
      TextEditingController(text: widget.value);

  @override
  void didUpdateWidget(covariant TypeLineWidget old) {
    super.didUpdateWidget(old);
    if (!widget.graded && old.graded) {
      _ctl.text = '';
    }
  }

  @override
  void dispose() {
    _ctl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final Color border = widget.graded
        ? (widget.lastCorrect ?? false
            ? const Color(0xFF3F8F4D)
            : theme.colorScheme.error)
        : theme.dividerColor;

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
      children: <Widget>[
        Text('Type the line',
            style: theme.textTheme.labelLarge?.copyWith(
                color: theme.inkMuted, letterSpacing: 1.5)),
        const SizedBox(height: 12),
        MarkdownBody(
          data: widget.exercise.promptMd,
          styleSheet: MarkdownStyleSheet.fromTheme(theme).copyWith(
            p: theme.textTheme.titleLarge?.copyWith(height: 1.4),
          ),
        ),
        if (widget.exercise.supportingMd != null) ...<Widget>[
          const SizedBox(height: 12),
          MarkdownBody(
            data: widget.exercise.supportingMd!,
            styleSheet: MarkdownStyleSheet.fromTheme(theme),
          ),
        ],
        const SizedBox(height: 18),
        Container(
          decoration: BoxDecoration(
            color: theme.codeBg,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: border, width: 2),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          child: TextField(
            controller: _ctl,
            enabled: !widget.graded,
            autocorrect: false,
            enableSuggestions: false,
            decoration: const InputDecoration(
              border: InputBorder.none,
              isDense: true,
              hintText: '...',
            ),
            style: GoogleFonts.jetBrainsMono(
              fontSize: 14,
              color: theme.colorScheme.onSurface,
            ),
            onChanged: widget.onChanged,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'Whitespace and quote style are normalized.',
          style: theme.textTheme.labelMedium
              ?.copyWith(color: theme.inkMuted),
        ),
      ],
    );
  }
}
