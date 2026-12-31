import 'package:flutter/material.dart';

import '../../core/theme/laku_colors.dart';

class ReviewSummary extends StatelessWidget {
  const ReviewSummary({
    super.key,
    this.centered = false,
    required this.value,
    required this.label,
    required this.color,
  });
  final String value;
  final String label;
  final Color color;
  final bool centered;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: centered
        ? CrossAxisAlignment.center
        : CrossAxisAlignment.start,
    children: [
      Text(
        value,
        style: Theme.of(context).textTheme.titleLarge?.copyWith(color: color),
      ),
      const SizedBox(height: 2),
      Text(
        label,
        textAlign: centered ? TextAlign.center : TextAlign.start,
        style: Theme.of(context).textTheme.bodyMedium
            ?.copyWith(color: Theme.of(context).colorScheme.onSurfaceVariant),
      ),
    ],
  );
}

enum QuestionStatus {
  answered('terjawab', Icons.check),
  marked('ditandai, terjawab', Icons.flag),
  markedEmpty('ditandai, belum dijawab', Icons.flag),
  unanswered('belum dijawab', Icons.radio_button_unchecked),
  current('aktif, terjawab', Icons.radio_button_checked);

  const QuestionStatus(this.label, this.icon);
  final String label;
  final IconData icon;
}

class QuestionGrid extends StatelessWidget {
  const QuestionGrid({
    super.key,
    required this.count,
    required this.statusAt,
    required this.maxColumns,
    this.minGap = 4,
  });
  final int count;
  final QuestionStatus Function(int) statusAt;
  final int maxColumns;
  final double minGap;

  @override
  Widget build(BuildContext context) {
    final side =
        MediaQuery.textScalerOf(context)
            .scale(20)
            .clamp(20.0, double.infinity) +
        28;
    return LayoutBuilder(
      builder: (context, bounds) {
        final columns = (bounds.maxWidth / (side + minGap)).floor().clamp(
          1,
          maxColumns,
        );
        return Wrap(
          runSpacing: 6,
          children: [
            for (var n = 1; n <= count; n++)
              SizedBox(
                width: bounds.maxWidth / columns,
                child: Center(
                  child: _Indicator(statusAt(n), number: n, side: side),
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
  final QuestionStatus status;
  final int? number;
  final double side;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final c = theme.colorScheme;
    final s = theme.extension<LakuSemanticColors>()!;
    final (fill, ink, border) = switch (status) {
      QuestionStatus.answered => (
        c.primaryContainer,
        c.onPrimaryContainer,
        c.primaryContainer,
      ),
      QuestionStatus.marked => (s.warningSoft, s.warning, s.warningSoft),
      QuestionStatus.markedEmpty => (s.warningSoft, s.warning, s.warning),
      QuestionStatus.unanswered => (
        c.surface,
        c.onSurfaceVariant,
        c.outlineVariant,
      ),
      QuestionStatus.current => (c.surface, c.primary, c.primary),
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
                if (status != QuestionStatus.unanswered)
                  Positioned(
                    top: 2,
                    right: 3,
                    child: Icon(status.icon, size: 11, color: ink),
                  ),
                if (status == QuestionStatus.markedEmpty)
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
      selected: status == QuestionStatus.current,
      label: 'Soal $number, ${status.label}',
      child: badge,
    );
  }
}

class QuestionLegend extends StatelessWidget {
  const QuestionLegend({super.key, this.runSpacing = 8});
  final double runSpacing;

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
          runSpacing: runSpacing,
          children: [
            for (final (state, label) in const [
              (QuestionStatus.answered, 'Terjawab'),
              (QuestionStatus.unanswered, 'Belum dijawab'),
              (QuestionStatus.marked, 'Ditandai'),
              (QuestionStatus.current, 'Soal aktif'),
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
