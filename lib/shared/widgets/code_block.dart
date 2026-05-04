import 'package:flutter/material.dart';
import 'package:flutter_highlight/flutter_highlight.dart';
import 'package:flutter_highlight/themes/atom-one-dark.dart';
import 'package:flutter_highlight/themes/atom-one-light.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../core/theme/theme.dart';

/// Syntax-highlighted code with mono font. Wraps the box in a rounded
/// container tinted to [ThemeData.codeBg]. Per-line annotations are not
/// rendered yet — Phase 6 polish will add tap-to-reveal.
class CodeBlock extends StatelessWidget {
  const CodeBlock({
    required this.code,
    this.language = 'python',
    super.key,
  });

  final String code;
  final String language;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final bool isDark = theme.brightness == Brightness.dark;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: theme.codeBg,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: theme.dividerColor),
      ),
      child: HighlightView(
        code,
        language: language,
        theme: isDark ? atomOneDarkTheme : atomOneLightTheme,
        padding: const EdgeInsets.fromLTRB(14, 12, 14, 14),
        textStyle: GoogleFonts.jetBrainsMono(fontSize: 13, height: 1.5),
      ),
    );
  }
}

/// Inline code — small, mono, with light tinted bg.
class InlineCode extends StatelessWidget {
  const InlineCode(this.text, {super.key});
  final String text;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: theme.codeBg,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        text,
        style: GoogleFonts.jetBrainsMono(
          fontSize: 13,
          color: theme.colorScheme.onSurface,
        ),
      ),
    );
  }
}
