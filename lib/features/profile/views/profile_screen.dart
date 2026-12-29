import 'package:flutter/material.dart';

import '../../../core/theme/laku_dimensions.dart';
import '../../../shared/widgets/main_menu_row.dart';

class ProfileHeader extends StatelessWidget {
  const ProfileHeader({super.key});
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: LakuSpacing.s8),
      child: Row(
        children: [
          Expanded(
            child: Text('Profil', style: theme.textTheme.headlineMedium),
          ),
          IconButton(
            onPressed: null,
            disabledColor: theme.colorScheme.primary,
            alignment: Alignment.centerRight,
            icon: const Icon(
              Icons.settings,
              semanticLabel: 'Pengaturan profil',
            ),
          ),
        ],
      ),
    );
  }
}

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final text = theme.textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SizedBox(height: LakuSpacing.s12),
        Wrap(
          alignment: WrapAlignment.spaceBetween,
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: 8,
          runSpacing: 8,
          children: [
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                CircleAvatar(
                  radius: 32,
                  backgroundColor: colors.primaryContainer,
                  child: FittedBox(
                    child: Text(
                      'DA',
                      style: text.titleLarge!.copyWith(
                        color: colors.onPrimaryContainer,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: LakuSpacing.s16),
                Flexible(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Dinda Ayu', style: text.titleLarge),
                      const SizedBox(height: LakuSpacing.s4),
                      Text(
                        '@dindaayu',
                        style: text.bodyMedium!.copyWith(
                          color: colors.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            OutlinedButton(
              onPressed: null,
              style: OutlinedButton.styleFrom(
                disabledForegroundColor: colors.primary,
                side: BorderSide(color: colors.outline),
                minimumSize: const Size(108, 48),
                padding: const EdgeInsets.symmetric(horizontal: 16),
              ),
              child: const Text('Edit Profil'),
            ),
          ],
        ),
        const SizedBox(height: LakuSpacing.s16),
        Text(
          'Mahasiswa Informatika yang sedang mempelajari jaringan komputer.',
          style: text.bodyLarge!.copyWith(color: colors.onSurfaceVariant),
        ),
        const SizedBox(height: LakuSpacing.s16),
        const _Statistics(),
        const SizedBox(height: LakuSpacing.s20),
        Text('Karier Saya', style: text.titleLarge),
        const SizedBox(height: LakuSpacing.s4),
        const MainMenuRow('Portofolio', Icons.folder_outlined),
        const MainMenuRow('Sertifikat', Icons.verified_outlined),
        const MainMenuRow('CV Builder', Icons.description_outlined),
        const SizedBox(height: LakuSpacing.s8),
        Text('Pembelajaran', style: text.titleLarge),
        const SizedBox(height: LakuSpacing.s4),
        const MainMenuRow('Roadmap Saya', Icons.account_tree_outlined),
        const MainMenuRow('Riwayat Belajar', Icons.schedule),
        const MainMenuRow('Tes Minat dan Bakat', Icons.explore_outlined),
      ],
    );
  }
}

class _Statistics extends StatelessWidget {
  const _Statistics();
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final text = theme.textTheme.apply(
      bodyColor: colors.onPrimaryContainer,
      displayColor: colors.onPrimaryContainer,
    );
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 15),
      decoration: BoxDecoration(
        color: colors.primaryContainer,
        borderRadius: BorderRadius.circular(LakuRadius.r20),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final stacked =
              constraints.maxWidth <
              MediaQuery.textScalerOf(context).scale(270);
          final stats = [
            for (final (value, label) in const [
              ('7', 'Hari beruntun'),
              ('840', 'XP'),
              ('0', 'Sertifikat'),
            ])
              MergeSemantics(
                child: Column(
                  children: [
                    Text(value, style: text.titleLarge),
                    const SizedBox(height: 2),
                    Text(
                      label,
                      style: text.bodyMedium,
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
          ];
          if (stacked) return Column(spacing: LakuSpacing.s12, children: stats);
          return Row(
            children: [
              for (final stat in stats) ...[
                if (stat != stats.first)
                  SizedBox(
                    height: LakuSpacing.s40,
                    child: VerticalDivider(
                      width: 1,
                      thickness: 1,
                      color: colors.primary.withValues(alpha: .25),
                    ),
                  ),
                Expanded(child: stat),
              ],
            ],
          );
        },
      ),
    );
  }
}
