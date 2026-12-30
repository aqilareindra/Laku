import 'package:flutter/material.dart';

import '../../../core/theme/laku_colors.dart';
import '../../../core/theme/laku_dimensions.dart';
import '../../../shared/widgets/preview_button.dart';
import '../widgets/roadmap_cover.dart';

/// Frame 3852 — Roadmap overview for the Jaringan path.
///
/// Static Phase 1A preview: one scrolling column without main navigation and
/// an inert "Lanjut belajar" action.
class RoadmapOverviewScreen extends StatelessWidget {
  const RoadmapOverviewScreen({super.key});

  static const _goals = [
    'Mengatur alamat IP dan subnet perangkat.',
    'Menemukan penyebab gangguan koneksi.',
  ];
  static const _skills = ['IPv4', 'Subnetting', 'Routing', 'Switching'];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final semantic = theme.extension<LakuSemanticColors>()!;
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            const _OverviewAppBar(),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(
                  LakuSpacing.s16,
                  0,
                  LakuSpacing.s16,
                  LakuSpacing.s8,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const RoadmapCover(),
                    const SizedBox(height: LakuSpacing.s16),
                    Semantics(
                      header: true,
                      child: Text(
                        'Jaringan',
                        style: theme.textTheme.headlineLarge,
                      ),
                    ),
                    const SizedBox(height: 10),
                    const _MetaRow(),
                    const SizedBox(height: 18),
                    Text(
                      'Pelajari cara perangkat bertukar data, dari alamat IP '
                      'hingga koneksi antarjaringan.',
                      style: theme.textTheme.bodyLarge?.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: LakuSpacing.s24),
                    Semantics(
                      header: true,
                      child: Text(
                        'Tujuan belajar',
                        style: theme.textTheme.titleLarge,
                      ),
                    ),
                    const SizedBox(height: 14),
                    for (var i = 0; i < _goals.length; i++) ...[
                      if (i > 0) const SizedBox(height: LakuSpacing.s12),
                      _GoalRow(_goals[i]),
                    ],
                    const SizedBox(height: 22),
                    Text(
                      'Keahlian yang dilatih',
                      style: theme.textTheme.titleMedium,
                    ),
                    const SizedBox(height: LakuSpacing.s12),
                    Wrap(
                      spacing: LakuSpacing.s8,
                      runSpacing: LakuSpacing.s8,
                      children: [
                        for (final skill in _skills) _SkillChip(skill),
                      ],
                    ),
                    const SizedBox(height: LakuSpacing.s20),
                    Wrap(
                      spacing: LakuSpacing.s24,
                      runSpacing: LakuSpacing.s4,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        Text('Prasyarat', style: theme.textTheme.titleSmall),
                        Text(
                          'Bisa mengoperasikan komputer.',
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: colors.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: LakuSpacing.s12),
                    Container(
                      padding: const EdgeInsets.fromLTRB(
                        LakuSpacing.s16,
                        10,
                        LakuSpacing.s16,
                        LakuSpacing.s12,
                      ),
                      decoration: BoxDecoration(
                        color: semantic.warningSoft,
                        borderRadius: BorderRadius.circular(LakuRadius.r16),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(top: 22),
                            child: Icon(
                              Icons.workspace_premium_outlined,
                              size: LakuIconSize.i24,
                              color: colors.primary,
                            ),
                          ),
                          const SizedBox(width: LakuSpacing.s12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Sertifikat Jaringan',
                                  style: theme.textTheme.titleMedium?.copyWith(
                                    color: semantic.warning,
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  'Selesaikan seluruh kompetensi, dapatkan '
                                  'persetujuan proyek, dan lulus ujian akhir.',
                                  style: theme.textTheme.bodyMedium?.copyWith(
                                    color: semantic.warning,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: LakuSpacing.s16),
                    const PreviewButton(label: 'Lanjut belajar'),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _OverviewAppBar extends StatelessWidget {
  const _OverviewAppBar();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return ConstrainedBox(
      constraints: const BoxConstraints(minHeight: LakuSpacing.s64),
      child: Row(
        children: [
          const SizedBox(width: LakuSpacing.s8),
          IconButton(
            onPressed: null,
            disabledColor: theme.colorScheme.primary,
            iconSize: LakuIconSize.i24,
            icon: const Icon(Icons.arrow_back, semanticLabel: 'Kembali'),
          ),
          const SizedBox(width: LakuSpacing.s8),
          Expanded(
            child: Semantics(
              header: true,
              child: Text('Jalur belajar', style: theme.textTheme.titleLarge),
            ),
          ),
          const SizedBox(width: LakuSpacing.s8),
        ],
      ),
    );
  }
}

class _MetaRow extends StatelessWidget {
  const _MetaRow();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final labelStyle = theme.textTheme.labelLarge?.copyWith(
      color: colors.onSurfaceVariant,
    );
    Widget item(IconData icon, String label) => Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: LakuIconSize.i20, color: colors.primary),
        const SizedBox(width: LakuSpacing.s8),
        Text(label, style: labelStyle),
      ],
    );
    return Wrap(
      spacing: 38,
      runSpacing: LakuSpacing.s8,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        item(Icons.school_outlined, 'Pemula'),
        item(Icons.schedule, '6 jam'),
        item(Icons.layers_outlined, '10 modul'),
      ],
    );
  }
}

class _GoalRow extends StatelessWidget {
  const _GoalRow(this.label);

  final String label;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 0),
          child: Icon(
            Icons.check_circle_outline,
            size: LakuIconSize.i20,
            color: theme.colorScheme.primary,
          ),
        ),
        const SizedBox(width: LakuSpacing.s8),
        Expanded(child: Text(label, style: theme.textTheme.bodyMedium)),
      ],
    );
  }
}

class _SkillChip extends StatelessWidget {
  const _SkillChip(this.label);

  final String label;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    return Container(
      constraints: const BoxConstraints(minHeight: 32),
      padding: const EdgeInsets.symmetric(horizontal: LakuSpacing.s16),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: colors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(LakuRadius.r8),
      ),
      child: Text(
        label,
        style: theme.textTheme.labelLarge?.copyWith(color: colors.primary),
      ),
    );
  }
}
