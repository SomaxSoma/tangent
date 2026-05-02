import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/routing/routes.dart';
import '../../core/theme/theme.dart';
import '../../shared/widgets/domain_card.dart';
import '../../shared/widgets/primary_button.dart';
import '../../shared/widgets/segmented.dart';
import 'providers.dart';

/// Static catalog of the four domains. Mirrors the seed JSON; kept
/// hard-coded here so onboarding works before the DB has been read.
const List<_DomainOption> _domains = <_DomainOption>[
  _DomainOption('pandas', 'Pandas', 'table',
      'Tabular data — eval logs, metric tables, audit traces.'),
  _DomainOption('matplotlib', 'Matplotlib', 'chart_line',
      'Plotting training dynamics and anomaly traces.'),
  _DomainOption('linear_algebra', 'Linear Algebra', 'vector',
      'Vectors, norms, and similarity for embeddings & weights.'),
  _DomainOption('differential_calculus', 'Differential Calculus', 'function',
      'Slopes, gradients, and the geometry of optimization.'),
];

class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  final PageController _controller = PageController();
  int _step = 0;

  static const int _stepCount = 3;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _next() {
    if (_step < _stepCount - 1) {
      _controller.nextPage(
        duration: const Duration(milliseconds: 280),
        curve: Curves.easeOut,
      );
    }
  }

  Future<void> _finish() async {
    await ref.read(onboardingFormProvider.notifier).finish();
    if (!mounted) return;
    context.go(Routes.home);
  }

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final OnboardingFormState form = ref.watch(onboardingFormProvider);
    final OnboardingForm controller =
        ref.read(onboardingFormProvider.notifier);

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: <Widget>[
            _ProgressBar(step: _step, total: _stepCount),
            Expanded(
              child: PageView(
                controller: _controller,
                physics: const NeverScrollableScrollPhysics(),
                onPageChanged: (int i) => setState(() => _step = i),
                children: <Widget>[
                  _DomainStep(form: form, onToggle: controller.toggleDomain),
                  _SkillStep(form: form, onSet: controller.setLevel),
                  _ConfirmStep(form: form),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
              child: PrimaryButton(
                label: _step == _stepCount - 1
                    ? 'Start learning'
                    : 'Continue',
                onPressed: _enabledOnStep(form, _step)
                    ? (_step == _stepCount - 1 ? _finish : _next)
                    : null,
              ),
            ),
            Text(
              _step == 0
                  ? 'Pick at least one — change anytime in Settings.'
                  : '',
              style: theme.textTheme.labelMedium
                  ?.copyWith(color: theme.inkMuted),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }

  bool _enabledOnStep(OnboardingFormState f, int step) => switch (step) {
        0 => f.canContinue,
        1 => f.selected.every((slug) => f.levels.containsKey(slug)),
        2 => true,
        _ => false,
      };
}

// ─── Step 1 ───────────────────────────────────────────────────────────────

class _DomainStep extends StatelessWidget {
  const _DomainStep({required this.form, required this.onToggle});
  final OnboardingFormState form;
  final void Function(String slug) onToggle;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 16),
      children: <Widget>[
        Text('What do you want to learn?',
            style: theme.textTheme.displayMedium),
        const SizedBox(height: 8),
        Text(
          'Pick the toolkits and math you want to practice in 5-minute bursts.',
          style: theme.textTheme.bodyLarge?.copyWith(color: theme.inkMuted),
        ),
        const SizedBox(height: 24),
        for (final _DomainOption d in _domains) ...<Widget>[
          DomainCard(
            title: d.name,
            blurb: d.blurb,
            iconKey: d.iconKey,
            selected: form.selected.contains(d.slug),
            onTap: () => onToggle(d.slug),
          ),
          const SizedBox(height: 12),
        ],
      ],
    );
  }
}

// ─── Step 2 ───────────────────────────────────────────────────────────────

class _SkillStep extends StatelessWidget {
  const _SkillStep({required this.form, required this.onSet});
  final OnboardingFormState form;
  final void Function(String slug, SkillLevel level) onSet;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final List<_DomainOption> picked = _domains
        .where((d) => form.selected.contains(d.slug))
        .toList(growable: false);

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 16),
      children: <Widget>[
        Text('How comfortable are you?',
            style: theme.textTheme.displayMedium),
        const SizedBox(height: 8),
        Text(
          'We use this to decide where to start you and how fast to ramp.',
          style: theme.textTheme.bodyLarge?.copyWith(color: theme.inkMuted),
        ),
        const SizedBox(height: 24),
        for (final _DomainOption d in picked) ...<Widget>[
          Text(d.name, style: theme.textTheme.titleLarge),
          const SizedBox(height: 10),
          Segmented<SkillLevel>(
            options: SkillLevel.values,
            selected: form.levels[d.slug] ?? SkillLevel.intermediate,
            labelOf: (SkillLevel l) => l.label,
            onChanged: (SkillLevel l) => onSet(d.slug, l),
          ),
          const SizedBox(height: 22),
        ],
      ],
    );
  }
}

// ─── Step 3 ───────────────────────────────────────────────────────────────

class _ConfirmStep extends StatelessWidget {
  const _ConfirmStep({required this.form});
  final OnboardingFormState form;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final List<_DomainOption> picked = _domains
        .where((d) => form.selected.contains(d.slug))
        .toList(growable: false);

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 16),
      children: <Widget>[
        Text('You\'re set.', style: theme.textTheme.displayMedium),
        const SizedBox(height: 8),
        Text(
          'Two-to-eight minutes a day, every day. We\'ll resurface what you forget.',
          style: theme.textTheme.bodyLarge?.copyWith(color: theme.inkMuted),
        ),
        const SizedBox(height: 24),
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: theme.codeBg,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              for (int i = 0; i < picked.length; i++) ...<Widget>[
                Row(
                  children: <Widget>[
                    Expanded(
                      child: Text(picked[i].name,
                          style: theme.textTheme.titleMedium),
                    ),
                    Text(
                      (form.levels[picked[i].slug] ?? SkillLevel.intermediate)
                          .label,
                      style: theme.textTheme.bodyMedium
                          ?.copyWith(color: theme.colorScheme.primary),
                    ),
                  ],
                ),
                if (i < picked.length - 1)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    child: Divider(color: theme.dividerColor, height: 1),
                  ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}

// ─── Progress strip ───────────────────────────────────────────────────────

class _ProgressBar extends StatelessWidget {
  const _ProgressBar({required this.step, required this.total});
  final int step;
  final int total;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
      child: Row(
        children: <Widget>[
          for (int i = 0; i < total; i++) ...<Widget>[
            Expanded(
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 220),
                height: 4,
                decoration: BoxDecoration(
                  color: i <= step
                      ? theme.colorScheme.primary
                      : theme.dividerColor,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            if (i < total - 1) const SizedBox(width: 6),
          ],
        ],
      ),
    );
  }
}

class _DomainOption {
  const _DomainOption(this.slug, this.name, this.iconKey, this.blurb);
  final String slug;
  final String name;
  final String iconKey;
  final String blurb;
}
