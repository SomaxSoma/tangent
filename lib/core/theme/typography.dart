import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Builds the body text theme. Display styles use Fraunces (italic, weighty);
/// body uses Manrope; mono is JetBrains Mono via [monoStyle].
TextTheme buildTextTheme(Color ink) {
  final TextStyle display = GoogleFonts.fraunces(
    fontStyle: FontStyle.italic,
    fontWeight: FontWeight.w600,
    color: ink,
  );
  final TextStyle body = GoogleFonts.manrope(color: ink);

  return TextTheme(
    displayLarge:  display.copyWith(fontSize: 40, height: 1.05, letterSpacing: -0.5),
    displayMedium: display.copyWith(fontSize: 30, height: 1.10, letterSpacing: -0.3),
    headlineSmall: display.copyWith(fontSize: 22, height: 1.15),
    titleLarge:    body.copyWith(fontSize: 18, fontWeight: FontWeight.w600),
    titleMedium:   body.copyWith(fontSize: 16, fontWeight: FontWeight.w600),
    bodyLarge:     body.copyWith(fontSize: 16, height: 1.45),
    bodyMedium:    body.copyWith(fontSize: 14, height: 1.50),
    labelLarge:    body.copyWith(fontSize: 14, fontWeight: FontWeight.w600),
    labelMedium:   body.copyWith(fontSize: 12, fontWeight: FontWeight.w500),
  );
}

TextStyle monoStyle({required Color color, double size = 13.5}) =>
    GoogleFonts.jetBrainsMono(color: color, fontSize: size, height: 1.45);
