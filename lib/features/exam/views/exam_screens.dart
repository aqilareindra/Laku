import 'package:flutter/material.dart';

import '../../../core/theme/laku_colors.dart';
import '../../../core/theme/laku_dimensions.dart';
import '../../../shared/widgets/network_router_illustration.dart';
import '../../../shared/widgets/preview_button.dart';
import '../../../shared/widgets/question_preview.dart';
import '../widgets/exam_preview_layout.dart';

class ExamIntroductionScreen extends StatelessWidget {
  const ExamIntroductionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    final c = t.colorScheme;
    return ExamPreviewLayout(
      title: 'Persiapan ujian',
      content: [
        const _ExamIntroHero(),
        const SizedBox(height: 21),
        const Row(
          children: [
            _Metric('40 soal', 'Jumlah soal'),
            _Metric('60 menit', 'Durasi'),
            _Metric('80%', 'Nilai minimum'),
          ],
        ),
        const SizedBox(height: 24),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Text('Prasyarat ujian', style: t.textTheme.titleMedium),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                '10 dari 10 selesai',
                textAlign: TextAlign.end,
                style: t.textTheme.labelLarge?.copyWith(
                  color: t.extension<LakuSemanticColors>()!.success,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 7),
        const _Prerequisites(),
        const SizedBox(height: 8),
        Text(
          'Proyek disetujui • Email terverifikasi',
          style: t.textTheme.bodyMedium?.copyWith(color: c.onSurfaceVariant),
        ),
        const SizedBox(height: 16),
        Text('Ketentuan', style: t.textTheme.titleMedium),
        const SizedBox(height: 5),
        Text(
          'Waktu berjalan sejak ujian dimulai. Jawaban dikirim otomatis ketika waktu habis.',
          style: t.textTheme.bodyMedium?.copyWith(color: c.onSurfaceVariant),
        ),
        const SizedBox(height: 21),
        Row(
          children: [
            SizedBox.square(
              dimension: 48,
              child: Semantics(
                checked: false,
                enabled: false,
                label: 'Persetujuan ketentuan ujian',
                child: Icon(
                  Icons.check_box_outline_blank,
                  color: c.onSurfaceVariant,
                ),
              ),
            ),
            const SizedBox(width: 3),
            Expanded(
              child: Text(
                'Saya telah membaca dan menyetujui ketentuan ujian.',
                style: t.textTheme.labelLarge,
              ),
            ),
          ],
        ),
      ],
      actions: const [PreviewButton(label: 'Mulai ujian', disabled: true)],
    );
  }
}

class _ExamIntroHero extends StatelessWidget {
  const _ExamIntroHero();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final label = theme.textTheme.labelLarge?.copyWith(
      color: colors.primaryContainer,
    );
    return LayoutBuilder(
      builder: (context, bounds) {
        final beside =
            bounds.maxWidth >= 328 &&
            MediaQuery.textScalerOf(context).scale(28) <= 28;
        final router = SizedBox(
          width: 135,
          height: 116,
          child: Stack(
            alignment: Alignment.topCenter,
            children: [
              const NetworkRouterIllustration(),
              Icon(Icons.wifi, size: 46, color: colors.primary),
            ],
          ),
        );
        return Container(
          constraints: const BoxConstraints(minHeight: 166),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: colors.onPrimaryContainer,
            borderRadius: BorderRadius.circular(LakuRadius.r20),
          ),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Evaluasi roadmap', style: label),
                    const SizedBox(height: 8),
                    Text(
                      'Ujian Akhir\nJaringan',
                      style: theme.textTheme.headlineMedium?.copyWith(
                        color: colors.onPrimary,
                      ),
                    ),
                    const SizedBox(height: 9),
                    Text(
                      'Pilihan ganda',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: colors.primaryContainer,
                      ),
                    ),
                    if (!beside) Center(child: router),
                  ],
                ),
              ),
              if (beside) router,
            ],
          ),
        );
      },
    );
  }
}

class _Metric extends StatelessWidget {
  const _Metric(this.value, this.label);
  final String value, label;
  @override
  Widget build(BuildContext context) => Expanded(
    child: Column(
      children: [
        Text(
          value,
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.titleMedium
              ?.copyWith(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 3),
        Text(
          label,
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.bodyMedium
              ?.copyWith(color: Theme.of(context).colorScheme.onSurfaceVariant),
        ),
      ],
    ),
  );
}

class _Prerequisites extends StatelessWidget {
  const _Prerequisites();
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
    decoration: BoxDecoration(
      color: Theme.of(context).colorScheme.surfaceContainerLow,
      borderRadius: BorderRadius.circular(LakuRadius.r16),
    ),
    child: Column(
      children: [
        for (final item in const [
          'Dasar Jaringan dan IP Address',
          'Subnetting dan Protokol Jaringan',
          'Routing dan kompetensi wajib lainnya',
        ])
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 12,
                  backgroundColor: Theme.of(context)
                      .extension<LakuSemanticColors>()!
                      .successSoft,
                  child: Icon(
                    Icons.check,
                    semanticLabel: 'Selesai',
                    color: Theme.of(context)
                        .extension<LakuSemanticColors>()!
                        .success,
                    size: 18,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    item,
                    style: Theme.of(context).textTheme.titleMedium
                        ?.copyWith(letterSpacing: 0),
                  ),
                ),
              ],
            ),
          ),
      ],
    ),
  );
}

class ExamQuestionScreen extends StatelessWidget {
  const ExamQuestionScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    final c = t.colorScheme;
    return ExamPreviewLayout(
      title: 'Ujian Akhir Jaringan',
      close: true,
      footerInset: 0,
      header: Wrap(
        alignment: WrapAlignment.spaceBetween,
        crossAxisAlignment: WrapCrossAlignment.center,
        spacing: 8,
        runSpacing: 4,
        children: [
          Text(
            'Soal 24 dari 40',
            style: t.textTheme.titleMedium?.copyWith(color: c.primary),
          ),
          const ExamTimer(time: '42:18', label: 'Sisa waktu 42 menit 18 detik'),
        ],
      ),
      content: [
        LinearProgressIndicator(
          value: .6,
          minHeight: 8,
          borderRadius: BorderRadius.circular(4),
          backgroundColor: c.surfaceContainerHigh,
          semanticsLabel: 'Progres ujian',
          semanticsValue: '60%',
        ),
        const SizedBox(height: 31),
        Text(
          'Berapa alamat broadcast untuk subnet yang memuat host 10.24.8.70/26?',
          style: t.textTheme.titleLarge,
        ),
        const SizedBox(height: 22),
        Text(
          'Pilih satu jawaban.',
          style: t.textTheme.bodyMedium?.copyWith(color: c.onSurfaceVariant),
        ),
        const SizedBox(height: 18),
        for (final option in const [
          '10.24.8.63',
          '10.24.8.95',
          '10.24.8.127',
          '10.24.8.255',
        ]) ...[
          QuestionChoice(
            label: option,
            selected: false,
            unselectedIconColor: c.onSurfaceVariant,
          ),
          const SizedBox(height: 4),
        ],
        const SizedBox(height: 16),
        const QuestionButtonPair(first: 'Tandai soal', second: 'Daftar soal'),
      ],
      actions: const [
        QuestionButtonPair(),
        SizedBox(height: 4),
        PreviewButton(label: 'Periksa dan akhiri ujian'),
      ],
    );
  }
}
