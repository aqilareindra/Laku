import 'package:flutter/material.dart';

import '../../../core/theme/laku_colors.dart';
import '../../../core/theme/laku_dimensions.dart';
import '../../../shared/widgets/achievement_preview.dart';
import '../../../shared/widgets/network_router_illustration.dart';
import '../../../shared/widgets/preview_button.dart';

/// Static result scenarios for FigCraft frames 6072 and 6118.
enum QuizResultVariant { passed, failed }

class QuizResultScreen extends StatelessWidget {
  const QuizResultScreen({super.key, required this.variant});

  final QuizResultVariant variant;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final passed = variant == QuizResultVariant.passed;
    final gutter = MediaQuery.sizeOf(context).width < 600
        ? LakuSpacing.s16
        : LakuSpacing.s24;
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        toolbarHeight: 64,
        leading: Padding(
          padding: const EdgeInsets.only(left: 8),
          child: Semantics(
            label: 'Kembali',
            button: true,
            enabled: false,
            excludeSemantics: true,
            child: Icon(Icons.arrow_back, color: colors.primary),
          ),
        ),
        titleSpacing: LakuSpacing.s8,
        title: const Text('Hasil kuis'),
        backgroundColor: theme.scaffoldBackgroundColor,
        surfaceTintColor: LakuColors.transparent,
      ),
      body: SafeArea(
        top: false,
        child: LayoutBuilder(
          builder: (context, bounds) => SingleChildScrollView(
            padding: EdgeInsets.fromLTRB(gutter, 12, gutter, 16),
            child: Align(
              alignment: Alignment.topCenter,
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  maxWidth: 560,
                  minHeight: (bounds.maxHeight - 28).clamp(
                    0.0,
                    double.infinity,
                  ),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        _ResultHero(passed: passed),
                        SizedBox(height: passed ? 44 : 36),
                        Text(
                          passed
                              ? 'Kuis IP Address lulus'
                              : 'Kuis IP Address belum lulus',
                          textAlign: TextAlign.center,
                          style: theme.textTheme.headlineSmall,
                        ),
                        const SizedBox(height: LakuSpacing.s8),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 14),
                          child: Text(
                            passed
                                ? 'Semua kegiatan wajib sudah selesai. Kamu bisa menyelesaikan kompetensi ini.'
                                : 'Pelajari kembali materi yang belum kamu kuasai sebelum mengulangi kuis.',
                            textAlign: TextAlign.center,
                            style: theme.textTheme.bodyLarge?.copyWith(
                              color: colors.onSurfaceVariant,
                            ),
                          ),
                        ),
                        SizedBox(height: passed ? 21 : 28),
                        _ResultSummary(passed: passed),
                        SizedBox(height: passed ? 38 : 28),
                        if (passed)
                          const Center(child: XpReward('+100 XP'))
                        else
                          const _StudyRecommendations(),
                      ],
                    ),
                    Padding(
                      padding: const EdgeInsets.only(top: LakuSpacing.s48),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          PreviewButton(
                            label: passed
                                ? 'Selesaikan Kompetensi'
                                : 'Ulangi kuis',
                          ),
                          const SizedBox(height: LakuSpacing.s8),
                          PreviewButton(
                            label: passed
                                ? 'Lihat pembahasan'
                                : 'Pelajari materi lagi',
                            variant: PreviewButtonVariant.outlined,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _ResultHero extends StatelessWidget {
  const _ResultHero({required this.passed});

  final bool passed;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final score = passed ? 85 : 60;
    final ring = Semantics(
      container: true,
      label: 'Nilai $score dari 100',
      excludeSemantics: true,
      child: SizedBox.square(
        dimension: 116,
        child: Stack(
          fit: StackFit.expand,
          alignment: Alignment.center,
          children: [
            CircularProgressIndicator(
              value: score / 100,
              color: colors.primary,
              backgroundColor: colors.surfaceContainerHighest,
              strokeWidth: 8,
              strokeAlign: CircularProgressIndicator.strokeAlignInside,
              strokeCap: StrokeCap.butt,
            ),
            Padding(
              padding: const EdgeInsets.all(8),
              child: DecoratedBox(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: colors.surface,
                ),
              ),
            ),
            Center(
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text('$score', style: theme.textTheme.displaySmall),
                      Text(
                        '/ 100',
                        style: theme.textTheme.labelLarge?.copyWith(
                          color: colors.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
    if (passed) return AchievementIllustration(score: ring);
    return Container(
      height: 136,
      padding: const EdgeInsets.fromLTRB(0, 8, 38, 4),
      decoration: BoxDecoration(
        color: theme.extension<LakuSemanticColors>()!.warningSoft,
        borderRadius: BorderRadius.circular(LakuRadius.r20),
      ),
      child: Row(
        children: [
          const Expanded(
            child: Center(
              child: SizedBox(
                width: 144,
                height: 124,
                child: NetworkRouterIllustration(),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 6, bottom: 4),
            child: ring,
          ),
        ],
      ),
    );
  }
}

class _ResultSummary extends StatelessWidget {
  const _ResultSummary({required this.passed});

  final bool passed;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final body = theme.textTheme.bodyMedium?.copyWith(
      color: colors.onSurfaceVariant,
    );
    return Container(
      padding: const EdgeInsets.fromLTRB(15, 13, 15, 11),
      decoration: BoxDecoration(
        color: colors.surface,
        border: Border.all(color: colors.outlineVariant),
        borderRadius: BorderRadius.circular(LakuRadius.r16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Ringkasan kuis • 20 soal', style: theme.textTheme.titleMedium),
          const SizedBox(height: 6),
          Text(
            passed
                ? '17 benar  /  3 salah atau kosong'
                : '12 benar  /  8 salah atau kosong',
            style: body,
          ),
          Text('Nilai minimum 80', style: body),
        ],
      ),
    );
  }
}

class _StudyRecommendations extends StatelessWidget {
  const _StudyRecommendations();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final itemStyle = theme.textTheme.titleMedium?.copyWith(
      color: colors.primary,
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text('Materi yang disarankan', style: theme.textTheme.titleMedium),
        const SizedBox(height: LakuSpacing.s12),
        Container(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 20),
          decoration: BoxDecoration(
            color: colors.surfaceContainerLow,
            borderRadius: BorderRadius.circular(LakuRadius.r16),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('IP privat dan publik', style: itemStyle),
              const SizedBox(height: LakuSpacing.s20),
              Text('Latihan IPv4 dan batas nilai oktet', style: itemStyle),
            ],
          ),
        ),
      ],
    );
  }
}
