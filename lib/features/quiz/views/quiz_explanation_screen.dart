import 'package:flutter/material.dart';

import '../../../core/theme/laku_colors.dart';
import '../../../core/theme/laku_dimensions.dart';
import '../../../shared/widgets/question_preview.dart';
import '../widgets/quiz_preview_layout.dart';

/// FigCraft `6174` — Answer Explanation.
class QuizExplanationScreen extends StatelessWidget {
  const QuizExplanationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final semantic = theme.extension<LakuSemanticColors>()!;
    return QuizPreviewLayout(
      title: 'Pembahasan kuis',
      pinActions: true,
      content: [
        Container(
          padding: const EdgeInsets.symmetric(
            horizontal: LakuSpacing.s16,
            vertical: LakuSpacing.s16,
          ),
          decoration: BoxDecoration(
            color: colors.surfaceContainerLow,
            borderRadius: BorderRadius.circular(LakuRadius.r12),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Flexible(
                child: Text(
                  'Kuis IP Address',
                  style: theme.textTheme.titleMedium,
                ),
              ),
              Text(
                '85/100',
                style: theme.textTheme.titleMedium?.copyWith(
                  color: colors.primary,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: LakuSpacing.s16),
        LayoutBuilder(
          builder: (context, bounds) {
            final minWidth = 44 + MediaQuery.textScalerOf(context).scale(48);
            final columns = ((bounds.maxWidth + 11) / (minWidth + 11))
                .floor()
                .clamp(1, 3);
            return Wrap(
              spacing: 11,
              runSpacing: 8,
              children: [
                for (final label in ['Semua', 'Benar', 'Salah'])
                  SizedBox(
                    width: (bounds.maxWidth - 11 * (columns - 1)) / columns,
                    child: _FilterChip(
                      label: label,
                      selected: label == 'Semua',
                    ),
                  ),
              ],
            );
          },
        ),
        const SizedBox(height: LakuSpacing.s24),
        Text(
          'Soal 2 dari 20',
          style: theme.textTheme.titleSmall?.copyWith(color: colors.primary),
        ),
        const SizedBox(height: LakuSpacing.s8),
        Text(
          'Manakah alamat IPv4 privat yang valid?',
          style: theme.textTheme.headlineSmall,
        ),
        const SizedBox(height: LakuSpacing.s16),
        _AnswerCard(
          title: 'Jawabanmu • Salah',
          icon: Icons.close,
          answer: '8.8.8.8',
          background: colors.errorContainer,
          foreground: colors.error,
        ),
        const SizedBox(height: LakuSpacing.s8),
        _AnswerCard(
          title: 'Jawaban benar',
          icon: Icons.check,
          answer: '192.168.1.10',
          background: semantic.successSoft,
          foreground: semantic.success,
        ),
        const SizedBox(height: LakuSpacing.s16),
        Container(
          padding: const EdgeInsets.all(15),
          constraints: const BoxConstraints(minHeight: 128),
          decoration: BoxDecoration(
            color: colors.surfaceContainerLow,
            borderRadius: BorderRadius.circular(LakuRadius.r16),
            border: Border.all(color: colors.outlineVariant),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Mengapa 192.168.1.10 benar?',
                style: theme.textTheme.titleMedium,
              ),
              const SizedBox(height: LakuSpacing.s8),
              Text(
                'Alamat ini berada dalam blok privat 192.168.0.0/16. Alamat 8.8.8.8 adalah IP publik yang digunakan oleh Google Public DNS.',
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: colors.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: LakuSpacing.s16),
        Text(
          'Materi terkait',
          style: theme.textTheme.titleSmall?.copyWith(
            color: colors.onSurfaceVariant,
          ),
        ),
        TextButton(
          onPressed: null,
          style: TextButton.styleFrom(
            disabledForegroundColor: colors.primary,
            minimumSize: const Size(48, 48),
            textStyle: theme.textTheme.labelLarge,
          ),
          child: const Text(
            'Buka materi IP privat dan publik',
            textAlign: TextAlign.center,
          ),
        ),
      ],
      actions: const [QuestionButtonPair(), SizedBox(height: 4)],
    );
  }
}

class _FilterChip extends StatelessWidget {
  const _FilterChip({required this.label, this.selected = false});
  final String label;
  final bool selected;
  @override
  Widget build(BuildContext context) => Semantics(
    container: true,
    label: label,
    button: true,
    enabled: false,
    selected: selected,
    excludeSemantics: true,
    child: Container(
      constraints: const BoxConstraints(minHeight: 48),
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: selected
            ? Theme.of(context).colorScheme.primaryContainer
            : Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(LakuRadius.r12),
        border: Border.all(
          color: selected
              ? Theme.of(context).colorScheme.primary
              : Theme.of(context).colorScheme.outline,
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (selected) ...[
            Icon(
              Icons.check,
              size: 18,
              color: Theme.of(context).colorScheme.primary,
            ),
            const SizedBox(width: 8),
          ],
          Flexible(
            child: Text(label, style: Theme.of(context).textTheme.labelLarge),
          ),
        ],
      ),
    ),
  );
}

class _AnswerCard extends StatelessWidget {
  const _AnswerCard({
    required this.title,
    required this.icon,
    required this.answer,
    required this.background,
    required this.foreground,
  });
  final String title;
  final IconData icon;
  final String answer;
  final Color background;
  final Color foreground;
  @override
  Widget build(BuildContext context) => Semantics(
    container: true,
    excludeSemantics: true,
    label: '$title: $answer',
    child: Container(
      constraints: const BoxConstraints(minHeight: 64),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(LakuRadius.r12),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 20, child: Icon(icon, size: 14, color: foreground)),
          const SizedBox(width: 7),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: Theme.of(context).textTheme.labelLarge
                      ?.copyWith(color: foreground),
                ),
                const SizedBox(height: 4),
                Text(answer, style: Theme.of(context).textTheme.titleMedium),
              ],
            ),
          ),
        ],
      ),
    ),
  );
}
