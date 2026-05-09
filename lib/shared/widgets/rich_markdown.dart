import 'package:flutter/material.dart';
import 'package:flutter_markdown_plus/flutter_markdown_plus.dart';
import 'package:flutter_math_fork/flutter_math.dart';
import 'package:google_fonts/google_fonts.dart';
// `markdown` is a transitive dependency of `flutter_markdown_plus` — we
// pull it in directly to register custom inline syntaxes.
// ignore: depend_on_referenced_packages
import 'package:markdown/markdown.dart' as md;

import '../../core/theme/theme.dart';

/// Drop-in replacement for `MarkdownBody` that also renders LaTeX:
///   • `$...$`     → inline math
///   • `$$...$$`   → display-mode math (centered, bigger)
///
/// Inline syntaxes are tried in order, so the `$$...$$` matcher comes
/// first and consumes any double-dollar spans before the single-dollar
/// matcher gets a chance.
class RichMarkdown extends StatelessWidget {
  const RichMarkdown({
    required this.data,
    this.styleSheet,
    super.key,
  });

  final String data;
  final MarkdownStyleSheet? styleSheet;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return MarkdownBody(
      data: data,
      shrinkWrap: true,
      extensionSet: md.ExtensionSet(
        md.ExtensionSet.gitHubFlavored.blockSyntaxes,
        <md.InlineSyntax>[
          _BlockMathSyntax(),
          _InlineMathSyntax(),
          ...md.ExtensionSet.gitHubFlavored.inlineSyntaxes,
        ],
      ),
      builders: <String, MarkdownElementBuilder>{
        'math_inline': _InlineMathBuilder(theme),
        'math_block': _BlockMathBuilder(theme),
      },
      styleSheet: styleSheet ?? _defaultStyle(theme),
    );
  }

  static MarkdownStyleSheet _defaultStyle(ThemeData theme) =>
      MarkdownStyleSheet.fromTheme(theme).copyWith(
        p: theme.textTheme.bodyLarge?.copyWith(height: 1.55),
        strong: theme.textTheme.bodyLarge
            ?.copyWith(fontWeight: FontWeight.w700),
        em: theme.textTheme.bodyLarge?.copyWith(fontStyle: FontStyle.italic),
        code: theme.textTheme.bodyMedium?.copyWith(
          fontFamily: GoogleFonts.jetBrainsMono().fontFamily,
          backgroundColor: theme.codeBg,
          color: theme.colorScheme.onSurface,
        ),
        codeblockDecoration: BoxDecoration(
          color: theme.codeBg,
          borderRadius: BorderRadius.circular(10),
        ),
        listBullet: theme.textTheme.bodyLarge,
      );
}

/// Matches `$$...$$` (non-greedy, can't contain another `$`). Emits a
/// `math_block` element so the builder renders it as display-mode math.
class _BlockMathSyntax extends md.InlineSyntax {
  _BlockMathSyntax() : super(r'\$\$([^\$]+?)\$\$');

  @override
  bool onMatch(md.InlineParser parser, Match match) {
    parser.addNode(md.Element.text('math_block', match[1]!));
    return true;
  }
}

/// Matches `$...$` (non-greedy). Runs after `$$...$$` so doubles win.
class _InlineMathSyntax extends md.InlineSyntax {
  _InlineMathSyntax() : super(r'\$([^\$]+?)\$');

  @override
  bool onMatch(md.InlineParser parser, Match match) {
    parser.addNode(md.Element.text('math_inline', match[1]!));
    return true;
  }
}

class _InlineMathBuilder extends MarkdownElementBuilder {
  _InlineMathBuilder(this.theme);
  final ThemeData theme;

  // visitElementAfter is the reliable path for inline custom elements in
  // flutter_markdown_plus — visitText's widget return gets swallowed when
  // the element is inline. We grab the LaTeX from element.textContent.
  @override
  Widget? visitElementAfter(md.Element element, TextStyle? preferredStyle) {
    final String latex = element.textContent;
    final TextStyle effective = preferredStyle ??
        theme.textTheme.bodyLarge ??
        TextStyle(color: theme.colorScheme.onSurface);
    return Math.tex(
      latex,
      mathStyle: MathStyle.text,
      textStyle: effective,
      onErrorFallback: (FlutterMathException _) =>
          Text(latex, style: effective),
    );
  }
}

class _BlockMathBuilder extends MarkdownElementBuilder {
  _BlockMathBuilder(this.theme);
  final ThemeData theme;

  @override
  bool isBlockElement() => true;

  @override
  Widget? visitElementAfter(md.Element element, TextStyle? preferredStyle) {
    final String latex = element.textContent;
    return Container(
      width: double.infinity,
      alignment: Alignment.center,
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Math.tex(
          latex,
          mathStyle: MathStyle.display,
          textStyle: TextStyle(
            fontSize: 18,
            color: theme.colorScheme.onSurface,
          ),
          onErrorFallback: (FlutterMathException _) => Text(latex),
        ),
      ),
    );
  }
}
