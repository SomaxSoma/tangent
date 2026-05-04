import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/theme/theme.dart';
import '../../core/theme/theme_controller.dart';
import '../../data/repositories/profile_repository.dart';
import '../../shared/widgets/segmented.dart';

/// Minimal Settings: theme picker + danger-zone "Reset all". Daily goal,
/// sound/haptics, and profile name land in Phase 6 polish.
class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ThemeData theme = Theme.of(context);
    final AppThemeMode mode =
        ref.watch(themeControllerProvider).valueOrNull ?? AppThemeMode.system;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () => context.pop(),
        ),
        title: Text('Settings', style: theme.textTheme.titleLarge),
        backgroundColor: theme.scaffoldBackgroundColor,
        elevation: 0,
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
          children: <Widget>[
            _SectionLabel(text: 'THEME'),
            const SizedBox(height: 8),
            Segmented<AppThemeMode>(
              options: AppThemeMode.values,
              selected: mode,
              labelOf: _themeLabel,
              onChanged: (AppThemeMode m) =>
                  ref.read(themeControllerProvider.notifier).set(m),
            ),
            const SizedBox(height: 32),
            _SectionLabel(text: 'DANGER ZONE'),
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
          ],
        ),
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
            style: TextButton.styleFrom(foregroundColor: theme.colorScheme.error),
            onPressed: () => Navigator.of(ctx).pop(true),
            child: const Text('Reset'),
          ),
        ],
      ),
    );
    if (confirmed == true) {
      await ref.read(profileRepositoryProvider).reset();
      ref.invalidate(currentProfileProvider);
      // Router redirect picks up null profile and routes to onboarding.
    }
  }
}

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
