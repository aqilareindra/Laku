import 'package:flutter/material.dart';

import '../../../core/theme/laku_colors.dart';
import '../../../shared/widgets/preview_button.dart';
import '../widgets/roadmap_connectors.dart';
import 'roadmap_screen.dart';

class NodeDetailScreen extends StatelessWidget {
  const NodeDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final media = MediaQuery.of(context);
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: Stack(
        fit: StackFit.expand,
        children: [
          ExcludeSemantics(
            child: ExcludeFocus(
              child: IgnorePointer(
                child: MediaQuery(
                  data: media.copyWith(
                    padding: media.viewPadding,
                    viewInsets: EdgeInsets.zero,
                  ),
                  child: const RoadmapScreen(),
                ),
              ),
            ),
          ),
          const ColoredBox(color: Color(0x7A002116)),
          SafeArea(
            bottom: false,
            minimum: const EdgeInsets.only(top: 16),
            child: LayoutBuilder(
              builder: (context, bounds) => Align(
                alignment: Alignment.bottomCenter,
                child: Material(
                  key: const ValueKey('node-panel'),
                  color: Theme.of(context).colorScheme.surface,
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(28),
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: SizedBox(
                    width: bounds.maxWidth.clamp(0.0, 600.0),
                    height: (544 + media.viewPadding.bottom).clamp(
                      0.0,
                      bounds.maxHeight,
                    ),
                    child: SafeArea(
                      top: false,
                      maintainBottomViewPadding: true,
                      child: const _NodePanel(),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _NodePanel extends StatelessWidget {
  const _NodePanel();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final c = theme.colorScheme;
    final t = theme.textTheme;
    final s = theme.extension<LakuSemanticColors>()!;
    Widget iconLabel(
      IconData icon,
      String label, {
      TextStyle? style,
      Color? color,
    }) => Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 20, color: color ?? c.primary),
        const SizedBox(width: 6),
        Flexible(child: Text(label, style: style)),
      ],
    );
    return Column(
      children: [
        const SizedBox(height: 12),
        Container(
          width: 36,
          height: 4,
          decoration: BoxDecoration(
            color: c.outline,
            borderRadius: BorderRadius.circular(2),
          ),
        ),
        const SizedBox(height: 12),
        Padding(
          padding: const EdgeInsets.fromLTRB(24, 0, 16, 0),
          child: Row(
            children: [
              Flexible(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: s.infoSoft,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 6,
                    ),
                    child: iconLabel(
                      Icons.play_circle_outline,
                      'Sedang dipelajari',
                      style: t.labelLarge?.copyWith(color: s.info),
                      color: s.info,
                    ),
                  ),
                ),
              ),
              const Spacer(),
              IconButton(
                onPressed: null,
                disabledColor: c.primary,
                tooltip: 'Tutup',
                icon: const Icon(Icons.close),
              ),
            ],
          ),
        ),
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(24, 4, 24, 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Semantics(
                  header: true,
                  child: Text('Alamat IP', style: t.headlineLarge),
                ),
                const SizedBox(height: 8),
                Text(
                  'Alamat IP membantu perangkat mengirim dan menerima data di jaringan.',
                  style: t.bodyLarge?.copyWith(color: c.onSurfaceVariant),
                ),
                const SizedBox(height: 20),
                Wrap(
                  spacing: 22,
                  runSpacing: 8,
                  children: [
                    for (final (icon, label) in [
                      (Icons.schedule, '15 menit'),
                      (Icons.menu_book_outlined, '3 materi'),
                      (Icons.quiz_outlined, 'Kuis 20 soal'),
                    ])
                      iconLabel(
                        icon,
                        label,
                        style: t.labelLarge?.copyWith(
                          color: c.onSurfaceVariant,
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 20),
                Divider(height: 1, color: c.outlineVariant),
                const SizedBox(height: 19),
                Text('Tujuan belajar', style: t.titleMedium),
                for (final goal in [
                  'Membaca empat oktet pada alamat IPv4.',
                  'Membedakan alamat IP privat dan publik.',
                ]) ...[
                  const SizedBox(height: 12),
                  iconLabel(
                    Icons.check_circle_outline,
                    goal,
                    style: t.bodyMedium,
                  ),
                ],
                const SizedBox(height: 24),
                Wrap(
                  spacing: 24,
                  runSpacing: 8,
                  children: [
                    Text('Prasyarat', style: t.labelLarge),
                    iconLabel(
                      Icons.check_circle_outline,
                      'Perangkat jaringan',
                      style: t.bodyMedium?.copyWith(color: s.success),
                      color: s.success,
                    ),
                  ],
                ),
                const SizedBox(height: 28),
                Wrap(
                  alignment: WrapAlignment.spaceBetween,
                  spacing: 12,
                  runSpacing: 4,
                  children: [
                    Text('Progres materi', style: t.labelLarge),
                    Text(
                      '1 dari 3 selesai',
                      style: t.labelLarge?.copyWith(color: c.primary),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                const RoadmapProgressBar(
                  value: 1 / 3,
                  semanticsLabel: 'Progres materi',
                ),
                const SizedBox(height: 24),
                const PreviewButton(label: 'Lanjut belajar'),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
