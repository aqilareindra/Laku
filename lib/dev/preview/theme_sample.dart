import 'package:flutter/material.dart';

import '../../core/theme/laku_colors.dart';
import '../../core/theme/laku_dimensions.dart';
import '../../core/theme/laku_elevation.dart';
import 'auth_component_samples.dart';

class ThemeSample extends StatelessWidget {
  const ThemeSample({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final semantic = theme.extension<LakuSemanticColors>()!;
    final text = theme.textTheme;
    final margin = MediaQuery.sizeOf(context).width < 600
        ? LakuSpacing.s16
        : LakuSpacing.s24;
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: EdgeInsets.all(margin),
          children: [
            Row(
              children: [
                IconButton(
                  tooltip: 'Kembali ke galeri',
                  icon: const Icon(Icons.arrow_back, size: LakuIconSize.i24),
                  onPressed: () => Navigator.of(context).pop(),
                ),
                const SizedBox(width: LakuSpacing.s8),
                Expanded(
                  child: Semantics(
                    header: true,
                    child: Text('Tema Laku', style: text.headlineMedium),
                  ),
                ),
              ],
            ),
            const SizedBox(height: LakuSpacing.s24),
            DecoratedBox(
              decoration: BoxDecoration(
                color: colors.surface,
                borderRadius: BorderRadius.circular(LakuRadius.r16),
                boxShadow: LakuElevation.level2.shadows,
              ),
              child: Padding(
                padding: const EdgeInsets.all(LakuSpacing.s16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Figtree', style: text.titleLarge),
                    const SizedBox(height: LakuSpacing.s8),
                    Text('Judul bagian', style: text.titleMedium),
                    Text(
                      'Contoh teks isi pada tema terang.',
                      style: text.bodyLarge,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: LakuSpacing.s24),
            Semantics(
              header: true,
              child: Text('Warna', style: text.titleLarge),
            ),
            for (final (label, background, foreground) in [
              ('Utama', colors.primary, colors.onPrimary),
              ('Aksen', semantic.accent, semantic.onAccent),
              ('Berhasil', semantic.successSoft, semantic.success),
              ('Informasi', semantic.infoSoft, semantic.info),
              ('Peringatan', semantic.warningSoft, semantic.warning),
              ('Perlu ditinjau', semantic.reviewSoft, semantic.review),
              ('Kesalahan', colors.errorContainer, colors.onErrorContainer),
            ]) ...[
              const SizedBox(height: LakuSpacing.s8),
              Container(
                padding: const EdgeInsets.all(LakuSpacing.s12),
                decoration: BoxDecoration(
                  color: background,
                  borderRadius: BorderRadius.circular(LakuRadius.r12),
                ),
                child: Text(
                  label,
                  style: text.titleMedium?.copyWith(color: foreground),
                ),
              ),
            ],
            const AuthComponentSamples(),
          ],
        ),
      ),
    );
  }
}
