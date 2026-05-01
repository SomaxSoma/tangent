import 'package:flutter/material.dart';

import '../../core/theme/theme.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              Text('Tangent', style: theme.textTheme.displayLarge),
              const SizedBox(height: 8),
              Text(
                'the curve always finds you',
                style: theme.textTheme.bodyMedium?.copyWith(color: theme.inkMuted),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
