import 'package:flutter/material.dart';

import '../../../core/theme/laku_colors.dart';
import '../../../core/theme/laku_dimensions.dart';
import '../../../shared/widgets/achievement_preview.dart';
import '../../../shared/widgets/preview_button.dart';
import '../widgets/exam_preview_layout.dart';

enum ExamResultVariant { passed, failed }

class ExamResultScreen extends StatelessWidget {
  const ExamResultScreen({super.key, required this.variant});

  final ExamResultVariant variant;

  @override
  Widget build(BuildContext context) {
    final passed = variant == ExamResultVariant.passed;
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final warning = theme.extension<LakuSemanticColors>()!.warning;
    return ExamPreviewLayout(
      title: 'Hasil ujian akhir',
      content: [
        _ResultHero(passed: passed),
        const SizedBox(height: 16),
        Text(
          passed
              ? 'Selamat! Kamu telah menyelesaikan seluruh rangkaian pembelajaran Jaringan.'
              : 'Nilai belum memenuhi ambang 80. Pelajari materi, lalu ulangi ujian.',
          style: theme.textTheme.bodyLarge?.copyWith(
            color: colors.onSurfaceVariant,
            letterSpacing: 0,
          ),
        ),
        SizedBox(height: passed ? 15 : 6),
        _Summary(passed: passed),
        SizedBox(height: passed ? 11 : 7),
        Text('Performa per kompetensi', style: theme.textTheme.titleMedium),
        const SizedBox(height: 5),
        for (final (label, value, color) in [
          ('Dasar Jaringan', passed ? 10 : 8, colors.primary),
          (
            'IP Address dan Subnetting',
            passed ? 9 : 6,
            passed ? colors.primary : warning,
          ),
          (
            'Protokol Jaringan',
            passed ? 8 : 7,
            passed ? colors.primary : warning,
          ),
          (
            'Routing dan troubleshooting',
            passed ? 9 : 7,
            passed ? colors.primary : warning,
          ),
        ]) ...[
          _Competency(label: label, value: value, color: color),
          const SizedBox(height: 8),
        ],
        SizedBox(height: passed ? 7 : 11),
        _ResultNotice(passed: passed),
      ],
      footerInset: 12,
      actions: [
        PreviewButton(label: passed ? 'Lihat Sertifikat' : 'Ulangi ujian'),
        const SizedBox(height: 8),
        PreviewButton(
          label: passed ? 'Kembali ke roadmap' : 'Tinjau roadmap',
          variant: PreviewButtonVariant.outlined,
        ),
      ],
    );
  }
}

class _ResultHero extends StatelessWidget {
  const _ResultHero({required this.passed});
  final bool passed;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final c = theme.colorScheme;
    final s = theme.extension<LakuSemanticColors>()!;
    final scaler = MediaQuery.textScalerOf(context);
    final heading = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 14),
        Text(
          passed ? 'Ujian akhir\nlulus' : 'Ujian akhir\nbelum lulus',
          style: theme.textTheme.headlineMedium?.copyWith(
            color: passed ? c.onPrimary : c.onSurface,
          ),
        ),
        const SizedBox(height: 10),
        Text(
          passed ? 'Ambang lulus: 80' : 'Nilai minimum: 80',
          style: theme.textTheme.labelLarge?.copyWith(
            color: passed ? c.primaryContainer : s.warning,
          ),
        ),
      ],
    );
    final ring = ScoreIndicator(
      score: passed ? 90 : 70,
      diameter: scaler.scale(116).clamp(116, 220),
    );
    final trophy = CircleAvatar(
      radius: 21,
      backgroundColor: c.primaryContainer,
      child: Icon(Icons.emoji_events_outlined, color: c.primary),
    );
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 10, 18, 10),
      decoration: BoxDecoration(
        color: passed ? c.onPrimaryContainer : s.warningSoft,
        borderRadius: BorderRadius.circular(LakuRadius.r20),
      ),
      child: LayoutBuilder(
        builder: (context, bounds) {
          if (bounds.maxWidth < scaler.scale(320)) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                heading,
                const SizedBox(height: 12),
                Center(
                  child: Wrap(
                    crossAxisAlignment: WrapCrossAlignment.center,
                    spacing: 12,
                    children: [if (passed) trophy, ring],
                  ),
                ),
              ],
            );
          }
          return Row(
            children: [
              Expanded(child: heading),
              if (passed)
                Padding(
                  padding: const EdgeInsets.only(top: 54, right: 24),
                  child: trophy,
                ),
              ring,
            ],
          );
        },
      ),
    );
  }
}

class _Summary extends StatelessWidget {
  const _Summary({required this.passed});
  final bool passed;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final c = theme.colorScheme;
    return Container(
      padding: EdgeInsets.fromLTRB(15, 13, 15, passed ? 6 : 11),
      decoration: BoxDecoration(
        color: c.surface,
        borderRadius: BorderRadius.circular(LakuRadius.r16),
        border: Border.all(color: c.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Ringkasan ujian • 40 soal', style: theme.textTheme.titleMedium),
          SizedBox(height: passed ? 3 : 6),
          SizedBox(
            width: double.infinity,
            child: Wrap(
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: 12,
              runSpacing: 8,
              children: [
                Text(
                  passed
                      ? '36 benar  /  4 salah\nNilai minimum 80'
                      : '28 benar  /  12 salah atau kosong\nNilai minimum 80',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: c.onSurfaceVariant,
                  ),
                ),
                if (passed)
                  SizedBox(
                    width: MediaQuery.textScalerOf(context).scale(146),
                    child: const XpReward('+500 XP'),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Competency extends StatelessWidget {
  const _Competency({
    required this.label,
    required this.value,
    required this.color,
  });
  final String label;
  final int value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.textTheme.labelLarge;
    return Semantics(
      container: true,
      excludeSemantics: true,
      label: '$label, $value dari 10',
      child: Column(
        children: [
          Row(
            children: [
              Expanded(child: Text(label, style: style)),
              const SizedBox(width: 8),
              Text(
                '$value/10',
                style: style?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          LinearProgressIndicator(
            value: value / 10,
            color: color,
            backgroundColor: theme.colorScheme.surfaceContainerHigh,
            minHeight: 5,
            borderRadius: BorderRadius.circular(3),
          ),
        ],
      ),
    );
  }
}

class _ResultNotice extends StatelessWidget {
  const _ResultNotice({required this.passed});
  final bool passed;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final c = theme.colorScheme;
    return Container(
      padding: passed
          ? const EdgeInsets.fromLTRB(8, 10, 14, 6)
          : const EdgeInsets.symmetric(horizontal: 15, vertical: 12),
      decoration: BoxDecoration(
        color: passed ? c.primaryContainer : c.surfaceContainerLow,
        borderRadius: BorderRadius.circular(LakuRadius.r12),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (passed) ...[
            Icon(Icons.workspace_premium_outlined, color: c.primary),
            const SizedBox(width: 6),
          ],
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  passed
                      ? 'Sertifikat sudah terbit'
                      : 'Prioritas belajar ulang',
                  style: theme.textTheme.titleMedium?.copyWith(
                    color: passed ? c.onPrimaryContainer : c.onSurface,
                  ),
                ),
                Text(
                  passed
                      ? 'Kamu otomatis menerima sertifikat Jaringan setelah lulus ujian akhir.'
                      : 'IP Address dan Subnetting, Protokol Jaringan, serta Routing dan troubleshooting.',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: passed ? c.onPrimaryContainer : c.onSurfaceVariant,
                    letterSpacing: 0,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
