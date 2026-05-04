import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/theme/theme.dart';
import '../../data/models/topic.dart';
import 'providers.dart';

/// Review tab — surfaces topics due for spaced-repetition review. MVP
/// behaviour: tapping a card opens that topic's full lesson player; the
/// SRS schedule updates when the lesson completes (already wired in
/// LessonController._persistResults).
class ReviewScreen extends ConsumerWidget {
  const ReviewScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ThemeData theme = Theme.of(context);
    final AsyncValue<List<Topic>> async =
        ref.watch(dueReviewTopicsProvider);

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
        children: <Widget>[
          Text('Review', style: theme.textTheme.displayMedium),
          const SizedBox(height: 6),
          Text(
            'Topics resurfacing today. Hit them while they\'re fresh.',
            style: theme.textTheme.bodyLarge?.copyWith(color: theme.inkMuted),
          ),
          const SizedBox(height: 24),
          async.when(
            loading: () => const Padding(
              padding: EdgeInsets.symmetric(vertical: 40),
              child: Center(child: CircularProgressIndicator()),
            ),
            error: (Object e, _) => Text(
              'Couldn\'t load review queue: $e',
              style: theme.textTheme.bodyMedium
                  ?.copyWith(color: theme.colorScheme.error),
            ),
            data: (List<Topic> topics) {
              if (topics.isEmpty) {
                return _EmptyState(theme: theme);
              }
              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: <Widget>[
                  Text(
                    '${topics.length} due',
                    style: theme.textTheme.labelLarge?.copyWith(
                      color: theme.inkMuted,
                      letterSpacing: 1.6,
                    ),
                  ),
                  const SizedBox(height: 10),
                  for (final Topic t in topics) ...<Widget>[
                    _DueCard(topic: t),
                    const SizedBox(height: 10),
                  ],
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}

class _DueCard extends StatelessWidget {
  const _DueCard({required this.topic});
  final Topic topic;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return InkWell(
      onTap: () => context.push('/lesson/${topic.id}'),
      borderRadius: BorderRadius.circular(18),
      child: Container(
        padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
        decoration: BoxDecoration(
          color: theme.colorScheme.surface,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: theme.dividerColor),
        ),
        child: Row(
          children: <Widget>[
            Container(
              width: 38,
              height: 38,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: theme.accentSoft,
                shape: BoxShape.circle,
              ),
              child: Icon(Icons.refresh_rounded,
                  size: 20, color: theme.colorScheme.primary),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(topic.title, style: theme.textTheme.titleMedium),
                  const SizedBox(height: 2),
                  Text(
                    '${topic.estMinutes} min',
                    style: theme.textTheme.labelMedium
                        ?.copyWith(color: theme.inkMuted),
                  ),
                ],
              ),
            ),
            Icon(Icons.chevron_right_rounded, color: theme.inkMuted),
          ],
        ),
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState({required this.theme});
  final ThemeData theme;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 32),
      child: Column(
        children: <Widget>[
          Icon(Icons.check_circle_outline_rounded,
              size: 56, color: theme.inkMuted),
          const SizedBox(height: 12),
          Text('Nothing due.', style: theme.textTheme.titleLarge),
          const SizedBox(height: 6),
          Text(
            'Come back tomorrow — older topics will resurface on their own schedule.',
            textAlign: TextAlign.center,
            style: theme.textTheme.bodyMedium?.copyWith(color: theme.inkMuted),
          ),
        ],
      ),
    );
  }
}
