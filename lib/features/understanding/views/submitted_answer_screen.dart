import 'package:flutter/material.dart';

import '../../../core/theme/laku_dimensions.dart';
import '../widgets/understanding_layout.dart';
import '../widgets/understanding_sections.dart';

class SubmittedAnswerScreen extends StatelessWidget {
  const SubmittedAnswerScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final text = theme.textTheme;
    final colors = theme.colorScheme;
    return UnderstandingLayout(
      title: 'Uji Pemahaman',
      primary: 'Lanjut Belajar',
      secondary: 'Lihat Diskusi',
      children: [
        Container(
          height: 136,
          decoration: BoxDecoration(
            color: colors.primaryContainer,
            borderRadius: BorderRadius.circular(LakuRadius.r20),
          ),
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: CustomPaint(
              size: const Size(358, 136),
              painter: _NetworkMedal(
                colors.primary,
                theme.scaffoldBackgroundColor,
              ),
            ),
          ),
        ),
        const SizedBox(height: 24),
        Text(
          'Jawaban Berhasil Dikirim!',
          style: text.headlineSmall,
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 12),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            'Kamu telah menyelesaikan Uji Pemahaman. Lihat perspektif peserta lain atau lanjutkan pembelajaranmu.',
            style: text.bodyLarge?.copyWith(color: colors.onSurfaceVariant),
            textAlign: TextAlign.center,
          ),
        ),
        const SizedBox(height: 36),
        Text('IP Address • Konflik alamat IP', style: text.titleLarge),
        const SizedBox(height: 8),
        Text(
          'Dikirim 22 Desember 2026, 14.35 WIB',
          style: text.bodyMedium?.copyWith(
            color: colors.onSurfaceVariant,
            letterSpacing: 0,
          ),
        ),
        const SizedBox(height: 20),
        const OriginalAnswerCard('Jawabanmu'),
      ],
    );
  }
}

class _NetworkMedal extends CustomPainter {
  const _NetworkMedal(this.primary, this.background);
  final Color primary, background;
  @override
  void paint(Canvas canvas, Size size) {
    final ink = Paint()..color = primary;
    final path = Path()
      ..moveTo(44, 86)
      ..lineTo(98, 86)
      ..quadraticBezierTo(110, 86, 110, 74)
      ..lineTo(110, 54)
      ..quadraticBezierTo(110, 42, 122, 42)
      ..lineTo(232, 42)
      ..quadraticBezierTo(244, 42, 244, 54)
      ..lineTo(244, 90)
      ..quadraticBezierTo(244, 102, 256, 102)
      ..lineTo(314, 102);
    canvas.drawPath(
      path,
      ink
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2,
    );
    ink.style = PaintingStyle.fill;
    canvas.drawCircle(const Offset(44, 86), 5, ink);
    canvas.drawCircle(const Offset(314, 102), 5, ink);
    const center = Offset(179, 68);
    canvas.drawCircle(center, 47, ink);
    canvas.drawCircle(center, 39, Paint()..color = background);
    canvas.drawPath(
      Path()
        ..moveTo(159, 69)
        ..lineTo(173, 83)
        ..lineTo(199, 56),
      ink
        ..style = PaintingStyle.stroke
        ..strokeWidth = 5
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round,
    );
    final packet = Paint()..color = const Color(0xFFFFC65A);
    canvas.drawCircle(const Offset(97, 83), 4, packet);
    canvas.drawCircle(const Offset(266, 54), 5, packet);
  }

  @override
  bool shouldRepaint(_NetworkMedal oldDelegate) =>
      primary != oldDelegate.primary || background != oldDelegate.background;
}
