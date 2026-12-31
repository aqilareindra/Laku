import 'package:flutter/material.dart';

import '../../../core/theme/laku_illustration_colors.dart';
import '../../../shared/widgets/network_router_illustration.dart';

const _diagramWidth = 358.0;
const _diagramHeight = 172.0;

Widget _diagramBox(
  Widget child, {
  required Color background,
  double height = _diagramHeight,
}) => AspectRatio(
  aspectRatio: _diagramWidth / height,
  child: ClipRRect(
    borderRadius: BorderRadius.circular(20),
    child: ColoredBox(
      color: background,
      child: FittedBox(
        fit: BoxFit.contain,
        child: SizedBox(width: _diagramWidth, height: height, child: child),
      ),
    ),
  ),
);

/// FigCraft `Laku/Visual/IPv4 octets` (frame 3861): 192.168.1.10 on /24.
class Ipv4OctetsDiagram extends StatelessWidget {
  const Ipv4OctetsDiagram({super.key});

  @override
  Widget build(BuildContext context) {
    return _diagramBox(
      Semantics(
        label: 'Diagram alamat 192.168.1.10 pada subnet /24',
        child: const ExcludeSemantics(child: _Ipv4OctetsContent()),
      ),
      background: LakuIllustrationColors.pine,
    );
  }
}

class _Ipv4OctetsContent extends StatelessWidget {
  const _Ipv4OctetsContent();

  static const _octets = ['192', '168', '1', '10'];

  @override
  Widget build(BuildContext context) {
    const labelStyle = TextStyle(
      fontFamily: 'Figtree',
      fontSize: 14,
      height: 20 / 14,
      fontWeight: FontWeight.w600,
      color: LakuIllustrationColors.white,
    );
    Widget octet(int index) {
      final host = index == 3;
      final color = host
          ? LakuIllustrationColors.accent
          : LakuIllustrationColors.mint;
      final textColor = host
          ? LakuIllustrationColors.onAccent
          : LakuIllustrationColors.routerInk;
      return Container(
        width: 66,
        height: 52,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Text(
          _octets[index],
          style: TextStyle(
            fontFamily: 'Figtree',
            fontSize: 28,
            height: 36 / 28,
            fontWeight: FontWeight.w700,
            color: textColor,
          ),
        ),
      );
    }

    return Stack(
      children: [
        const Positioned(
          left: 20,
          top: 16,
          child: Text('Contoh alamat pada subnet /24', style: labelStyle),
        ),
        for (var i = 0; i < 4; i++) ...[
          Positioned(left: 20 + i * 84, top: 52, child: octet(i)),
          if (i < 3)
            Positioned(
              left: 92 + i * 84,
              top: 88,
              child: const SizedBox.square(
                dimension: 6,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: LakuIllustrationColors.white,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            ),
        ],
        Positioned(
          left: 20,
          top: 112,
          child: Container(
            width: 234,
            height: 3,
            color: LakuIllustrationColors.mint,
          ),
        ),
        Positioned(
          left: 272,
          top: 112,
          child: Container(
            width: 66,
            height: 3,
            color: LakuIllustrationColors.accent,
          ),
        ),
        const Positioned(
          left: 20,
          top: 132,
          child: SizedBox(
            width: 234,
            child: Text(
              'Jaringan',
              style: TextStyle(
                fontFamily: 'Figtree',
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: LakuIllustrationColors.mint,
              ),
            ),
          ),
        ),
        const Positioned(
          left: 272,
          top: 132,
          child: SizedBox(
            width: 66,
            child: Text(
              'Host',
              style: TextStyle(
                fontFamily: 'Figtree',
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: LakuIllustrationColors.accent,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

/// FigCraft `Laku/Visual/Local network` (frame 3864): router with two hosts.
class LocalNetworkDiagram extends StatelessWidget {
  const LocalNetworkDiagram({super.key, this.compact = false});

  final bool compact;

  @override
  Widget build(BuildContext context) {
    return _diagramBox(
      Semantics(
        label: 'Diagram router dengan alamat 192.168.1.10 dan 192.168.1.11',
        child: ExcludeSemantics(child: _LocalNetworkContent(compact: compact)),
      ),
      background: LakuIllustrationColors.mint,
      height: compact ? 160 : _diagramHeight,
    );
  }
}

class _LocalNetworkContent extends StatelessWidget {
  const _LocalNetworkContent({required this.compact});
  final bool compact;

  @override
  Widget build(BuildContext context) {
    const ipStyle = TextStyle(
      fontFamily: 'Figtree',
      fontSize: 14,
      height: 20 / 14,
      fontWeight: FontWeight.w600,
      color: LakuIllustrationColors.routerInk,
    );
    Widget device(double centerX, IconData icon, String ip) => Positioned(
      left: centerX - 57,
      top: 86,
      width: 114,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: LakuIllustrationColors.white,
              shape: compact ? BoxShape.rectangle : BoxShape.circle,
              borderRadius: compact ? BorderRadius.circular(12) : null,
            ),
            alignment: Alignment.center,
            child: Icon(icon, size: 24, color: const Color(0xFF006B4D)),
          ),
          const SizedBox(height: 8),
          Text(ip, textAlign: TextAlign.center, style: ipStyle),
        ],
      ),
    );

    return Stack(
      children: [
        Positioned.fill(child: CustomPaint(painter: _CablePainter(compact))),
        const Positioned(
          left: 131,
          top: 10,
          width: 96,
          height: 83,
          child: NetworkRouterIllustration(),
        ),
        const Positioned(
          left: 126,
          top: 102,
          width: 106,
          child: Text(
            'Router',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontFamily: 'Figtree',
              fontSize: 16,
              height: 24 / 16,
              fontWeight: FontWeight.w600,
              color: LakuIllustrationColors.routerInk,
            ),
          ),
        ),
        device(63, Icons.terminal, '192.168.1.10'),
        device(295, Icons.sensors, '192.168.1.11'),
      ],
    );
  }
}

class _CablePainter extends CustomPainter {
  const _CablePainter(this.compact);
  final bool compact;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFF006B4D)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    if (compact) {
      canvas.drawPath(
        Path()
          ..moveTo(63, 93)
          ..lineTo(63, 74)
          ..quadraticBezierTo(63, 66, 71, 66)
          ..lineTo(287, 66)
          ..quadraticBezierTo(295, 66, 295, 74)
          ..lineTo(295, 93),
        paint,
      );
      return;
    }
    final path = Path()
      ..moveTo(63, 108)
      ..cubicTo(63, 80, 90, 66, 120, 68)
      ..lineTo(238, 68)
      ..cubicTo(268, 66, 295, 80, 295, 108);
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(_CablePainter oldDelegate) =>
      compact != oldDelegate.compact;
}
