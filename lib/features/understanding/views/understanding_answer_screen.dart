import 'package:flutter/material.dart';

import '../../../core/theme/laku_colors.dart';
import '../../../core/theme/laku_dimensions.dart';
import '../models/understanding_preview.dart';
import '../widgets/understanding_editor.dart';
import '../widgets/understanding_layout.dart';

class UnderstandingAnswerScreen extends StatelessWidget {
  const UnderstandingAnswerScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final semantic = theme.extension<LakuSemanticColors>()!;
    final text = theme.textTheme;
    return UnderstandingLayout(
      title: 'Uji Pemahaman',
      primary: 'Kirim Jawaban',
      secondary: 'Simpan Draf',
      children: [
        Wrap(
          alignment: WrapAlignment.spaceBetween,
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: 8,
          runSpacing: 4,
          children: [
            Container(
              constraints: const BoxConstraints(minWidth: 154),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: colors.primaryContainer,
                borderRadius: BorderRadius.circular(LakuRadius.r8),
              ),
              child: Text(
                'Jaringan / IP Address',
                style: text.labelMedium?.copyWith(
                  color: colors.onPrimaryContainer,
                  letterSpacing: 0,
                ),
              ),
            ),
            Text(
              'Wajib • Tidak dinilai',
              style: text.labelMedium?.copyWith(color: colors.onSurfaceVariant),
            ),
          ],
        ),
        const SizedBox(height: 18),
        Text(UnderstandingPreview.question, style: text.titleLarge),
        const SizedBox(height: 6),
        Align(
          alignment: Alignment.centerLeft,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 280),
            child: Text(
              'Tuliskan jawaban berdasarkan pemahamanmu sendiri.',
              style: text.bodyLarge?.copyWith(color: colors.onSurfaceVariant),
            ),
          ),
        ),
        const SizedBox(height: 8),
        Text('Panduan Menjawab', style: text.titleMedium),
        for (final hint in [
          'Penyebab masalah',
          'Dampak yang terjadi',
          'Solusi yang dapat dilakukan',
        ])
          Padding(
            padding: const EdgeInsets.only(top: 4),
            child: Row(
              children: [
                const SizedBox(
                  width: 17,
                  child: ExcludeSemantics(child: Text('•')),
                ),
                Expanded(
                  child: Text(
                    hint,
                    style: text.bodyMedium?.copyWith(
                      color: colors.onSurfaceVariant,
                    ),
                  ),
                ),
              ],
            ),
          ),
        const SizedBox(height: 12),
        const UnderstandingEditor(
          label: 'Jawabanmu',
          value: UnderstandingPreview.answer,
          count: '159 / 1.000 karakter',
          minimum: 'Minimal 50 karakter.',
        ),
        const SizedBox(height: 8),
        Text(
          'Draf tersimpan pukul 14.32',
          style: text.labelMedium?.copyWith(
            color: semantic.success,
            letterSpacing: 0,
          ),
        ),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
          decoration: BoxDecoration(
            color: semantic.reviewSoft,
            borderRadius: BorderRadius.circular(LakuRadius.r12),
          ),
          child: Row(
            children: [
              Icon(Icons.lock_outline, color: colors.primary),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  'Setelah mengirim jawaban, kamu dapat melihat perspektif peserta lain.',
                  style: text.bodyMedium?.copyWith(color: semantic.review),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
