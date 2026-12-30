import 'package:flutter/material.dart';

import '../../../core/theme/laku_colors.dart';
import '../../../core/theme/laku_dimensions.dart';
import '../models/roadmap_geometry.dart';

/// Reusable roadmap node presentation for the four verified states.
///
/// Static Phase 1A element: there is no tap handler, focus or product route.
class RoadmapNodeCard extends StatelessWidget {
  const RoadmapNodeCard({super.key, required this.node, this.titleMaxLines});

  final RoadmapNodeData node;

  /// Overrides the default line limit in compact nodes when text scales up.
  final int? titleMaxLines;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final semantic = theme.extension<LakuSemanticColors>()!;
    final status = node.status;
    final compact = node.size == RoadmapNodeSize.compact;

    final background = switch (status) {
      RoadmapNodeStatus.completed => semantic.successSoft,
      RoadmapNodeStatus.inProgress => colors.surface,
      RoadmapNodeStatus.available => colors.surface,
      RoadmapNodeStatus.locked => colors.surfaceContainerHigh,
    };
    final borderColor = switch (status) {
      RoadmapNodeStatus.completed => semantic.success,
      RoadmapNodeStatus.inProgress => semantic.info,
      RoadmapNodeStatus.available => colors.primary,
      RoadmapNodeStatus.locked => colors.outline,
    };
    final borderWidth = switch (status) {
      RoadmapNodeStatus.completed => 1.0,
      RoadmapNodeStatus.inProgress => 3.0,
      RoadmapNodeStatus.available => 2.0,
      RoadmapNodeStatus.locked => 1.0,
    };
    final titleColor = status == RoadmapNodeStatus.locked
        ? colors.onSurfaceVariant
        : colors.onSurface;
    final statusColor = switch (status) {
      RoadmapNodeStatus.completed => semantic.success,
      RoadmapNodeStatus.inProgress => semantic.info,
      RoadmapNodeStatus.available => colors.onPrimaryContainer,
      RoadmapNodeStatus.locked => colors.onSurfaceVariant,
    };
    final statusIcon = switch (status) {
      RoadmapNodeStatus.completed => Icons.check_circle_outline,
      RoadmapNodeStatus.inProgress => Icons.play_circle_outline,
      RoadmapNodeStatus.available => Icons.radio_button_unchecked,
      RoadmapNodeStatus.locked => Icons.lock_outline,
    };

    final badgeColor = switch ((compact, status)) {
      (_, RoadmapNodeStatus.locked) => colors.surface,
      (true, _) => colors.primaryContainer,
      (false, RoadmapNodeStatus.completed) => colors.surface,
      (false, RoadmapNodeStatus.inProgress) => semantic.infoSoft,
      (false, RoadmapNodeStatus.available) => colors.primaryContainer,
    };
    final badgeIcon = compact && status == RoadmapNodeStatus.completed
        ? Icons.check_circle_outline
        : node.icon;

    final Widget badge = Container(
      width: compact ? 40 : 44,
      height: compact ? 40 : 44,
      decoration: BoxDecoration(
        color: badgeColor,
        borderRadius: BorderRadius.circular(LakuRadius.r12),
      ),
      alignment: Alignment.center,
      child: Icon(badgeIcon, size: LakuIconSize.i24, color: colors.primary),
    );

    final Widget card;
    if (compact) {
      card = Stack(
        children: [
          Positioned(top: 10, left: 0, right: 0, child: Center(child: badge)),
          Positioned(
            top: 54,
            left: 10,
            right: 10,
            child: Text(
              node.title,
              textAlign: TextAlign.center,
              maxLines: titleMaxLines ?? 1,
              overflow: TextOverflow.ellipsis,
              style: theme.textTheme.titleSmall?.copyWith(
                fontSize: 14,
                height: 20 / 14,
                color: titleColor,
              ),
            ),
          ),
          Positioned(
            left: 10,
            right: 10,
            bottom: 10,
            child: Container(
              constraints: const BoxConstraints(minHeight: 32),
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              decoration: BoxDecoration(
                color: colors.primaryContainer,
                borderRadius: BorderRadius.circular(LakuRadius.r8),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(statusIcon, size: 20, color: colors.onPrimaryContainer),
                  const SizedBox(width: 4),
                  Flexible(
                    child: Text(
                      status.label,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.labelLarge?.copyWith(
                        color: colors.onPrimaryContainer,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      );
    } else {
      card = Stack(
        children: [
          Positioned(
            left: 17,
            top: status == RoadmapNodeStatus.inProgress ? 18 : 14,
            child: badge,
          ),
          Positioned(
            left: 73,
            right: 10,
            top: status == RoadmapNodeStatus.inProgress ? 14 : 10,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  node.title,
                  maxLines: titleMaxLines ?? 2,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.titleMedium?.copyWith(
                    color: titleColor,
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Icon(statusIcon, size: 18, color: statusColor),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        status.label,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.labelMedium?.copyWith(
                          color: statusColor,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      );
    }

    final radius = BorderRadius.circular(
      node.id == 'sertifikat-jaringan' ? LakuRadius.r20 : LakuRadius.r16,
    );
    return Semantics(
      container: true,
      excludeSemantics: true,
      label: '${node.title}, ${status.label}',
      child: CustomPaint(
        foregroundPainter: status.isLocked
            ? _LockedBorder(radius, borderColor)
            : null,
        child: DecoratedBox(
          decoration: BoxDecoration(color: background, borderRadius: radius),
          child: DecoratedBox(
            position: DecorationPosition.foreground,
            decoration: BoxDecoration(
              borderRadius: radius,
              border: status.isLocked
                  ? null
                  : Border.all(color: borderColor, width: borderWidth),
            ),
            child: card,
          ),
        ),
      ),
    );
  }
}

/// Dashed 6/6 outline for locked roadmap cards, matching the FigCraft
/// `dashes: [6, 6]` stroke on `Laku/Roadmap/Competency` (Status=Locked).
class _LockedBorder extends CustomPainter {
  const _LockedBorder(this.radius, this.color);

  final BorderRadius radius;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;
    final rrect = radius.toRRect(Offset.zero & size).deflate(0.5);
    final metric = Path()..addRRect(rrect);
    for (final pathMetric in metric.computeMetrics()) {
      for (var d = 0.0; d < pathMetric.length; d += 12) {
        canvas.drawPath(
          pathMetric.extractPath(d, (d + 6).clamp(0, pathMetric.length)),
          paint,
        );
      }
    }
  }

  @override
  bool shouldRepaint(_LockedBorder oldDelegate) =>
      oldDelegate.radius != radius || oldDelegate.color != color;
}

/// Static legend row for the four node states (frame 3855).
class RoadmapLegend extends StatelessWidget {
  const RoadmapLegend({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final semantic = theme.extension<LakuSemanticColors>()!;
    final style = theme.textTheme.labelMedium!;
    final items = [
      (Icons.check_circle_outline, 'Selesai', semantic.success),
      (Icons.play_circle_outline, 'Aktif', semantic.info),
      (Icons.radio_button_unchecked, 'Tersedia', colors.primary),
      (Icons.lock_outline, 'Terkunci', colors.onSurfaceVariant),
    ];
    return Wrap(
      spacing: 24,
      runSpacing: 4,
      children: [
        for (final (icon, label, color) in items)
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 18, color: color),
              const SizedBox(width: 6),
              Text(label, style: style.copyWith(color: color)),
            ],
          ),
      ],
    );
  }
}
