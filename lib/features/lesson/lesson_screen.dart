import 'package:flutter/material.dart';

import '../../core/theme/theme.dart';

/// Stub for the lesson player. The real three-pane Concept / Walkthrough /
/// Practice flow lands in Phase 4. For now, tapping a topic node lands here
/// with the topic id so the route is exercised end-to-end.
class LessonScreen extends StatelessWidget {
  const LessonScreen({required this.topicId, super.key});

  final String topicId;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(topicId, style: theme.textTheme.titleMedium),
        backgroundColor: theme.scaffoldBackgroundColor,
        elevation: 0,
      ),
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                Icon(Icons.construction_outlined,
                    size: 56, color: theme.inkMuted),
                const SizedBox(height: 16),
                Text('Lesson player — Phase 4',
                    style: theme.textTheme.titleLarge),
                const SizedBox(height: 8),
                Text(
                  'You tapped topic "$topicId". '
                  'The three-pane Concept → Walkthrough → Practice flow '
                  'lands in Phase 4.',
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodyMedium
                      ?.copyWith(color: theme.inkMuted),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
