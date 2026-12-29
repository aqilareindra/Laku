import 'package:flutter/material.dart';

import '../../../core/theme/laku_colors.dart';
import '../../../core/theme/laku_dimensions.dart';
import '../../../shared/widgets/topic_filters.dart';

class ExploreHeader extends StatelessWidget {
  const ExploreHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: LakuSpacing.s8),
      child: Row(
        children: [
          IconButton(
            onPressed: null,
            disabledColor: theme.colorScheme.primary,
            alignment: Alignment.centerLeft,
            icon: const Icon(Icons.arrow_back, semanticLabel: 'Kembali'),
          ),
          Expanded(
            child: Text('Jelajahi bidang', style: theme.textTheme.titleLarge),
          ),
        ],
      ),
    );
  }
}

class ExploreScreen extends StatelessWidget {
  const ExploreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final warning = theme.extension<LakuSemanticColors>()!.warningSoft;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const _SearchField(),
        const SizedBox(height: LakuSpacing.s16),
        const TopicFilters([
          ('Semua', 96),
          ('Infrastruktur', 126),
          ('Perangkat', 120),
        ]),
        const SizedBox(height: LakuSpacing.s16),
        const _Recommendation(),
        for (final (name, detail, icon, background) in [
          (
            'Keamanan Siber',
            'Menengah  •  9 jam  •  15 simpul',
            Icons.shield_outlined,
            colors.tertiaryContainer,
          ),
          (
            'Troubleshooting',
            'Pemula  •  4 jam  •  8 simpul',
            Icons.build_outlined,
            warning,
          ),
          (
            'Internet of Things',
            'Menengah  •  8 jam  •  14 simpul',
            Icons.sensors,
            colors.secondaryContainer,
          ),
          (
            'Robotika',
            'Menengah  •  10 jam  •  16 simpul',
            Icons.smart_toy_outlined,
            warning,
          ),
        ]) ...[
          const SizedBox(height: LakuSpacing.s8),
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: LakuSpacing.s20,
              vertical: 16,
            ),
            decoration: BoxDecoration(
              color: colors.surface,
              border: Border.all(color: colors.outlineVariant),
              borderRadius: BorderRadius.circular(LakuRadius.r20),
            ),
            child: Row(
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: background,
                    borderRadius: BorderRadius.circular(LakuRadius.r12),
                  ),
                  child: Icon(icon, color: colors.primary),
                ),
                const SizedBox(width: LakuSpacing.s12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Text(
                              name,
                              style: theme.textTheme.titleMedium,
                            ),
                          ),
                          Text(
                            '0%',
                            style: theme.textTheme.labelMedium!.copyWith(
                              color: colors.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Text(
                        detail,
                        style: theme.textTheme.bodyMedium!.copyWith(
                          color: colors.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: LakuSpacing.s12),
                Icon(Icons.chevron_right, color: colors.primary),
              ],
            ),
          ),
        ],
        const SizedBox(height: LakuSpacing.s20),
        Container(
          padding: const EdgeInsets.symmetric(
            horizontal: LakuSpacing.s16,
            vertical: 11,
          ),
          decoration: BoxDecoration(
            color: colors.tertiaryContainer,
            borderRadius: BorderRadius.circular(LakuRadius.r16),
          ),
          child: Row(
            children: [
              Icon(Icons.explore_outlined, color: colors.primary),
              const SizedBox(width: LakuSpacing.s12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Masih bingung memilih?',
                      style: theme.textTheme.titleMedium!.copyWith(
                        color: colors.onTertiaryContainer,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      'Coba tes minat dan bakat',
                      style: theme.textTheme.bodyMedium!.copyWith(
                        color: colors.onTertiaryContainer,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(Icons.chevron_right, color: colors.primary),
            ],
          ),
        ),
      ],
    );
  }
}

class _SearchField extends StatelessWidget {
  const _SearchField();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    OutlineInputBorder border(Color color, double width) => OutlineInputBorder(
      borderRadius: BorderRadius.circular(LakuRadius.r32),
      borderSide: BorderSide(color: color, width: width),
    );
    final label = theme.textTheme.labelMedium!;
    final labelHeight =
        MediaQuery.textScalerOf(context).scale(label.fontSize!) * label.height!;
    return MergeSemantics(
      child: Stack(
        children: [
          TextField(
            textAlignVertical: TextAlignVertical.bottom,
            // Keep the entire wrapped hint visible, not just the caret.
            onTap: () => Scrollable.ensureVisible(context),
            style: theme.textTheme.bodyLarge,
            decoration: InputDecoration(
              isDense: true,
              hintText: 'Nama bidang atau keahlian',
              hintMaxLines: 4,
              hintStyle: theme.textTheme.bodyLarge!.copyWith(
                color: colors.onSurfaceVariant,
              ),
              suffixIcon: Padding(
                padding: const EdgeInsets.only(right: 10),
                child: Icon(Icons.search, color: colors.primary),
              ),
              filled: true,
              fillColor: colors.surfaceContainerLow,
              contentPadding: EdgeInsets.fromLTRB(17, 14 + labelHeight, 12, 10),
              enabledBorder: border(colors.outline, 1),
              focusedBorder: border(colors.primary, 2),
            ),
          ),
          IgnorePointer(
            child: Padding(
              padding: const EdgeInsets.only(left: 17, top: 10),
              child: Text(
                'Cari bidang',
                style: label.copyWith(color: colors.onSurfaceVariant),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Recommendation extends StatelessWidget {
  const _Recommendation();
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final text = theme.textTheme.apply(
      bodyColor: colors.onPrimaryContainer,
      displayColor: colors.onPrimaryContainer,
    );
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: LakuSpacing.s16,
        vertical: 14,
      ),
      decoration: BoxDecoration(
        color: colors.primaryContainer,
        borderRadius: BorderRadius.circular(LakuRadius.r20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Wrap(
                  spacing: LakuSpacing.s24,
                  runSpacing: LakuSpacing.s4,
                  children: [
                    Text('Jaringan', style: text.titleLarge),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: colors.surface,
                        borderRadius: BorderRadius.circular(LakuRadius.r8),
                      ),
                      child: Text(
                        'Rekomendasi',
                        style: text.labelMedium!.copyWith(
                          color: colors.primary,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Icon(Icons.chevron_right, color: colors.primary),
            ],
          ),
          const SizedBox(height: LakuSpacing.s8),
          Text('Pemula  •  6 jam  •  11 simpul', style: text.bodyMedium),
          const SizedBox(height: LakuSpacing.s12),
          Row(
            children: [
              Expanded(
                child: LinearProgressIndicator(
                  value: .2,
                  minHeight: 8,
                  borderRadius: BorderRadius.circular(LakuRadius.r4),
                  backgroundColor: colors.surfaceContainerHigh,
                  semanticsLabel: 'Progres Jaringan',
                ),
              ),
              const SizedBox(width: 14),
              Text('20%', style: text.labelLarge),
              const SizedBox(width: 15),
            ],
          ),
        ],
      ),
    );
  }
}
