import 'package:flutter/material.dart';

import '../../../core/theme/laku_colors.dart';
import '../../../core/theme/laku_dimensions.dart';
import '../../../shared/widgets/preview_button.dart';
import '../models/challenge_preview.dart';

class ProjectHeader extends StatelessWidget {
  const ProjectHeader({super.key});
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 14),
      child: Text('Proyek', style: Theme.of(context).textTheme.headlineMedium),
    );
  }
}

enum ProjectVariant { locked, available }

class ProjectScreen extends StatelessWidget {
  const ProjectScreen({super.key, this.variant = ProjectVariant.locked});

  final ProjectVariant variant;

  static const challenges = [
    ChallengePreview(
      title: 'Diagnosis Kerusakan Komputer',
      field: 'Troubleshooting',
      level: 'Pemula',
      icon: Icons.build_outlined,
    ),
    ChallengePreview(
      title: 'Pemantau Suhu Pintar',
      field: 'IoT',
      level: 'Menengah',
      icon: Icons.sensors,
      locked: true,
    ),
    ChallengePreview(
      title: 'Robot Pengikut Garis',
      field: 'Robotika',
      level: 'Pemula',
      icon: Icons.smart_toy_outlined,
      locked: true,
    ),
    ChallengePreview(
      title: 'Konfigurasi Keamanan Sistem',
      field: 'Keamanan Siber',
      level: 'Menengah',
      icon: Icons.shield_outlined,
      locked: true,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final available = variant == ProjectVariant.available;
    final tinted = theme.textTheme.apply(
      bodyColor: colors.onPrimaryContainer,
      displayColor: colors.onPrimaryContainer,
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            for (final (label, active) in const [
              ('Tantangan', true),
              ('Proyek Saya', false),
            ])
              Expanded(
                child: Semantics(
                  selected: active,
                  button: true,
                  enabled: false,
                  child: Container(
                    alignment: Alignment.center,
                    constraints: const BoxConstraints(
                      minHeight: LakuTouchSize.t48,
                    ),
                    decoration: BoxDecoration(
                      border: Border(
                        bottom: BorderSide(
                          width: 3,
                          color: active ? colors.primary : Colors.transparent,
                        ),
                      ),
                    ),
                    child: Text(
                      label,
                      style: theme.textTheme.labelLarge!.copyWith(
                        color: active
                            ? colors.primary
                            : colors.onSurfaceVariant,
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
        const SizedBox(height: LakuSpacing.s20),
        Container(
          padding: const EdgeInsets.fromLTRB(
            LakuSpacing.s20,
            20,
            LakuSpacing.s20,
            24,
          ),
          decoration: BoxDecoration(
            color: colors.primaryContainer,
            borderRadius: BorderRadius.circular(LakuRadius.r20),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              LayoutBuilder(
                builder: (context, constraints) {
                  final stacked =
                      constraints.maxWidth <
                      MediaQuery.textScalerOf(context).scale(300);
                  final title = Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Jaringan  ·  Pemula', style: tinted.labelLarge),
                      const SizedBox(height: LakuSpacing.s8),
                      Text(
                        'Simulasi Jaringan Lab Kampus',
                        style: tinted.headlineSmall,
                      ),
                    ],
                  );
                  final router = SizedBox(
                    width: 104,
                    height: 90,
                    child: Icon(Icons.router, size: 82, color: colors.primary),
                  );
                  if (stacked) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [title, router],
                    );
                  }
                  return Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(child: title),
                      router,
                    ],
                  );
                },
              ),
              const SizedBox(height: LakuSpacing.s16),
              Divider(
                height: 1,
                thickness: 1,
                color: colors.primary.withValues(alpha: .25),
              ),
              const SizedBox(height: 13),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    width: 24,
                    height: 24,
                    child: Icon(
                      available
                          ? Icons.check_circle_outline
                          : Icons.lock_outline,
                      size: 22,
                      color: colors.primary,
                    ),
                  ),
                  const SizedBox(width: LakuSpacing.s12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          available ? 'Tersedia' : 'Terkunci',
                          style: tinted.labelLarge,
                        ),
                        if (!available) ...[
                          const SizedBox(height: 2),
                          Text(
                            'Selesaikan seluruh kompetensi Jaringan.',
                            style: tinted.bodyMedium,
                          ),
                        ],
                      ],
                    ),
                  ),
                ],
              ),
              if (available) ...[
                const SizedBox(height: LakuSpacing.s16),
                Align(
                  alignment: Alignment.centerRight,
                  child: PreviewButton(
                    label: 'Mulai Proyek',
                    expanded: false,
                    minWidth: 156,
                  ),
                ),
              ],
            ],
          ),
        ),
        const SizedBox(height: 28),
        Text('Tantangan lainnya', style: theme.textTheme.titleLarge),
        const SizedBox(height: LakuSpacing.s12),
        for (final item in challenges)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 13),
            child: Semantics(
              button: true,
              enabled: false,
              child: Row(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: theme.extension<LakuSemanticColors>()!.successSoft,
                      borderRadius: BorderRadius.circular(LakuRadius.r12),
                    ),
                    child: Icon(
                      item.icon,
                      color: colors.primary,
                      size: LakuIconSize.i24,
                    ),
                  ),
                  const SizedBox(width: LakuSpacing.s16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(item.title, style: theme.textTheme.titleMedium),
                        const SizedBox(height: 4),
                        Text(
                          item.detail,
                          style: theme.textTheme.bodyMedium!.copyWith(
                            color: colors.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  Icon(
                    item.locked ? Icons.lock_outline : Icons.chevron_right,
                    color: colors.primary,
                    semanticLabel: item.locked ? 'Terkunci' : null,
                  ),
                  const SizedBox(width: LakuSpacing.s4),
                ],
              ),
            ),
          ),
      ],
    );
  }
}
