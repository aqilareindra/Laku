import 'package:flutter/material.dart';

import '../../../core/theme/laku_dimensions.dart';
import '../../../core/theme/laku_illustration_colors.dart';
import '../../../shared/widgets/network_router_illustration.dart';

/// Roadmap cover illustration from frame 3852. The reference is 358 x 160 with
/// a 20 dp radius; it scales to the available content width.
class RoadmapCover extends StatelessWidget {
  const RoadmapCover({super.key});

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 358 / 160,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(LakuRadius.r20),
        child: CustomPaint(
          painter: const _RoadmapCoverPainter(),
          child: const ExcludeSemantics(child: SizedBox.expand()),
        ),
      ),
    );
  }
}

class _RoadmapCoverPainter extends CustomPainter {
  const _RoadmapCoverPainter();

  static const _pine = LakuIllustrationColors.pine;
  static const _mint = LakuIllustrationColors.mint;
  static const _route = LakuIllustrationColors.route;
  static const _branch = LakuIllustrationColors.branch;
  static const _accent = LakuIllustrationColors.accent;

  @override
  void paint(Canvas canvas, Size size) {
    // Reference design box is 358 x 160; preserve its aspect ratio and crop
    // only when the height is constrained below the reference ratio.
    final scale = size.width / 358;
    canvas.save();
    canvas.scale(scale);
    canvas.clipRect(Rect.fromLTWH(0, 0, 358, size.height / scale));

    canvas.drawRect(
      const Rect.fromLTWH(0, 0, 358, 160),
      Paint()..color = _pine,
    );

    final route = Paint()
      ..color = _route
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.round;
    canvas.drawPath(
      Path()
        ..moveTo(0, 63)
        ..lineTo(86, 63)
        ..cubicTo(100, 63, 88, 82, 96, 84)
        ..lineTo(109, 84)
        ..moveTo(249, 84)
        ..lineTo(272, 84)
        ..cubicTo(288, 84, 280, 63, 292, 63)
        ..lineTo(358, 63),
      route,
    );

    final dashed = Paint()
      ..color = _branch
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.round;
    void dashes(Offset from, Offset to) {
      const dash = 7.0;
      const gap = 7.0;
      final total = (to - from).distance;
      final direction = (to - from) / total;
      for (var d = 0.0; d < total; d += dash + gap) {
        final end = (d + dash).clamp(0.0, total);
        canvas.drawLine(from + direction * d, from + direction * end, dashed);
      }
    }

    dashes(const Offset(0, 107), const Offset(62, 107));
    dashes(const Offset(94, 107), const Offset(94, 113));
    dashes(const Offset(94, 90), const Offset(94, 84));
    dashes(const Offset(265, 107), const Offset(265, 113));
    dashes(const Offset(265, 90), const Offset(265, 84));
    dashes(const Offset(266, 107), const Offset(358, 107));

    canvas.drawCircle(const Offset(179, 80), 70, Paint()..color = _mint);

    canvas.save();
    canvas.translate(116, 24);
    paintNetworkRouter(canvas);
    canvas.restore();

    void device(double cx, double cy, Color background, IconData icon) {
      canvas.drawCircle(Offset(cx, cy), 20, Paint()..color = background);
      final painter = TextPainter(
        text: TextSpan(
          text: String.fromCharCode(icon.codePoint),
          style: TextStyle(
            fontFamily: icon.fontFamily,
            package: icon.fontPackage,
            fontSize: 24,
            color: _pine,
          ),
        ),
        textDirection: TextDirection.ltr,
      )..layout();
      painter.paint(
        canvas,
        Offset(cx - painter.width / 2, cy - painter.height / 2),
      );
    }

    device(56, 46, LakuIllustrationColors.white, Icons.terminal);
    device(72, 118, _accent, Icons.sensors);
    device(302, 46, _accent, Icons.shield_outlined);
    device(286, 118, LakuIllustrationColors.white, Icons.hub_outlined);

    for (final (cx, cy) in [
      (96, 80),
      (96, 86),
      (265, 76),
      (265, 87),
      (112, 80),
      (258, 80),
      (18, 118),
      (340, 46),
    ]) {
      canvas.drawCircle(
        Offset(cx.toDouble(), cy.toDouble()),
        4,
        Paint()..color = LakuIllustrationColors.coverDot,
      );
    }

    canvas.restore();
  }

  @override
  bool shouldRepaint(_RoadmapCoverPainter oldDelegate) => false;
}
