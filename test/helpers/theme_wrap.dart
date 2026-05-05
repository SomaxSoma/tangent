import 'package:flutter/material.dart';

import 'package:tangent/core/theme/theme.dart';

/// Wraps [child] in a `MaterialApp` with Tangent's light theme and a sized
/// scaffold body. Use in widget tests that exercise renderers reading
/// `theme.inkMuted` / `theme.codeBg` / `theme.accentSoft` extensions.
Widget wrap(Widget child) => MaterialApp(
      theme: lightTheme(),
      home: Scaffold(
        body: SizedBox(
          width: 400,
          height: 800,
          child: child,
        ),
      ),
    );
