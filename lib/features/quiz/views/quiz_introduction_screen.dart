import 'package:flutter/material.dart';

import '../../../core/theme/laku_dimensions.dart';
import '../../../shared/widgets/preview_button.dart';
import '../../learning/widgets/learning_diagrams.dart';
import '../widgets/quiz_preview_layout.dart';

/// FigCraft `5878` — Quiz Introduction.
class QuizIntroductionScreen extends StatelessWidget {
  const QuizIntroductionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    return QuizPreviewLayout(
      title: 'Persiapan kuis',
      pinActions: true,
      topPadding: 8,
      content: [
        Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 358),
            // The diagram has its own fixed coordinate system and spoken label.
            child: MediaQuery.withNoTextScaling(
              child: const LocalNetworkDiagram(compact: true),
            ),
          ),
        ),
        const SizedBox(height: 10),
        Text(
          'Jaringan / IP Address',
          style: theme.textTheme.titleSmall?.copyWith(color: colors.primary),
        ),
        const SizedBox(height: LakuSpacing.s4),
        Text('Kuis IP Address', style: theme.textTheme.headlineSmall),
        const SizedBox(height: LakuSpacing.s8),
        Text(
          'Uji pemahamanmu tentang IPv4, alamat privat, dan cara perangkat terhubung.',
          style: theme.textTheme.bodyLarge?.copyWith(
            color: colors.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: LakuSpacing.s16),
        const _QuizDetails(),
        const SizedBox(height: LakuSpacing.s24),
        Text('Sebelum mulai', style: theme.textTheme.titleMedium),
        const SizedBox(height: LakuSpacing.s4),
        Text(
          'Pilih satu jawaban per soal. Kamu bisa kembali ke soal dan memeriksa jawaban sebelum mengirim.',
          style: theme.textTheme.bodyMedium?.copyWith(
            color: colors.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: LakuSpacing.s16),
        Text(
          'Uji Pemahaman selesai • Kuis terbuka',
          style: theme.textTheme.labelLarge?.copyWith(color: colors.primary),
        ),
        const SizedBox(height: LakuSpacing.s4),
        Text(
          'Kamu bisa meninjau materi sebelum mulai.',
          style: theme.textTheme.bodyMedium?.copyWith(
            color: colors.onSurfaceVariant,
          ),
        ),
      ],
      actions: const [
        PreviewButton(label: 'Mulai kuis'),
        SizedBox(height: LakuSpacing.s8),
        PreviewButton(
          label: 'Pelajari materi lagi',
          variant: PreviewButtonVariant.outlined,
        ),
      ],
    );
  }
}

class _QuizDetails extends StatelessWidget {
  const _QuizDetails();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    Widget item(String value, String label) => Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(value, style: theme.textTheme.titleMedium),
          Text(
            label,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: colors.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: colors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(LakuRadius.r16),
      ),
      child: Column(
        children: [
          Row(
            children: [
              item('20 soal', 'Jumlah soal'),
              const SizedBox(width: LakuSpacing.s32),
              item('Estimasi 15 menit', 'Estimasi waktu'),
            ],
          ),
          const SizedBox(height: LakuSpacing.s16),
          Row(
            children: [
              item('80%', 'Nilai minimum'),
              const SizedBox(width: LakuSpacing.s32),
              item('Pilihan ganda', 'Jenis soal'),
            ],
          ),
        ],
      ),
    );
  }
}
