import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_markdown_plus/flutter_markdown_plus.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../core/theme/theme.dart';
import '../../../data/models/exercise.dart';

/// Numeric input exercise — graded against `expected` with `tolerance`.
class NumericWidget extends StatefulWidget {
  const NumericWidget({
    required this.exercise,
    required this.value,
    required this.graded,
    required this.lastCorrect,
    required this.onChanged,
    super.key,
  });

  final ExerciseNumeric exercise;
  final String value;
  final bool graded;
  final bool? lastCorrect;
  final ValueChanged<String> onChanged;

  @override
  State<NumericWidget> createState() => _NumericWidgetState();
}

class _NumericWidgetState extends State<NumericWidget> {
  late final TextEditingController _ctl =
      TextEditingController(text: widget.value);

  @override
  void didUpdateWidget(covariant NumericWidget old) {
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
        Text('Numeric',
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
            keyboardType: const TextInputType.numberWithOptions(
                signed: true, decimal: true),
            inputFormatters: <TextInputFormatter>[
              FilteringTextInputFormatter.allow(RegExp(r'[0-9eE+\-.,]')),
            ],
            decoration: InputDecoration(
              border: InputBorder.none,
              isDense: true,
              hintText: '0',
              suffixText: widget.exercise.unit,
              suffixStyle: theme.textTheme.bodyMedium
                  ?.copyWith(color: theme.inkMuted),
            ),
            style: GoogleFonts.jetBrainsMono(
              fontSize: 16,
              color: theme.colorScheme.onSurface,
            ),
            onChanged: widget.onChanged,
          ),
        ),
        if (widget.exercise.tolerance > 0) ...<Widget>[
          const SizedBox(height: 8),
          Text(
            'Tolerance: ±${widget.exercise.tolerance}',
            style: theme.textTheme.labelMedium
                ?.copyWith(color: theme.inkMuted),
          ),
        ],
      ],
    );
  }
}
