import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/theme/theme.dart';
import '../../data/models/exercise.dart';
import '../../shared/widgets/feedback_strip.dart';
import '../../shared/widgets/primary_button.dart';
import '../../shared/widgets/progress_dots.dart';
import '../lesson/exercises/fill_blank_widget.dart';
import '../lesson/exercises/mcq_widget.dart';
import '../lesson/exercises/numeric_widget.dart';
import '../lesson/exercises/type_line_widget.dart';
import 'checkpoint_controller.dart';
import 'checkpoint_state.dart';

class CheckpointScreen extends ConsumerWidget {
  const CheckpointScreen({required this.domainSlug, super.key});
  final String domainSlug;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ThemeData theme = Theme.of(context);
    final AsyncValue<CheckpointState> async =
        ref.watch(checkpointControllerProvider(domainSlug));

    return Scaffold(
      body: SafeArea(
        child: async.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (Object e, _) => Center(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Text('$e',
                  style: theme.textTheme.bodyMedium
                      ?.copyWith(color: theme.colorScheme.error)),
            ),
          ),
          data: (CheckpointState s) {
            if (s.done) {
              return _SummaryView(state: s);
            }
            return Column(
              children: <Widget>[
                _TopBar(state: s),
                Expanded(child: _Body(state: s, domainSlug: domainSlug)),
                if (s.feedback != null)
                  FeedbackStrip(
                    correct: s.feedback!.correct,
                    explanationMd: s.feedback!.explanationMd,
                  ),
                _BottomBar(state: s, domainSlug: domainSlug),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _TopBar extends StatelessWidget {
  const _TopBar({required this.state});
  final CheckpointState state;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(8, 6, 20, 4),
      child: Row(
        children: <Widget>[
          IconButton(
            icon: const Icon(Icons.close_rounded),
            onPressed: () => context.pop(),
            tooltip: 'Close checkpoint',
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  '${state.domainName} checkpoint',
                  style: theme.textTheme.titleMedium,
                ),
                const SizedBox(height: 6),
                ProgressDots(current: state.index, total: state.total),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Body extends ConsumerWidget {
  const _Body({required this.state, required this.domainSlug});
  final CheckpointState state;
  final String domainSlug;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ThemeData theme = Theme.of(context);
    final CheckpointController c =
        ref.read(checkpointControllerProvider(domainSlug).notifier);
    final Exercise ex = state.current.exercise;

    return Column(
      children: <Widget>[
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 0),
          child: Row(
            children: <Widget>[
              Icon(Icons.label_outline_rounded,
                  size: 14, color: theme.inkMuted),
              const SizedBox(width: 4),
              Expanded(
                child: Text(
                  state.current.topicTitle,
                  style: theme.textTheme.labelMedium
                      ?.copyWith(color: theme.inkMuted),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ),
        Expanded(child: _renderExercise(c, ex, state)),
      ],
    );
  }

  Widget _renderExercise(
      CheckpointController c, Exercise ex, CheckpointState s) {
    return switch (ex) {
      ExerciseMcq() => McqWidget(
          exercise: ex,
          selected: (s.currentResponse as List<int>?) ?? const <int>[],
          graded: s.feedback != null,
          onChanged: (List<int> picks) => c.setResponse(picks),
        ),
      ExerciseFillBlank() => FillBlankWidget(
          exercise: ex,
          values: (s.currentResponse as List<String>?) ??
              List<String>.filled(ex.blanks.length, ''),
          graded: s.feedback != null,
          perBlankCorrect: s.feedback?.perBlankCorrect ?? const <bool>[],
          onChanged: (List<String> v) => c.setResponse(v),
        ),
      ExerciseTypeLine() => TypeLineWidget(
          exercise: ex,
          value: (s.currentResponse as String?) ?? '',
          graded: s.feedback != null,
          lastCorrect: s.feedback?.correct,
          onChanged: (String v) => c.setResponse(v),
        ),
      ExerciseNumeric() => NumericWidget(
          exercise: ex,
          value: (s.currentResponse as String?) ?? '',
          graded: s.feedback != null,
          lastCorrect: s.feedback?.correct,
          onChanged: (String v) => c.setResponse(v),
        ),
    };
  }
}

class _BottomBar extends ConsumerWidget {
  const _BottomBar({required this.state, required this.domainSlug});
  final CheckpointState state;
  final String domainSlug;

  bool get _hasResponse {
    final Object? r = state.currentResponse;
    if (r == null) return false;
    if (r is String) return r.trim().isNotEmpty;
    if (r is List<dynamic>) {
      if (r.isEmpty) return false;
      if (r is List<String>) return r.any((String s) => s.trim().isNotEmpty);
      return true;
    }
    return true;
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final CheckpointController c =
        ref.read(checkpointControllerProvider(domainSlug).notifier);

    final (String label, VoidCallback? onPressed) = state.feedback == null
        ? ('Submit', _hasResponse ? c.submit : null)
        : (state.isLast ? 'See results' : 'Continue', c.nextItem);

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
      child: PrimaryButton(label: label, onPressed: onPressed),
    );
  }
}

class _SummaryView extends StatelessWidget {
  const _SummaryView({required this.state});
  final CheckpointState state;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final double overall =
        state.total == 0 ? 0 : state.correct / state.total;
    final Map<String, ({String title, int correct, int total})> byTopic =
        state.accuracyByTopic();
    // Sort topics by accuracy ascending — weakest first for review prompt.
    final List<MapEntry<String, ({String title, int correct, int total})>>
        ranked = byTopic.entries.toList()
          ..sort((a, b) {
            final double aa = a.value.total == 0
                ? 0
                : a.value.correct / a.value.total;
            final double bb = b.value.total == 0
                ? 0
                : b.value.correct / b.value.total;
            return aa.compareTo(bb);
          });

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
        children: <Widget>[
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              Text('${state.domainName} results',
                  style: theme.textTheme.headlineSmall),
              IconButton(
                icon: const Icon(Icons.close_rounded),
                onPressed: () => context.pop(),
                tooltip: 'Close',
              ),
            ],
          ),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
            decoration: BoxDecoration(
              color: theme.accentSoft,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              children: <Widget>[
                Icon(Icons.shield_rounded,
                    size: 32, color: theme.colorScheme.primary),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        '${state.correct} of ${state.total} correct '
                        '(${(overall * 100).round()}%)',
                        style: theme.textTheme.titleLarge,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        overall >= 0.9
                            ? 'Solid mastery across the board.'
                            : overall >= 0.6
                                ? 'You\'re mostly there. Drill the weak spots below.'
                                : 'Time to revisit. Use the list below to focus your review.',
                        style: theme.textTheme.bodyMedium,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          Text('BY TOPIC',
              style: theme.textTheme.labelLarge?.copyWith(
                color: theme.inkMuted,
                letterSpacing: 1.6,
              )),
          const SizedBox(height: 8),
          for (final MapEntry<String, ({String title, int correct, int total})>
              e in ranked) ...<Widget>[
            _TopicRow(
              topicId: e.key,
              row: e.value,
            ),
            const SizedBox(height: 8),
          ],
        ],
      ),
    );
  }
}

class _TopicRow extends StatelessWidget {
  const _TopicRow({required this.topicId, required this.row});
  final String topicId;
  final ({String title, int correct, int total}) row;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final double pct = row.total == 0 ? 0 : row.correct / row.total;
    final Color tone = pct >= 0.9
        ? const Color(0xFF3F8F4D)
        : pct < 0.6
            ? theme.colorScheme.error
            : theme.colorScheme.primary;

    return InkWell(
      onTap: () => context.push('/lesson/$topicId'),
      borderRadius: BorderRadius.circular(14),
      child: Container(
        padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
        decoration: BoxDecoration(
          color: theme.colorScheme.surface,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: theme.dividerColor),
        ),
        child: Row(
          children: <Widget>[
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(row.title, style: theme.textTheme.titleMedium),
                  const SizedBox(height: 2),
                  Text(
                    '${row.correct}/${row.total} · ${(pct * 100).round()}%',
                    style: theme.textTheme.labelMedium
                        ?.copyWith(color: tone),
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
