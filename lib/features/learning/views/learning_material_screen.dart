import 'package:flutter/material.dart';

import '../../../core/theme/laku_colors.dart';
import '../../../shared/widgets/preview_button.dart';
import '../../roadmap/widgets/roadmap_connectors.dart';
import '../widgets/learning_diagrams.dart';

/// FigCraft `Laku/Template/Learning`: 64 dp top bar and a scrolling article
/// that starts at y=104 (16 dp below the bar). The action row scrolls with the
/// article instead of being pinned to the viewport height.
class LearningMaterialScreen extends StatelessWidget {
  const LearningMaterialScreen({super.key, required this.variant});

  final LearningMaterialVariant variant;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _LearningAppBar(),
            Expanded(
              child: LayoutBuilder(
                builder: (context, bounds) {
                  final margin = bounds.maxWidth < 600 ? 16.0 : 24.0;
                  return SingleChildScrollView(
                    key: const ValueKey('article-scroll'),
                    padding: EdgeInsets.fromLTRB(margin, 16, margin, 24),
                    child: Center(
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 640),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            _ArticleHeader(variant: variant),
                            const SizedBox(height: 16),
                            variant.heading,
                            const SizedBox(height: 12),
                            Text(
                              variant.intro,
                              style: theme.textTheme.bodyLarge,
                            ),
                            const SizedBox(height: 20),
                            variant.diagram,
                            const SizedBox(height: 24),
                            if (variant.aspectTitle case final title?) ...[
                              Semantics(
                                header: true,
                                child: Text(
                                  title,
                                  style: theme.textTheme.titleLarge,
                                ),
                              ),
                              const SizedBox(height: 12),
                            ],
                            Text(
                              variant.body,
                              style: theme.textTheme.bodyLarge,
                            ),
                            const SizedBox(height: 24),
                            _Hint(variant: variant),
                            const SizedBox(height: 16),
                            _Actions(variant: variant),
                            const SizedBox(height: 8),
                          ],
                        ),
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

enum LearningMaterialVariant {
  readingIpv4,
  privatePublicIp;

  String get topBarTitle => 'Alamat IP';
  String get stepLabel =>
      this == readingIpv4 ? 'Materi 2 dari 3' : 'Materi terakhir';
  double get progress => this == readingIpv4 ? .6 : .8;
  String get progressLabel => this == readingIpv4 ? '60%' : '80%';

  Widget get heading => Text(
    this == readingIpv4 ? 'Membaca alamat IPv4' : 'IP privat dan publik',
    style: const TextStyle(
      fontFamily: 'Figtree',
      fontSize: 28,
      height: 36 / 28,
      fontWeight: FontWeight.w700,
      color: Color(0xFF17211C),
    ),
  );

  String get intro => this == readingIpv4
      ? 'Alamat IPv4 terdiri dari empat kelompok angka yang dipisahkan oleh '
            'titik. Setiap kelompok disebut oktet.'
      : 'Di rumah, router memberi alamat IP privat ke setiap perangkat. '
            'Alamat ini hanya dipakai di jaringan lokal.';

  Widget get diagram => this == readingIpv4
      ? const Ipv4OctetsDiagram()
      : const LocalNetworkDiagram();

  String? get aspectTitle => this == readingIpv4
      ? 'Berapa nilai satu oktet?'
      : 'Kapan IP publik dipakai?';

  String get body => this == readingIpv4
      ? 'Setiap oktet bernilai 0 sampai 255. Pada contoh di atas, tiga oktet '
            'pertama menunjukkan jaringan. Oktet terakhir, 10, menandai '
            'perangkat.'
      : 'Saat kamu membuka situs web, router biasanya menerjemahkan alamat '
            'privat perangkatmu ke alamat IP publik agar balasan bisa '
            'diterima.';

  String get hint => this == readingIpv4
      ? 'Selesaikan Uji Pemahaman untuk membuka kuis.'
      : 'Kuis terbuka setelah Uji Pemahaman selesai.';
}

class _LearningAppBar extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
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
                child: Text('Alamat IP', style: theme.textTheme.titleLarge),
              ),
            ),
            Semantics(
              label: 'Simpan',
              button: true,
              enabled: false,
              child: SizedBox.square(
                dimension: 48,
                child: Center(
                  child: Icon(Icons.bookmark_outline, color: colors.primary),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ArticleHeader extends StatelessWidget {
  const _ArticleHeader({required this.variant});

  final LearningMaterialVariant variant;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final c = theme.colorScheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Wrap(
          alignment: WrapAlignment.spaceBetween,
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: 12,
          runSpacing: 4,
          children: [
            Text(
              variant.stepLabel,
              style: theme.textTheme.labelLarge?.copyWith(color: c.primary),
            ),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.schedule, size: 20, color: c.primary),
                const SizedBox(width: 6),
                Text(
                  '5 menit baca',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: c.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ],
        ),
        const SizedBox(height: 14),
        Row(
          children: [
            Expanded(
              child: RoadmapProgressBar(
                value: variant.progress,
                semanticsLabel: 'Progres materi',
              ),
            ),
            const SizedBox(width: 10),
            Text(
              variant.progressLabel,
              style: theme.textTheme.labelLarge?.copyWith(color: c.primary),
            ),
          ],
        ),
      ],
    );
  }
}

class _Hint extends StatelessWidget {
  const _Hint({required this.variant});

  final LearningMaterialVariant variant;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final c = theme.colorScheme;
    final warning = theme.extension<LakuSemanticColors>()!;
    final last = variant == LearningMaterialVariant.privatePublicIp;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(
          last ? Icons.info_outline : Icons.lock_outline,
          size: last ? 24 : 20,
          color: last ? warning.success : c.primary,
        ),
        const SizedBox(width: 6),
        Expanded(
          child: Text(
            variant.hint,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: last ? warning.success : c.onSurfaceVariant,
            ),
          ),
        ),
      ],
    );
  }
}

class _Actions extends StatelessWidget {
  const _Actions({required this.variant});

  final LearningMaterialVariant variant;

  @override
  Widget build(BuildContext context) {
    final last = variant == LearningMaterialVariant.privatePublicIp;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Expanded(
              child: PreviewButton(
                label: 'Sebelumnya',
                variant: PreviewButtonVariant.outlined,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: PreviewButton(
                label: 'Berikutnya',
                variant: PreviewButtonVariant.tonal,
                disabled: last,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        PreviewButton(
          label: last ? 'Mulai Uji Pemahaman' : 'Mulai Kuis',
          variant: PreviewButtonVariant.filled,
          disabled: !last,
        ),
        if (last) ...[
          const SizedBox(height: 8),
          const PreviewButton(
            label: 'Tandai Selesai',
            variant: PreviewButtonVariant.outlined,
          ),
        ],
      ],
    );
  }
}
