import 'package:flutter/material.dart';

import '../../../core/theme/laku_dimensions.dart';
import '../../../shared/widgets/preview_button.dart';
import '../widgets/quiz_preview_layout.dart';

/// FigCraft `3867` — Quiz Question.
/// Question 2 of 20 with a static 10% progress state.
class QuizQuestionScreen extends StatelessWidget {
  const QuizQuestionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    return QuizPreviewLayout(
      title: 'Kuis alamat IP',
      pinActions: true,
      content: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Flexible(
              child: Text(
                'Soal 2 dari 20',
                style: theme.textTheme.titleMedium?.copyWith(
                  color: colors.primary,
                ),
              ),
            ),
            const SizedBox(width: 8),
            Flexible(
              child: Text(
                'Pilihan ganda',
                textAlign: TextAlign.end,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: colors.onSurfaceVariant,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: LakuSpacing.s16),
        ClipRRect(
          borderRadius: BorderRadius.circular(LakuRadius.r4),
          child: LinearProgressIndicator(
            value: .1,
            minHeight: 8,
            borderRadius: BorderRadius.circular(LakuRadius.r4),
            backgroundColor: colors.surfaceContainerHigh,
            semanticsLabel: 'Progres kuis',
            semanticsValue: '10%',
          ),
        ),
        const SizedBox(height: LakuSpacing.s32),
        Text(
          'Manakah alamat IPv4 privat yang valid?',
          style: theme.textTheme.headlineSmall,
        ),
        const SizedBox(height: LakuSpacing.s16),
        Text(
          'Pilih satu jawaban.',
          style: theme.textTheme.bodyMedium?.copyWith(
            color: colors.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: LakuSpacing.s24),
        for (final option in const [
          '8.8.8.8',
          '192.168.1.10',
          '192.168.1.300',
          '1.1.1.1',
        ]) ...[
          _Choice(label: option, selected: option == '8.8.8.8', colors: colors),
          const SizedBox(height: LakuSpacing.s16),
        ],
        const SizedBox(height: LakuSpacing.s8),
        Text(
          'Satu jawaban dipilih',
          textAlign: TextAlign.center,
          style: theme.textTheme.bodyMedium?.copyWith(color: colors.primary),
        ),
      ],
      actions: const [
        QuizNavigationButtons(),
        SizedBox(height: LakuSpacing.s8),
        PreviewButton(
          label: 'Kirim jawaban',
          variant: PreviewButtonVariant.filled,
        ),
      ],
    );
  }
}

class _Choice extends StatelessWidget {
  const _Choice({
    required this.label,
    required this.selected,
    required this.colors,
  });
  final String label;
  final bool selected;
  final ColorScheme colors;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      container: true,
      label: label,
      selected: selected,
      enabled: false,
      inMutuallyExclusiveGroup: true,
      checked: selected,
      excludeSemantics: true,
      child: Container(
        constraints: const BoxConstraints(minHeight: 64),
        padding: const EdgeInsets.fromLTRB(8, 6, 16, 6),
        decoration: BoxDecoration(
          color: selected ? colors.primaryContainer : colors.surface,
          borderRadius: BorderRadius.circular(LakuRadius.r12),
          border: Border.all(
            color: selected ? colors.primary : colors.outlineVariant,
            width: selected ? 2 : 1,
          ),
        ),
        child: Row(
          children: [
            SizedBox.square(
              dimension: LakuTouchSize.t48,
              child: Icon(
                selected
                    ? Icons.radio_button_checked
                    : Icons.radio_button_unchecked,
                color: selected ? colors.primary : colors.outline,
              ),
            ),
            const SizedBox(width: LakuSpacing.s8),
            Expanded(
              child: Text(
                label,
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: selected
                      ? colors.onPrimaryContainer
                      : colors.onSurface,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
