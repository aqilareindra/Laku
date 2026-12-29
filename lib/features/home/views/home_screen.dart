import 'package:flutter/material.dart';

import '../../../core/theme/laku_dimensions.dart';
import '../../../shared/widgets/main_menu_row.dart';

class HomeHeader extends StatelessWidget {
  const HomeHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: LakuSpacing.s8),
      child: Row(
        children: [
          Expanded(
            child: Text(
              'Laku',
              style: theme.textTheme.displaySmall!.copyWith(
                color: colors.primary,
              ),
            ),
          ),
          IconButton(
            onPressed: null,
            disabledColor: colors.primary,
            icon: const Icon(
              Icons.notifications_none,
              semanticLabel: 'Notifikasi',
            ),
          ),
          const SizedBox(width: LakuSpacing.s4),
          SizedBox.square(
            dimension: LakuTouchSize.t48,
            child: Center(
              child: CircleAvatar(
                radius: 20,
                backgroundColor: colors.primaryContainer,
                child: FittedBox(
                  child: Text(
                    'DA',
                    semanticsLabel: 'Dinda Ayu',
                    style: theme.textTheme.titleSmall!.copyWith(
                      color: colors.onPrimaryContainer,
                    ),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(width: LakuSpacing.s4),
        ],
      ),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final text = theme.textTheme;
    final colors = theme.colorScheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SizedBox(height: LakuSpacing.s8),
        Text('Halo, Dinda!', style: text.headlineMedium),
        const SizedBox(height: LakuSpacing.s4),
        Text(
          'Siap melanjutkan belajarmu?',
          style: text.bodyLarge!.copyWith(color: colors.onSurfaceVariant),
        ),
        const SizedBox(height: LakuSpacing.s16),
        const _ContinueCard(),
        const SizedBox(height: LakuSpacing.s16),
        Wrap(
          alignment: WrapAlignment.spaceBetween,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            Text('Jelajahi bidang', style: text.titleLarge),
            TextButton(
              onPressed: null,
              style: TextButton.styleFrom(
                disabledForegroundColor: colors.primary,
                padding: EdgeInsets.zero,
                minimumSize: const Size(88, 48),
              ),
              child: const Text('Lihat semua'),
            ),
          ],
        ),
        const SizedBox(height: LakuSpacing.s4),
        for (final (name, icon) in const [
          ('Jaringan', Icons.router_outlined),
          ('Keamanan Siber', Icons.shield_outlined),
          ('Troubleshooting', Icons.build_outlined),
          ('IoT', Icons.sensors),
          ('Robotika', Icons.smart_toy_outlined),
        ])
          MainMenuRow(name, icon),
      ],
    );
  }
}

class _ContinueCard extends StatelessWidget {
  const _ContinueCard();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final text = theme.textTheme.apply(
      bodyColor: colors.onPrimaryContainer,
      displayColor: colors.onPrimaryContainer,
    );
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
      decoration: BoxDecoration(
        color: colors.primaryContainer,
        borderRadius: BorderRadius.circular(LakuRadius.r20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Jaringan', style: text.titleMedium),
                  Text('Alamat IP', style: text.headlineLarge),
                ],
              ),
              SizedBox(
                width: 126,
                height: 109,
                child: Icon(Icons.router, size: 96, color: colors.primary),
              ),
            ],
          ),
          const SizedBox(height: 1),
          Row(
            children: [
              Expanded(
                child: LinearProgressIndicator(
                  value: .2,
                  minHeight: 8,
                  backgroundColor: colors.surface,
                  borderRadius: BorderRadius.circular(LakuRadius.r4),
                  semanticsLabel: 'Progres Jaringan',
                ),
              ),
              const SizedBox(width: LakuSpacing.s8),
              SizedBox(
                width: MediaQuery.textScalerOf(context).scale(44),
                child: Text(
                  '20%',
                  textAlign: TextAlign.end,
                  style: text.titleMedium,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          FilledButton(
            onPressed: null,
            style: FilledButton.styleFrom(
              disabledBackgroundColor: colors.primary,
              disabledForegroundColor: colors.onPrimary,
              minimumSize: const Size(0, LakuTouchSize.t48),
            ),
            child: const Text('Lanjut belajar'),
          ),
        ],
      ),
    );
  }
}
