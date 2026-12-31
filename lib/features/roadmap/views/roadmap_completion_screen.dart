import 'package:flutter/material.dart';

import '../../../core/theme/laku_dimensions.dart';
import '../../../shared/widgets/preview_button.dart';
import '../widgets/roadmap_connectors.dart';

/// Static completion of the required competencies, not project or exam approval.
class RoadmapCompletionScreen extends StatelessWidget {
  const RoadmapCompletionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            ConstrainedBox(
              constraints: const BoxConstraints(minHeight: 64),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Row(
                  children: [
                    IconButton(
                      onPressed: null,
                      tooltip: 'Kembali',
                      disabledColor: colors.primary,
                      icon: const Icon(Icons.arrow_back),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Semantics(
                        header: true,
                        child: Text(
                          'Roadmap Jaringan',
                          style: theme.textTheme.titleLarge,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                key: const ValueKey('roadmap-completion-scroll'),
                padding: EdgeInsets.fromLTRB(
                  MediaQuery.sizeOf(context).width < 600 ? 16 : 24,
                  22,
                  MediaQuery.sizeOf(context).width < 600 ? 16 : 24,
                  16,
                ),
                child: _CompletionContent(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CompletionContent extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text('Jaringan', style: theme.textTheme.headlineMedium),
        const SizedBox(height: 14),
        Text(
          '10 dari 10 kompetensi wajib selesai',
          style: theme.textTheme.titleMedium?.copyWith(color: colors.primary),
        ),
        const SizedBox(height: 21),
        const RoadmapProgressBar(
          value: 1,
          semanticsLabel: 'Progres kompetensi wajib',
        ),
        const SizedBox(height: 35),
        Text('Evaluasi roadmap', style: theme.textTheme.titleLarge),
        const SizedBox(height: 15),
        Container(
          constraints: const BoxConstraints(minHeight: 128),
          padding: const EdgeInsets.fromLTRB(16, 24, 16, 24),
          decoration: BoxDecoration(
            color: colors.primaryContainer,
            borderRadius: BorderRadius.circular(LakuRadius.r16),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Project Challenge: Terbuka',
                style: theme.textTheme.titleLarge,
              ),
              const SizedBox(height: 10),
              Text(
                'Seluruh kompetensi telah selesai. Saatnya menerapkan kemampuanmu melalui proyek.',
                style: theme.textTheme.bodyMedium,
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        const PreviewButton(label: 'Mulai Tantangan Proyek'),
        const SizedBox(height: 19),
        Text('Tahap berikutnya', style: theme.textTheme.titleMedium),
        const SizedBox(height: 8),
        Text(
          'Kirim proyekmu. Setelah admin menyetujuinya, verifikasi email untuk membuka ujian akhir.',
          style: theme.textTheme.bodyMedium,
        ),
        const SizedBox(height: 16),
        const _ConditionalStep('Ujian Akhir • Menunggu persetujuan proyek'),
        const SizedBox(height: 11),
        const _ConditionalStep('Sertifikat • Menunggu kelulusan ujian akhir'),
        const SizedBox(height: 25),
        const PreviewButton(
          label: 'Kembali ke roadmap interaktif',
          variant: PreviewButtonVariant.outlined,
        ),
      ],
    );
  }
}

class _ConditionalStep extends StatelessWidget {
  const _ConditionalStep(this.label);
  final String label;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Semantics(
      label: 'Terkunci, $label',
      excludeSemantics: true,
      child: Container(
        constraints: const BoxConstraints(minHeight: 63),
        padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 16),
        decoration: BoxDecoration(
          color: theme.colorScheme.surfaceContainerLow,
          borderRadius: BorderRadius.circular(LakuRadius.r12),
        ),
        child: Row(
          children: [
            Icon(
              Icons.lock_outline,
              size: 16,
              color: theme.colorScheme.primary,
            ),
            const SizedBox(width: 7),
            Expanded(
              child: Text(
                label,
                style: theme.textTheme.labelLarge?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
