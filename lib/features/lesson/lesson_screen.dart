import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/theme/theme.dart';
import '../../shared/widgets/primary_button.dart';
import 'lesson_controller.dart';
import 'lesson_state.dart';
import 'panes/concept_pane.dart';
import 'panes/practice_pane.dart';
import 'panes/walkthrough_pane.dart';

class LessonScreen extends ConsumerStatefulWidget {
  const LessonScreen({required this.topicId, super.key});
  final String topicId;

  @override
  ConsumerState<LessonScreen> createState() => _LessonScreenState();
}

class _LessonScreenState extends ConsumerState<LessonScreen> {
  final PageController _pageCtrl = PageController();

  @override
  void dispose() {
    _pageCtrl.dispose();
    super.dispose();
  }

  void _animateTo(int page) {
    if (!_pageCtrl.hasClients) return;
    _pageCtrl.animateToPage(
      page,
      duration: const Duration(milliseconds: 280),
      curve: Curves.easeOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final AsyncValue<LessonState> async =
        ref.watch(lessonControllerProvider(widget.topicId));

    // Drive the PageView from the controller's stage.
    ref.listen<AsyncValue<LessonState>>(
      lessonControllerProvider(widget.topicId),
      (AsyncValue<LessonState>? prev, AsyncValue<LessonState> next) {
        final LessonState? n = next.valueOrNull;
        if (n == null) return;
        final int target = switch (n.stage) {
          LessonStage.concept => 0,
          LessonStage.walkthrough => 1,
          LessonStage.practice => 2,
          LessonStage.done => 2,
        };
        if (_pageCtrl.hasClients &&
            (_pageCtrl.page?.round() ?? 0) != target) {
          _animateTo(target);
        }
      },
    );

    return Scaffold(
      body: SafeArea(
        child: async.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (Object e, _) => Center(
            child: Text('$e',
                style: theme.textTheme.bodyMedium
                    ?.copyWith(color: theme.colorScheme.error)),
          ),
          data: (LessonState s) => Column(
            children: <Widget>[
              _TopBar(stage: s.stage),
              Expanded(
                child: PageView(
                  controller: _pageCtrl,
                  physics: const NeverScrollableScrollPhysics(),
                  children: <Widget>[
                    ConceptPane(topic: s.topic),
                    WalkthroughPane(topic: s.topic),
                    s.stage == LessonStage.done
                        ? _DoneView(state: s)
                        : PracticePane(topicId: widget.topicId),
                  ],
                ),
              ),
              _BottomBar(state: s, topicId: widget.topicId),
            ],
          ),
        ),
      ),
    );
  }
}

class _TopBar extends StatelessWidget {
  const _TopBar({required this.stage});
  final LessonStage stage;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final int idx = switch (stage) {
      LessonStage.concept => 0,
      LessonStage.walkthrough => 1,
      LessonStage.practice => 2,
      LessonStage.done => 3,
    };
    return Padding(
      padding: const EdgeInsets.fromLTRB(8, 6, 16, 0),
      child: Row(
        children: <Widget>[
          IconButton(
            icon: const Icon(Icons.close_rounded),
            onPressed: () => context.pop(),
            tooltip: 'Close lesson',
          ),
          Expanded(
            child: Row(
              children: <Widget>[
                for (int i = 0; i < 3; i++) ...<Widget>[
                  Expanded(
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 220),
                      height: 5,
                      decoration: BoxDecoration(
                        color: i <= idx
                            ? theme.colorScheme.primary
                            : theme.dividerColor,
                        borderRadius: BorderRadius.circular(3),
                      ),
                    ),
                  ),
                  if (i < 2) const SizedBox(width: 6),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _BottomBar extends ConsumerWidget {
  const _BottomBar({required this.state, required this.topicId});
  final LessonState state;
  final String topicId;

  bool get _hasResponse {
    final Object? r = state.currentResponse;
    if (r == null) return false;
    if (r is String) return r.trim().isNotEmpty;
    if (r is List<dynamic>) {
      if (r.isEmpty) return false;
      if (r is List<String>) return r.any((s) => s.trim().isNotEmpty);
      return true;
    }
    return true;
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final LessonController controller =
        ref.read(lessonControllerProvider(topicId).notifier);

    final (String label, VoidCallback? onPressed) = switch (state.stage) {
      LessonStage.concept => (
        'Continue',
        controller.advanceStage,
      ),
      LessonStage.walkthrough => (
        'Got it',
        controller.advanceStage,
      ),
      LessonStage.practice => state.feedback == null
          ? ('Submit', _hasResponse ? controller.submit : null)
          : (state.isLastExercise ? 'Finish' : 'Continue',
              controller.nextExercise),
      LessonStage.done => (
        'Back to path',
        () => GoRouter.of(context).pop(),
      ),
    };

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
      child: PrimaryButton(label: label, onPressed: onPressed),
    );
  }
}

class _DoneView extends StatelessWidget {
  const _DoneView({required this.state});
  final LessonState state;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final double pct = state.total == 0 ? 0 : state.correct / state.total;
    final List<Widget> rows = <Widget>[
      Icon(Icons.celebration_outlined,
          size: 48, color: theme.colorScheme.primary)
          .animate()
          .scale(
              begin: const Offset(0.6, 0.6),
              end: const Offset(1, 1),
              duration: 360.ms,
              curve: Curves.elasticOut),
      const SizedBox(height: 12),
      Text('Lesson complete', style: theme.textTheme.displayMedium),
      const SizedBox(height: 8),
      Text(
        '${state.correct} of ${state.total} correct (${(pct * 100).round()}%)',
        style: theme.textTheme.bodyLarge?.copyWith(color: theme.inkMuted),
      ),
      const SizedBox(height: 24),
      Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: theme.accentSoft,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Text(
          pct >= 0.9
              ? 'Mastery up — see you on the next topic.'
              : pct >= 0.6
                  ? 'Solid run. We\'ll resurface the missed ones in Review.'
                  : 'A few of these will come back tomorrow. That\'s the point.',
          textAlign: TextAlign.center,
          style: theme.textTheme.bodyMedium,
        ),
      ),
    ];

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 16),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: <Widget>[
            for (int i = 0; i < rows.length; i++)
              rows[i]
                  .animate(delay: (i * 80).ms)
                  .fadeIn(duration: 280.ms, curve: Curves.easeOut),
          ],
        ),
      ),
    );
  }
}
