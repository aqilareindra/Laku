import 'package:flutter/material.dart';

import '../../../core/theme/laku_colors.dart';
import '../../../core/theme/laku_dimensions.dart';
import '../../../shared/widgets/preview_button.dart';
import '../../../shared/widgets/question_review.dart';
import '../widgets/exam_preview_layout.dart';

class ExamReviewScreen extends StatelessWidget {
  const ExamReviewScreen({super.key});

  // A later snapshot than the unanswered question shown in the question preview.
  static QuestionStatus _statusAt(int number) => switch (number) {
    9 => QuestionStatus.markedEmpty,
    12 || 24 || 33 || 38 => QuestionStatus.marked,
    19 || 27 || 39 => QuestionStatus.unanswered,
    40 => QuestionStatus.current,
    _ => QuestionStatus.answered,
  };

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final warning = theme.extension<LakuSemanticColors>()!.warning;
    final body = theme.textTheme.bodyMedium?.copyWith(
      color: colors.onSurfaceVariant,
    );
    return ExamPreviewLayout(
      title: 'Periksa ujian',
      header: Wrap(
        alignment: WrapAlignment.spaceBetween,
        crossAxisAlignment: WrapCrossAlignment.center,
        spacing: 8,
        runSpacing: 4,
        children: [
          Text('Total 40 soal', style: theme.textTheme.titleLarge),
          const ExamTimer(time: '06:42', label: 'Sisa waktu 6 menit 42 detik'),
        ],
      ),
      content: [
        Container(
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: colors.surfaceContainerLow,
            borderRadius: BorderRadius.circular(LakuRadius.r16),
          ),
          child: Row(
            children: [
              for (final (value, label, color) in [
                ('36', 'Dijawab', colors.primary),
                ('4', 'Kosong', warning),
                ('5', 'Ditandai', warning),
              ])
                Expanded(
                  child: ReviewSummary(
                    value: value,
                    label: label,
                    color: color,
                    centered: true,
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(height: 13),
        Text('Pilih nomor untuk kembali ke soal.', style: body),
        const SizedBox(height: 12),
        const QuestionGrid(
          count: 40,
          maxColumns: 7,
          minGap: 3,
          statusAt: _statusAt,
        ),
        const SizedBox(height: 7),
        const QuestionLegend(runSpacing: 2),
        const SizedBox(height: 18),
        Text(
          '4 soal kosong dihitung salah jika dikirim.',
          style: theme.textTheme.labelLarge?.copyWith(color: warning),
        ),
      ],
      footerInset: 12,
      actions: const [
        PreviewButton(label: 'Kirim ujian'),
        SizedBox(height: 8),
        PreviewButton(
          label: 'Lanjutkan ujian',
          variant: PreviewButtonVariant.outlined,
        ),
      ],
    );
  }
}
