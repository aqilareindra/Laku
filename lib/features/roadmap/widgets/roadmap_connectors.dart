import 'package:flutter/material.dart';

import '../models/roadmap_geometry.dart';

/// Paints roadmap connectors in map space behind the node widgets.
class RoadmapConnectorsPainter extends CustomPainter {
  const RoadmapConnectorsPainter({
    required this.connectors,
    required this.primary,
    required this.completed,
    required this.locked,
  });

  final List<RoadmapConnector> connectors;
  final Color primary;

  /// Green used by the solid completed sequence.
  final Color completed;

  /// Grey used by dashed prerequisite lines.
  final Color locked;

  static const double solidWidth = 4;
  static const double dashedWidth = 3;
  static const double dashLength = 6;
  static const double dashGap = 6;
  static const double junctionRadius = 6;

  @override
  void paint(Canvas canvas, Size size) {
    for (final connector in connectors) {
      switch (connector.kind) {
        case RoadmapConnectorKind.solidLine:
          canvas.drawLine(
            connector.start,
            connector.end,
            Paint()
              ..color = completed
              ..strokeWidth = solidWidth
              ..strokeCap = StrokeCap.butt,
          );
        case RoadmapConnectorKind.dashedLine:
          _dashedLine(canvas, connector.start, connector.end);
        case RoadmapConnectorKind.split:
          _fork(canvas, connector.box, merge: false);
        case RoadmapConnectorKind.merge:
          _fork(canvas, connector.box, merge: true);
      }
    }
  }

  void _dashedLine(Canvas canvas, Offset start, Offset end) {
    final paint = Paint()
      ..color = locked
      ..strokeWidth = dashedWidth
      ..strokeCap = StrokeCap.butt;
    final total = (end - start).distance;
    final direction = (end - start) / total;
    for (var d = 0.0; d < total; d += dashLength + dashGap) {
      final dashEnd = (d + dashLength).clamp(0.0, total);
      canvas.drawLine(
        start + direction * d,
        start + direction * dashEnd,
        paint,
      );
    }
  }

  /// Split and merge share the 187 x 36 reference box; the junction dot sits
  /// 12 dp below the box top (frame 3855 / 3858). Arms reach both column
  /// centers at the box edges.
  void _fork(Canvas canvas, Rect box, {required bool merge}) {
    final paint = Paint()
      ..color = primary
      ..style = PaintingStyle.stroke
      ..strokeWidth = solidWidth
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    final cx = box.center.dx;
    final top = box.top;
    final bottom = box.bottom;
    final left = box.left;
    final right = box.right;
    final junctionY = box.center.dy;
    final path = Path();
    if (!merge) {
      path
        ..moveTo(cx, top)
        ..lineTo(cx, junctionY)
        ..cubicTo(left, junctionY, left, junctionY, left, bottom)
        ..moveTo(cx, junctionY)
        ..cubicTo(right, junctionY, right, junctionY, right, bottom);
    } else {
      path
        ..moveTo(cx, junctionY)
        ..lineTo(cx, bottom)
        ..moveTo(left, top)
        ..quadraticBezierTo(left, junctionY, cx, junctionY)
        ..moveTo(right, top)
        ..quadraticBezierTo(right, junctionY, cx, junctionY);
    }
    canvas.drawPath(path, paint);
    canvas.drawCircle(
      Offset(cx, junctionY),
      junctionRadius,
      paint..style = PaintingStyle.fill,
    );
  }

  @override
  bool shouldRepaint(RoadmapConnectorsPainter oldDelegate) =>
      oldDelegate.connectors != connectors ||
      oldDelegate.primary != primary ||
      oldDelegate.completed != completed ||
      oldDelegate.locked != locked;
}

/// Static linear progress bar matching Laku/Feedback/Linear progress.
class RoadmapProgressBar extends StatelessWidget {
  const RoadmapProgressBar({
    super.key,
    required this.value,
    this.semanticsLabel = 'Progres belajar',
  });

  final double value;
  final String semanticsLabel;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return ClipRRect(
      borderRadius: BorderRadius.circular(4),
      child: LinearProgressIndicator(
        value: value,
        minHeight: 8,
        backgroundColor: colors.surfaceContainerHigh,
        color: colors.primary,
        semanticsLabel: semanticsLabel,
      ),
    );
  }
}
