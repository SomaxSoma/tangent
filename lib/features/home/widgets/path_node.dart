import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../../../core/theme/theme.dart';

/// State of a single topic node on the path.
enum NodeState { locked, current, done }

/// Circular tap target representing one topic. Visual state encodes
/// progress (locked/current/done). Diameter is fixed at 56.
class PathNode extends StatelessWidget {
  const PathNode({
    required this.state,
    required this.onTap,
    this.label,
    super.key,
  });

  final NodeState state;
  final VoidCallback onTap;
  final String? label;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final Color accent = theme.colorScheme.primary;
    final Color onAccent = theme.colorScheme.onPrimary;

    final (Color bg, Color border, Color iconColor, IconData icon) =
        switch (state) {
      NodeState.locked => (
        Colors.transparent,
        theme.dividerColor,
        theme.inkMuted,
        Icons.lock_outline,
      ),
      NodeState.current => (
        accent,
        accent,
        onAccent,
        Icons.play_arrow_rounded,
      ),
      NodeState.done => (
        theme.accentSoft,
        accent,
        accent,
        Icons.check_rounded,
      ),
    };

    final bool tappable = state != NodeState.locked;

    Widget circle = Container(
      width: 56,
      height: 56,
      decoration: BoxDecoration(
        color: bg,
        shape: BoxShape.circle,
        border: Border.all(
          color: border,
          width: state == NodeState.current ? 0 : 2,
        ),
        boxShadow: state == NodeState.current
            ? <BoxShadow>[
                BoxShadow(
                  color: accent.withValues(alpha: 0.30),
                  blurRadius: 12,
                  spreadRadius: 1,
                ),
              ]
            : null,
      ),
      child: Icon(icon, color: iconColor, size: 26),
    );
    if (state == NodeState.current) {
      // Slow breathing pulse — terracotta glow that fades in/out.
      circle = circle
          .animate(onPlay: (AnimationController c) => c.repeat(reverse: true))
          .scale(
              begin: const Offset(1, 1),
              end: const Offset(1.05, 1.05),
              duration: 1100.ms,
              curve: Curves.easeInOut);
    }
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: tappable ? onTap : null,
            customBorder: const CircleBorder(),
            child: circle,
          ),
        ),
        if (label != null) ...<Widget>[
          const SizedBox(height: 6),
          SizedBox(
            width: 78,
            child: Text(
              label!,
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: theme.textTheme.labelMedium?.copyWith(
                color: state == NodeState.locked
                    ? theme.inkMuted
                    : theme.colorScheme.onSurface,
                fontWeight:
                    state == NodeState.current ? FontWeight.w600 : FontWeight.w500,
              ),
            ),
          ),
        ],
      ],
    );
  }
}
