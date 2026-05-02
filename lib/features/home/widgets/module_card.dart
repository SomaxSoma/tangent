import 'package:flutter/material.dart';

import '../../../core/theme/theme.dart';
import '../../../data/models/module.dart';
import 'path_node.dart';

/// One module card on the Path: title, blurb, and a horizontal row of
/// topic nodes with connecting dashed segments.
class ModuleCard extends StatelessWidget {
  const ModuleCard({
    required this.module,
    required this.nodeStates,
    required this.onTopicTap,
    super.key,
  });

  final Module module;
  final List<NodeState> nodeStates;
  final void Function(String topicId) onTopicTap;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      padding: const EdgeInsets.fromLTRB(18, 18, 18, 22),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: theme.dividerColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(module.title, style: theme.textTheme.headlineSmall),
          const SizedBox(height: 4),
          Text(
            module.blurb,
            style: theme.textTheme.bodyMedium?.copyWith(color: theme.inkMuted),
          ),
          const SizedBox(height: 18),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                for (int i = 0; i < module.topics.length; i++) ...<Widget>[
                  PathNode(
                    state: nodeStates[i],
                    label: module.topics[i].title,
                    onTap: () => onTopicTap(module.topics[i].id),
                  ),
                  if (i < module.topics.length - 1)
                    Padding(
                      padding: const EdgeInsets.only(top: 26),
                      child: _DashedConnector(
                        active: nodeStates[i] == NodeState.done,
                      ),
                    ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _DashedConnector extends StatelessWidget {
  const _DashedConnector({required this.active});
  final bool active;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return SizedBox(
      width: 36,
      height: 4,
      child: CustomPaint(
        painter: _DashPainter(
          color: active ? theme.colorScheme.primary : theme.dividerColor,
        ),
      ),
    );
  }
}

class _DashPainter extends CustomPainter {
  _DashPainter({required this.color});
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final Paint paint = Paint()
      ..color = color
      ..strokeWidth = 2
      ..strokeCap = StrokeCap.round;
    const double dash = 4;
    const double gap = 4;
    double x = 0;
    while (x < size.width) {
      canvas.drawLine(
        Offset(x, size.height / 2),
        Offset(x + dash, size.height / 2),
        paint,
      );
      x += dash + gap;
    }
  }

  @override
  bool shouldRepaint(covariant _DashPainter old) => old.color != color;
}
