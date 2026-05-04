import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../core/theme/theme.dart';
import '../../../data/models/exercise.dart';

/// Renders a fill-blank exercise. The template is split on `{{N}}` markers
/// and inline `TextField`s are inserted at each blank, in monospace font.
/// After grading, each blank colors green/red individually.
class FillBlankWidget extends StatefulWidget {
  const FillBlankWidget({
    required this.exercise,
    required this.values,
    required this.graded,
    required this.perBlankCorrect,
    required this.onChanged,
    super.key,
  });

  final ExerciseFillBlank exercise;
  final List<String> values;
  final bool graded;
  final List<bool> perBlankCorrect;
  final ValueChanged<List<String>> onChanged;

  @override
  State<FillBlankWidget> createState() => _FillBlankWidgetState();
}

class _FillBlankWidgetState extends State<FillBlankWidget> {
  late final List<TextEditingController> _controllers = <TextEditingController>[
    for (int i = 0; i < widget.exercise.blanks.length; i++)
      TextEditingController(
          text: i < widget.values.length ? widget.values[i] : ''),
  ];

  @override
  void didUpdateWidget(covariant FillBlankWidget old) {
    super.didUpdateWidget(old);
    // After Continue → next exercise, parent passes empty values; sync.
    if (!widget.graded && old.graded) {
      for (final TextEditingController c in _controllers) {
        c.text = '';
      }
    }
  }

  @override
  void dispose() {
    for (final TextEditingController c in _controllers) {
      c.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final List<_Segment> segments = _split(widget.exercise.templateMd);

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
      children: <Widget>[
        Text('Fill in the blanks',
            style: theme.textTheme.labelLarge?.copyWith(
                color: theme.inkMuted, letterSpacing: 1.5)),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
          decoration: BoxDecoration(
            color: theme.codeBg,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: theme.dividerColor),
          ),
          child: Wrap(
            crossAxisAlignment: WrapCrossAlignment.center,
            children: <Widget>[
              for (final _Segment s in segments)
                if (s.isText)
                  Text(
                    s.text,
                    style: GoogleFonts.jetBrainsMono(
                      fontSize: 14,
                      height: 1.6,
                      color: theme.colorScheme.onSurface,
                    ),
                  )
                else
                  _BlankField(
                    controller: _controllers[s.index],
                    enabled: !widget.graded,
                    correct: widget.graded &&
                            s.index < widget.perBlankCorrect.length
                        ? widget.perBlankCorrect[s.index]
                        : null,
                    onChanged: (_) => widget.onChanged(<String>[
                      for (final TextEditingController c in _controllers) c.text,
                    ]),
                  ),
            ],
          ),
        ),
      ],
    );
  }

  /// Splits `... text {{N}} text ...` into ordered segments. `{{N}}` blanks
  /// become index = N - 1 (0-based for the controller list).
  List<_Segment> _split(String template) {
    final List<_Segment> out = <_Segment>[];
    final RegExp re = RegExp(r'\{\{(\d+)\}\}');
    int last = 0;
    for (final Match m in re.allMatches(template)) {
      if (m.start > last) {
        out.add(_Segment.text(template.substring(last, m.start)));
      }
      final int idx = (int.parse(m.group(1)!) - 1)
          .clamp(0, widget.exercise.blanks.length - 1);
      out.add(_Segment.blank(idx));
      last = m.end;
    }
    if (last < template.length) {
      out.add(_Segment.text(template.substring(last)));
    }
    return out;
  }
}

class _BlankField extends StatelessWidget {
  const _BlankField({
    required this.controller,
    required this.enabled,
    required this.correct,
    required this.onChanged,
  });

  final TextEditingController controller;
  final bool enabled;
  final bool? correct;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final Color border = correct == null
        ? theme.colorScheme.primary
        : (correct! ? const Color(0xFF3F8F4D) : theme.colorScheme.error);
    return ConstrainedBox(
      constraints: const BoxConstraints(minWidth: 60, maxWidth: 180),
      child: IntrinsicWidth(
        child: TextField(
          controller: controller,
          enabled: enabled,
          autocorrect: false,
          enableSuggestions: false,
          style: GoogleFonts.jetBrainsMono(
            fontSize: 14,
            color: theme.colorScheme.onSurface,
          ),
          decoration: InputDecoration(
            isDense: true,
            contentPadding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
            enabledBorder: UnderlineInputBorder(
              borderSide: BorderSide(color: border, width: 2),
            ),
            focusedBorder: UnderlineInputBorder(
              borderSide: BorderSide(color: border, width: 2),
            ),
            disabledBorder: UnderlineInputBorder(
              borderSide: BorderSide(color: border, width: 2),
            ),
          ),
          onChanged: onChanged,
        ),
      ),
    );
  }
}

class _Segment {
  const _Segment._(this.text, this.index);
  factory _Segment.text(String t) => _Segment._(t, -1);
  factory _Segment.blank(int i) => _Segment._('', i);

  final String text;
  final int index;

  bool get isText => index < 0;
}
