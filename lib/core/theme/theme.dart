import 'package:flutter/material.dart';

import 'colors.dart';
import 'typography.dart';

ThemeData lightTheme() => _build(
      brightness: Brightness.light,
      bg: TangentColors.bgLight,
      ink: TangentColors.inkLight,
      inkMuted: TangentColors.inkMutedLight,
      accent: TangentColors.accent,
      accentSoft: TangentColors.accentSoftLight,
      error: TangentColors.errorLight,
      divider: TangentColors.dividerLight,
      codeBg: TangentColors.codeBgLight,
    );

ThemeData darkTheme() => _build(
      brightness: Brightness.dark,
      bg: TangentColors.bgDark,
      ink: TangentColors.inkDark,
      inkMuted: TangentColors.inkMutedDark,
      accent: TangentColors.accentDark,
      accentSoft: TangentColors.accentSoftDark,
      error: TangentColors.errorDark,
      divider: TangentColors.dividerDark,
      codeBg: TangentColors.codeBgDark,
    );

ThemeData _build({
  required Brightness brightness,
  required Color bg,
  required Color ink,
  required Color inkMuted,
  required Color accent,
  required Color accentSoft,
  required Color error,
  required Color divider,
  required Color codeBg,
}) {
  final ColorScheme scheme = ColorScheme(
    brightness: brightness,
    primary: accent,
    onPrimary: brightness == Brightness.light ? Colors.white : TangentColors.bgDark,
    secondary: accent,
    onSecondary: brightness == Brightness.light ? Colors.white : TangentColors.bgDark,
    surface: bg,
    onSurface: ink,
    surfaceContainerHighest:
        brightness == Brightness.light ? const Color(0xFFEEE7D6) : const Color(0xFF1B1916),
    error: error,
    onError: Colors.white,
  );

  return ThemeData(
    useMaterial3: true,
    colorScheme: scheme,
    scaffoldBackgroundColor: bg,
    textTheme: buildTextTheme(ink),
    dividerColor: divider,
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        minimumSize: const Size.fromHeight(54),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        textStyle: const TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
      ),
    ),
    cardTheme: CardThemeData(
      color: scheme.surfaceContainerHighest,
      elevation: 0,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
    ),
    extensions: <ThemeExtension<dynamic>>[
      _TangentSurfaces(inkMuted: inkMuted, accentSoft: accentSoft, codeBg: codeBg),
    ],
  );
}

class _TangentSurfaces extends ThemeExtension<_TangentSurfaces> {
  const _TangentSurfaces({
    required this.inkMuted,
    required this.accentSoft,
    required this.codeBg,
  });

  final Color inkMuted;
  final Color accentSoft;
  final Color codeBg;

  @override
  _TangentSurfaces copyWith({Color? inkMuted, Color? accentSoft, Color? codeBg}) =>
      _TangentSurfaces(
        inkMuted: inkMuted ?? this.inkMuted,
        accentSoft: accentSoft ?? this.accentSoft,
        codeBg: codeBg ?? this.codeBg,
      );

  @override
  _TangentSurfaces lerp(ThemeExtension<_TangentSurfaces>? other, double t) {
    if (other is! _TangentSurfaces) return this;
    return _TangentSurfaces(
      inkMuted: Color.lerp(inkMuted, other.inkMuted, t)!,
      accentSoft: Color.lerp(accentSoft, other.accentSoft, t)!,
      codeBg: Color.lerp(codeBg, other.codeBg, t)!,
    );
  }
}

extension TangentSurfacesX on ThemeData {
  Color get inkMuted   => extension<_TangentSurfaces>()!.inkMuted;
  Color get accentSoft => extension<_TangentSurfaces>()!.accentSoft;
  Color get codeBg     => extension<_TangentSurfaces>()!.codeBg;
}
