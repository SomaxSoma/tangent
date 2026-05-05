import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/theme/theme.dart';
import '../../core/theme/theme_controller.dart';
import '../../data/models/profile.dart';
import '../../data/repositories/profile_repository.dart';
import '../../shared/widgets/segmented.dart';

/// Settings tab inside [HomeShell]. Theme, daily goal, sound/haptics,
/// display name, and danger-zone reset.
class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  Future<void> _patch(WidgetRef ref, UserProfile next) async {
    await ref.read(profileRepositoryProvider).upsert(next);
    ref.invalidate(currentProfileProvider);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ThemeData theme = Theme.of(context);
    final AppThemeMode mode =
        ref.watch(themeControllerProvider).valueOrNull ?? AppThemeMode.system;
    final UserProfile? profile = ref.watch(currentProfileProvider).valueOrNull;
    final UserProfile p = profile ?? const UserProfile();

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
        children: <Widget>[
          Text('Settings', style: theme.textTheme.displayMedium),
          const SizedBox(height: 6),
          Text(
            'Theme, goals, and the danger zone.',
            style: theme.textTheme.bodyLarge?.copyWith(color: theme.inkMuted),
          ),
          const SizedBox(height: 24),

          // ─── Theme ────────────────────────────────────────────────────
          const _SectionLabel(text: 'THEME'),
          const SizedBox(height: 8),
          Segmented<AppThemeMode>(
            options: AppThemeMode.values,
            selected: mode,
            labelOf: _themeLabel,
            onChanged: (AppThemeMode m) =>
                ref.read(themeControllerProvider.notifier).set(m),
          ),
          const SizedBox(height: 28),

          // ─── Daily goal ───────────────────────────────────────────────
          const _SectionLabel(text: 'DAILY GOAL'),
          const SizedBox(height: 4),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: Row(
              children: <Widget>[
                Text(
                  '${p.dailyGoalLessons} ${p.dailyGoalLessons == 1 ? 'lesson' : 'lessons'} a day',
                  style: theme.textTheme.titleMedium,
                ),
                const Spacer(),
                Text('1 – 5',
                    style: theme.textTheme.labelMedium
                        ?.copyWith(color: theme.inkMuted)),
              ],
            ),
          ),
          SliderTheme(
            data: SliderTheme.of(context).copyWith(
              trackHeight: 4,
              thumbColor: theme.colorScheme.primary,
              activeTrackColor: theme.colorScheme.primary,
              inactiveTrackColor: theme.dividerColor,
              overlayColor:
                  theme.colorScheme.primary.withValues(alpha: 0.10),
            ),
            child: Slider(
              value: p.dailyGoalLessons.clamp(1, 5).toDouble(),
              min: 1,
              max: 5,
              divisions: 4,
              label: '${p.dailyGoalLessons}',
              onChanged: (double v) {
                _patch(ref, p.copyWith(dailyGoalLessons: v.round()));
              },
            ),
          ),
          const SizedBox(height: 16),

          // ─── Preferences ──────────────────────────────────────────────
          const _SectionLabel(text: 'PREFERENCES'),
          const SizedBox(height: 8),
          _PrefSwitch(
            title: 'Sound effects',
            subtitle: 'Tones for correct / incorrect answers.',
            value: p.sound,
            onChanged: (bool v) => _patch(ref, p.copyWith(sound: v)),
          ),
          const SizedBox(height: 8),
          _PrefSwitch(
            title: 'Haptics',
            subtitle: 'Vibrations on tap and submit.',
            value: p.haptics,
            onChanged: (bool v) => _patch(ref, p.copyWith(haptics: v)),
          ),
          const SizedBox(height: 28),

          // ─── Display name ─────────────────────────────────────────────
          const _SectionLabel(text: 'DISPLAY NAME'),
          const SizedBox(height: 8),
          _DisplayNameField(
            initial: p.displayName ?? '',
            onSubmit: (String name) => _patch(
              ref,
              p.copyWith(displayName: name.trim().isEmpty ? null : name.trim()),
            ),
          ),
          const SizedBox(height: 28),

          // ─── Danger zone ──────────────────────────────────────────────
          const _SectionLabel(text: 'DANGER ZONE'),
          const SizedBox(height: 8),
          Container(
            decoration: BoxDecoration(
              color: theme.colorScheme.surface,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: theme.colorScheme.error),
            ),
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text('Reset all progress',
                    style: theme.textTheme.titleMedium),
                const SizedBox(height: 4),
                Text(
                  'Clears your profile, attempts, mastery, streak and XP. '
                  'Lesson content stays. You\'ll go through onboarding again.',
                  style: theme.textTheme.bodyMedium
                      ?.copyWith(color: theme.inkMuted),
                ),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton(
                    style: OutlinedButton.styleFrom(
                      foregroundColor: theme.colorScheme.error,
                      side: BorderSide(color: theme.colorScheme.error),
                      minimumSize: const Size.fromHeight(44),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12)),
                    ),
                    onPressed: () => _confirmReset(context, ref),
                    child: const Text('Reset all'),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),

          // ─── Footer ───────────────────────────────────────────────────
          Center(
            child: Text(
              'Tangent · v$_appVersion',
              style: theme.textTheme.labelMedium
                  ?.copyWith(color: theme.inkMuted, letterSpacing: 1.4),
            ),
          ),
        ],
      ),
    );
  }

  String _themeLabel(AppThemeMode m) => switch (m) {
        AppThemeMode.system => 'System',
        AppThemeMode.light => 'Light',
        AppThemeMode.dark => 'Dark',
      };

  Future<void> _confirmReset(BuildContext context, WidgetRef ref) async {
    final ThemeData theme = Theme.of(context);
    final bool? confirmed = await showDialog<bool>(
      context: context,
      builder: (BuildContext ctx) => AlertDialog(
        title: const Text('Reset all progress?'),
        content: const Text(
          'This wipes your profile, attempts, mastery, streak and XP. '
          'Lesson content stays. This cannot be undone.',
        ),
        actions: <Widget>[
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Cancel'),
          ),
          TextButton(
            style:
                TextButton.styleFrom(foregroundColor: theme.colorScheme.error),
            onPressed: () => Navigator.of(ctx).pop(true),
            child: const Text('Reset'),
          ),
        ],
      ),
    );
    if (confirmed == true) {
      await ref.read(profileRepositoryProvider).reset();
      ref.invalidate(currentProfileProvider);
    }
  }
}

const String _appVersion = '0.1.0';

class _SectionLabel extends StatelessWidget {
  const _SectionLabel({required this.text});
  final String text;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return Text(
      text,
      style: theme.textTheme.labelLarge?.copyWith(
        color: theme.inkMuted,
        letterSpacing: 1.6,
      ),
    );
  }
}

/// Custom switch row to match the Lab Notebook aesthetic — wider title +
/// muted subtitle, terracotta thumb when on.
class _PrefSwitch extends StatelessWidget {
  const _PrefSwitch({
    required this.title,
    required this.subtitle,
    required this.value,
    required this.onChanged,
  });
  final String title;
  final String subtitle;
  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.fromLTRB(14, 10, 8, 10),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: theme.dividerColor),
      ),
      child: Row(
        children: <Widget>[
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(title, style: theme.textTheme.titleMedium),
                const SizedBox(height: 2),
                Text(subtitle,
                    style: theme.textTheme.bodyMedium
                        ?.copyWith(color: theme.inkMuted)),
              ],
            ),
          ),
          Switch.adaptive(
            value: value,
            onChanged: onChanged,
            activeThumbColor: theme.colorScheme.primary,
          ),
        ],
      ),
    );
  }
}

class _DisplayNameField extends StatefulWidget {
  const _DisplayNameField({required this.initial, required this.onSubmit});
  final String initial;
  final ValueChanged<String> onSubmit;

  @override
  State<_DisplayNameField> createState() => _DisplayNameFieldState();
}

class _DisplayNameFieldState extends State<_DisplayNameField> {
  late final TextEditingController _ctl =
      TextEditingController(text: widget.initial);

  @override
  void didUpdateWidget(covariant _DisplayNameField old) {
    super.didUpdateWidget(old);
    // Sync external profile updates if the user hasn't focused the field.
    if (!_ctl.text.contains(widget.initial) && widget.initial != old.initial) {
      _ctl.text = widget.initial;
    }
  }

  @override
  void dispose() {
    _ctl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.fromLTRB(14, 4, 14, 4),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: theme.dividerColor),
      ),
      child: TextField(
        controller: _ctl,
        textInputAction: TextInputAction.done,
        decoration: InputDecoration(
          border: InputBorder.none,
          isDense: true,
          hintText: 'Optional — shown on your profile',
          hintStyle: theme.textTheme.bodyMedium
              ?.copyWith(color: theme.inkMuted),
        ),
        style: theme.textTheme.titleMedium,
        onSubmitted: widget.onSubmit,
        onEditingComplete: () => widget.onSubmit(_ctl.text),
      ),
    );
  }
}
