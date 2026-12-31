import 'package:flutter/material.dart';

import '../../../core/theme/laku_colors.dart';
import '../../../shared/widgets/achievement_preview.dart';
import '../../../shared/widgets/preview_button.dart';
import '../../roadmap/widgets/roadmap_connectors.dart';

/// Static Phase 1A preview of the completed IP Address competency.
class CompetencyCompletionScreen extends StatelessWidget {
  const CompetencyCompletionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: LakuColors.background,
      body: SafeArea(
        child: Column(
          children: [
            const _CompletionAppBar(),
            Expanded(
              child: LayoutBuilder(
                builder: (context, bounds) {
                  final margin = bounds.maxWidth < 600 ? 16.0 : 24.0;
                  return SingleChildScrollView(
                    key: const ValueKey('completion-scroll'),
                    padding: EdgeInsets.fromLTRB(margin, 16, margin, 16),
                    child: Center(
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 640),
                        child: const _CompletionContent(),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CompletionAppBar extends StatelessWidget {
  const _CompletionAppBar();

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: const BoxConstraints(minHeight: 64),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8),
        child: Row(
          children: [
            Semantics(
              label: 'Kembali',
              button: true,
              enabled: false,
              child: const SizedBox.square(
                dimension: 48,
                child: Center(
                  child: Icon(Icons.arrow_back, color: Color(0xFF006B4D)),
                ),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Semantics(
                header: true,
                child: Text(
                  'Kompetensi selesai',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CompletionContent extends StatelessWidget {
  const _CompletionContent();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const AchievementIllustration(),
        const SizedBox(height: 24),
        Semantics(
          header: true,
          child: Text(
            'IP Address selesai',
            textAlign: TextAlign.center,
            style: theme.textTheme.headlineSmall,
          ),
        ),
        const SizedBox(height: 8),
        Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 318),
            child: Text(
              'Semua kegiatan wajib untuk kompetensi IP Address sudah selesai.',
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyLarge?.copyWith(
                color: colors.onSurfaceVariant,
              ),
            ),
          ),
        ),
        const SizedBox(height: 9),
        const _CompletionChecklist(),
        const SizedBox(height: 5),
        const Align(
          alignment: Alignment.centerLeft,
          child: XpReward('+150 XP total'),
        ),
        const SizedBox(height: 8),
        Wrap(
          alignment: WrapAlignment.spaceBetween,
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: 8,
          runSpacing: 4,
          children: [
            Text('Progres roadmap', style: theme.textTheme.titleMedium),
            Text(
              '30% • 3 dari 10',
              style: theme.textTheme.labelLarge?.copyWith(
                color: colors.primary,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        const RoadmapProgressBar(value: .3, semanticsLabel: 'Progres roadmap'),
        const SizedBox(height: 20),
        Text(
          'Kompetensi yang baru terbuka',
          style: theme.textTheme.titleMedium,
        ),
        const SizedBox(height: 1),
        Text(
          'Subnetting  /  Protokol Jaringan',
          style: theme.textTheme.labelLarge?.copyWith(color: colors.primary),
        ),
        const SizedBox(height: 28),
        const PreviewButton(label: 'Lanjut belajar'),
        const SizedBox(height: 8),
        const PreviewButton(
          label: 'Kembali ke roadmap',
          variant: PreviewButtonVariant.outlined,
        ),
      ],
    );
  }
}

class _CompletionChecklist extends StatelessWidget {
  const _CompletionChecklist();

  @override
  Widget build(BuildContext context) {
    const items = [
      'Materi IP Address selesai',
      'Uji Pemahaman selesai',
      'Kuis pilihan ganda lulus',
    ];
    final semantic = Theme.of(context).extension<LakuSemanticColors>()!;
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          for (var i = 0; i < items.length; i++) ...[
            if (i > 0) const SizedBox(height: 16),
            Row(
              children: [
                CircleAvatar(
                  radius: 12,
                  backgroundColor: semantic.successSoft,
                  child: Icon(Icons.check, size: 18, color: semantic.success),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    items[i],
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}
