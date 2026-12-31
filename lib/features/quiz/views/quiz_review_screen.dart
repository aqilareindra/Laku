import 'package:flutter/material.dart';

import '../../../core/theme/laku_colors.dart';
import '../../../core/theme/laku_dimensions.dart';
import '../../../shared/widgets/preview_button.dart';
import '../../../shared/widgets/question_review.dart';
import '../widgets/quiz_preview_layout.dart';

/// FigCraft `5950` — Quiz Review.
class QuizReviewScreen extends StatelessWidget {
  const QuizReviewScreen({super.key});

  static QuestionStatus _statusAt(int number) => switch (number) {
    5 => QuestionStatus.markedEmpty,
    8 || 16 => QuestionStatus.marked,
    13 || 19 => QuestionStatus.unanswered,
    20 => QuestionStatus.current,
    _ => QuestionStatus.answered,
  };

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
                child: ReviewSummary(
                  value: '17 dari 20',
                  label: 'Sudah dijawab',
                  color: theme.colorScheme.primary,
                ),
              ),
              const SizedBox(width: 30),
              Expanded(
                child: ReviewSummary(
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
        const QuestionGrid(count: 20, statusAt: _statusAt, maxColumns: 5),
        const SizedBox(height: 12),
        const QuestionLegend(),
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
