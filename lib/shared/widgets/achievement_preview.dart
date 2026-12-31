import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../core/theme/laku_colors.dart';
import '../../core/theme/laku_dimensions.dart';

class AchievementIllustration extends StatelessWidget {
  const AchievementIllustration({super.key, this.score});

  final Widget? score;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 136,
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.primaryContainer,
        borderRadius: BorderRadius.circular(LakuRadius.r20),
      ),
      child: CustomPaint(
        painter: _MedalPainter(withScore: score != null),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Align(alignment: Alignment.centerRight, child: score),
        ),
      ),
    );
  }
}

class _MedalPainter extends CustomPainter {
  const _MedalPainter({required this.withScore});
  final bool withScore;

  @override
  void paint(Canvas canvas, Size size) {
    // Leave room for the score ring on narrow phones.
    final x = withScore
        ? math.min(size.width / 2, size.width - 12 - 116 - 4 - 47)
        : size.width / 2;
    final center = Offset(x, size.height / 2);
    final green = Paint()..color = LakuColors.lightScheme.primary;
    final gold = Paint()..color = LakuSemanticColors.light.accent;
    final line = Paint()
      ..color = green.color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    final bend = x - 69;
    final path = Path()
      ..moveTo(44, 86)
      ..lineTo(bend - 10, 86)
      ..quadraticBezierTo(bend, 86, bend, 76)
      ..lineTo(bend, 52)
      ..quadraticBezierTo(bend, 42, bend + 10, 42)
      ..lineTo(x + 55, 42)
      ..quadraticBezierTo(x + 65, 42, x + 65, 52)
      ..lineTo(x + 65, 92)
      ..quadraticBezierTo(x + 65, 102, x + 75, 102)
      ..lineTo(size.width - 44, 102);
    canvas.drawPath(path, line);
    canvas.drawCircle(const Offset(44, 86), 5, green);
    canvas.drawCircle(Offset(size.width - 44, 102), 5, green);
    canvas.drawCircle(Offset(x + 87, 54), 5, gold);
    canvas.drawCircle(Offset(bend - 13, 83), 4, gold);
    canvas.drawCircle(center, 47, green);
    canvas.drawCircle(center, 39, Paint()..color = LakuColors.background);
    canvas.drawPath(
      Path()
        ..moveTo(x - 20, 69)
        ..lineTo(x - 6, 83)
        ..lineTo(x + 20, 56),
      line..strokeWidth = 5,
    );
  }

  @override
  bool shouldRepaint(_MedalPainter oldDelegate) =>
      oldDelegate.withScore != withScore;
}

class XpReward extends StatelessWidget {
  const XpReward(this.label, {super.key});
  final String label;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      width: 208,
      constraints: const BoxConstraints(minHeight: LakuTouchSize.t48),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: theme.colorScheme.primaryContainer,
        borderRadius: BorderRadius.circular(LakuRadius.r12),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.bolt_outlined, color: theme.colorScheme.primary),
          const SizedBox(width: 8),
          Flexible(
            child: Text(
              label,
              textAlign: TextAlign.center,
              style: theme.textTheme.titleMedium,
            ),
          ),
        ],
      ),
    );
  }
}
