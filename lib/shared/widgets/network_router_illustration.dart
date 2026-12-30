import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../core/theme/laku_illustration_colors.dart';

/// Paints the Laku router in its 126 x 108 design box at the current canvas
/// origin. Shared by the compact illustration and the roadmap cover.
///
/// Asset export rights are unverified (K5), so the reference shapes are drawn
/// natively instead of exporting FigCraft vectors.
void paintNetworkRouter(
  Canvas canvas, {
  bool showSignal = true,
  bool showNodes = true,
}) {
  const accent = LakuIllustrationColors.accent;
  const pine = LakuIllustrationColors.routerInk;

  Paint fill(Color color) => Paint()..color = color;

  void ellipse(double x, double y, double w, double h, Color c) {
    canvas.drawOval(Rect.fromLTWH(x, y, w, h), fill(c));
  }

  void polygon(List<Offset> points, Color c) {
    canvas.drawPath(Path()..addPolygon(points, true), fill(c));
  }

  void antenna(double left, double top, double width, double bottom) {
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTRB(left, top, left + width, bottom),
        Radius.circular(width / 2),
      ),
      fill(pine),
    );
  }

  ellipse(7.88, 67.94, 108.5, 31.35, LakuIllustrationColors.route);
  antenna(21.88, 20.76, 14, 62);
  antenna(90.13, 11.15, 13.13, 56);

  const top = Offset(64.12, 32.81);
  const right = Offset(120.37, 53);
  const bottom = Offset(64.12, 73.86);
  const left = Offset(7.88, 53);
  const drop = 24.4;

  // Mint lower plate gives the body its thickness.
  polygon([
    left + const Offset(0, 2),
    bottom + const Offset(0, 2),
    right + const Offset(0, 2),
    right + const Offset(0, 4),
    bottom + const Offset(0, 4),
    left + const Offset(0, 4),
  ], LakuIllustrationColors.deviceGreenLight);
  polygon([
    bottom,
    right,
    right + const Offset(0, drop),
    bottom + const Offset(0, drop),
  ], pine);
  polygon([
    bottom + const Offset(10, -1),
    right + const Offset(-4, 1),
    right + const Offset(-4, drop - 2),
    bottom + const Offset(10, drop - 2),
  ], LakuIllustrationColors.pine);
  polygon([
    left,
    bottom,
    bottom + const Offset(0, drop),
    left + const Offset(0, drop - 4),
  ], pine);

  for (var i = 0; i < 5; i++) {
    final x = 84.0 + i * 5.2;
    final y = 78.0 - i * 2.1;
    canvas.drawPath(
      Path()
        ..moveTo(x, y)
        ..lineTo(x + 2.4, y - 1)
        ..lineTo(x + 2.4, y + 6)
        ..lineTo(x, y + 7)
        ..close(),
      fill(pine),
    );
  }

  polygon([top, right, bottom, left], LakuIllustrationColors.white);
  polygon(const [
    Offset(53.5, 50.4),
    Offset(64.12, 46.4),
    Offset(74.74, 50.4),
    Offset(64.12, 54.4),
  ], LakuIllustrationColors.deviceGreen);

  for (var i = 0; i < 4; i++) {
    canvas.drawRect(
      Rect.fromLTWH(17.5 + i * 6.4, 69.0 + i * 2.7, 4.4, 4.0),
      fill(i == 2 ? LakuIllustrationColors.deviceHighlight : accent),
    );
  }
  canvas.drawRRect(
    RRect.fromRectAndRadius(
      const Rect.fromLTWH(52.5, 78.6, 6.2, 4.0),
      const Radius.circular(1),
    ),
    fill(accent),
  );

  if (showSignal) {
    final stroke = Paint()
      ..color = pine
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeWidth = 4.6;
    const center = Offset(62.5, 35.5);
    for (final radius in [20.0, 13.6, 7.2]) {
      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        math.pi * 1.12,
        math.pi * 0.76,
        false,
        stroke,
      );
    }
    ellipse(58, 31.5, 7, 7, accent);
  }

  if (showNodes) {
    ellipse(4, 30, 9, 9, accent);
    ellipse(113, 22, 6, 6, LakuIllustrationColors.deviceGreen);
  }
}

/// Standalone router illustration for the local network diagram.
class NetworkRouterIllustration extends StatelessWidget {
  const NetworkRouterIllustration({
    super.key,
    this.showSignal = true,
    this.showNodes = true,
  });

  final bool showSignal;
  final bool showNodes;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: _RouterPainter(showSignal: showSignal, showNodes: showNodes),
      child: const SizedBox.expand(),
    );
  }
}

class _RouterPainter extends CustomPainter {
  const _RouterPainter({required this.showSignal, required this.showNodes});

  final bool showSignal;
  final bool showNodes;

  @override
  void paint(Canvas canvas, Size size) {
    final scale = math.min(size.width / 126, size.height / 108);
    canvas.save();
    canvas.translate((size.width - 126 * scale) / 2, 0);
    canvas.scale(scale);
    paintNetworkRouter(canvas, showSignal: showSignal, showNodes: showNodes);
    canvas.restore();
  }

  @override
  bool shouldRepaint(_RouterPainter oldDelegate) =>
      oldDelegate.showSignal != showSignal ||
      oldDelegate.showNodes != showNodes;
}
