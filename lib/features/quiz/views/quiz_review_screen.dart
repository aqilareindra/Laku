import 'package:flutter/material.dart';

import '../../../core/theme/laku_colors.dart';
import '../../../core/theme/laku_dimensions.dart';
import '../../../shared/widgets/preview_button.dart';
import '../widgets/quiz_preview_layout.dart';

/// FigCraft `5950` — Quiz Review.
class QuizReviewScreen extends StatelessWidget {
  const QuizReviewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final semantic = theme.extension<LakuSemanticColors>()!;
    return QuizPreviewLayout(
      title: 'Periksa kuis',
      pinActions: true,
      content: [
        const SizedBox(height: 4),
        Text('Kuis IP Address', style: theme.textTheme.headlineSmall),
        const SizedBox(height: LakuSpacing.s16),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          decoration: BoxDecoration(
            color: theme.colorScheme.surfaceContainerLow,
            borderRadius: BorderRadius.circular(LakuRadius.r16),
          ),
          child: Row(
            children: [
              Expanded(
                child: _Summary(
                  value: '17 dari 20',
                  label: 'Sudah dijawab',
                  color: theme.colorScheme.primary,
                ),
              ),
              const SizedBox(width: 30),
              Expanded(
                child: _Summary(
                  value: '3',
                  label: 'Belum dijawab',
                  color: semantic.warning,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 28),
        Text(
          'Pilih nomor untuk membuka soal.',
          style: theme.textTheme.titleMedium,
        ),
        const SizedBox(height: LakuSpacing.s16),
        const _QuestionGrid(),
        const SizedBox(height: 12),
        const _Legend(),
        const SizedBox(height: 28),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
          decoration: BoxDecoration(
            color: semantic.warningSoft,
            borderRadius: BorderRadius.circular(LakuRadius.r12),
          ),
          child: Text(
            '3 soal masih kosong. Soal kosong dihitung salah bila kamu mengirim sekarang.',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: semantic.warning,
            ),
          ),
        ),
      ],
      actions: const [
        PreviewButton(label: 'Kirim kuis'),
        SizedBox(height: LakuSpacing.s8),
        PreviewButton(
          label: 'Kembali ke soal',
          variant: PreviewButtonVariant.outlined,
        ),
      ],
    );
  }
}

class _Summary extends StatelessWidget {
  const _Summary({
    required this.value,
    required this.label,
    required this.color,
  });
  final String value;
  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        value,
        style: Theme.of(context).textTheme.titleLarge?.copyWith(color: color),
      ),
      const SizedBox(height: 2),
      Text(
        label,
        style: Theme.of(context).textTheme.bodyMedium
            ?.copyWith(color: Theme.of(context).colorScheme.onSurfaceVariant),
      ),
    ],
  );
}

enum _Status {
  answered('terjawab', Icons.check),
  marked('ditandai, terjawab', Icons.flag),
  markedEmpty('ditandai, belum dijawab', Icons.flag),
  unanswered('belum dijawab', Icons.radio_button_unchecked),
  current('aktif, terjawab', Icons.radio_button_checked);

  const _Status(this.label, this.icon);
  final String label;
  final IconData icon;

  static _Status forNumber(int number) => switch (number) {
    5 => markedEmpty,
    8 || 16 => marked,
    13 || 19 => unanswered,
    20 => current,
    _ => answered,
  };
}

class _QuestionGrid extends StatelessWidget {
  const _QuestionGrid();

  @override
  Widget build(BuildContext context) {
    final side =
        MediaQuery.textScalerOf(context)
            .scale(20)
            .clamp(20.0, double.infinity) +
        28;
    return LayoutBuilder(
      builder: (context, bounds) {
        final columns = (bounds.maxWidth / (side + 4)).floor().clamp(1, 5);
        return Wrap(
          runSpacing: 6,
          children: [
            for (var n = 1; n <= 20; n++)
              SizedBox(
                width: bounds.maxWidth / columns,
                child: Center(
                  child: _Indicator(
                    _Status.forNumber(n),
                    number: n,
                    side: side,
                  ),
                ),
              ),
          ],
        );
      },
    );
  }
}

class _Indicator extends StatelessWidget {
  const _Indicator(this.status, {this.number, this.side = 24});
  final _Status status;
  final int? number;
  final double side;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final c = theme.colorScheme;
    final s = theme.extension<LakuSemanticColors>()!;
    final (fill, ink, border) = switch (status) {
      _Status.answered => (
        c.primaryContainer,
        c.onPrimaryContainer,
        c.primaryContainer,
      ),
      _Status.marked => (s.warningSoft, s.warning, s.warningSoft),
      _Status.markedEmpty => (s.warningSoft, s.warning, s.warning),
      _Status.unanswered => (c.surface, c.onSurfaceVariant, c.outlineVariant),
      _Status.current => (c.surface, c.primary, c.primary),
    };
    final badge = Container(
      width: side,
      height: side,
      decoration: BoxDecoration(
        color: fill,
        border: Border.all(color: border),
        borderRadius: BorderRadius.circular(number == null ? 7 : 12),
      ),
      child: number == null
          ? Icon(status.icon, size: 16, color: ink)
          : Stack(
              alignment: Alignment.center,
              children: [
                Text(
                  '$number',
                  style: theme.textTheme.titleSmall?.copyWith(color: ink),
                ),
                if (status != _Status.unanswered)
                  Positioned(
                    top: 2,
                    right: 3,
                    child: Icon(status.icon, size: 11, color: ink),
                  ),
                if (status == _Status.markedEmpty)
                  Positioned(
                    top: 2,
                    left: 3,
                    child: Icon(
                      Icons.radio_button_unchecked,
                      size: 11,
                      color: ink,
                    ),
                  ),
              ],
            ),
    );
    if (number == null) return badge;
    return Semantics(
      container: true,
      button: true,
      enabled: false,
      excludeSemantics: true,
      selected: status == _Status.current,
      label: 'Soal $number, ${status.label}',
      child: badge,
    );
  }
}

class _Legend extends StatelessWidget {
  const _Legend();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return LayoutBuilder(
      builder: (context, bounds) {
        final single =
            MediaQuery.textScalerOf(context).scale(140) * 2 + 10 >
            bounds.maxWidth;
        return Wrap(
          spacing: 10,
          runSpacing: 8,
          children: [
            for (final (state, label) in const [
              (_Status.answered, 'Terjawab'),
              (_Status.unanswered, 'Belum dijawab'),
              (_Status.marked, 'Ditandai'),
              (_Status.current, 'Soal aktif'),
            ])
              SizedBox(
                width: single ? bounds.maxWidth : (bounds.maxWidth - 10) / 2,
                child: Row(
                  children: [
                    _Indicator(state),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        label,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
          ],
        );
      },
    );
  }
}
