import 'package:flutter/material.dart';

import '../../../app/main_scaffold.dart';
import '../../../core/theme/laku_colors.dart';
import '../widgets/roadmap_layout.dart';
import '../widgets/roadmap_node.dart';
import '../widgets/roadmap_connectors.dart';

class RoadmapScreen extends StatelessWidget {
  const RoadmapScreen({super.key});
  @override
  Widget build(BuildContext context) => const MainScaffold(
    destination: MainDestination.roadmap,
    boundedContent: true,
    header: _RoadmapHeader(),
    content: _RoadmapCanvas(),
  );
}

class _RoadmapHeader extends StatelessWidget {
  const _RoadmapHeader();
  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context), c = t.colorScheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 64),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Row(
              children: [
                IconButton(
                  onPressed: null,
                  disabledColor: c.primary,
                  icon: const Icon(Icons.arrow_back, semanticLabel: 'Kembali'),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text('Jaringan', style: t.textTheme.titleLarge),
                ),
                TextButton(
                  onPressed: null,
                  style: TextButton.styleFrom(
                    disabledForegroundColor: c.primary,
                    minimumSize: const Size(122, 48),
                  ),
                  child: const Text('Posisi saya'),
                ),
              ],
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 2, 16, 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      'Modul 3  •  Alamat IP',
                      style: t.textTheme.titleMedium,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    '20%',
                    style: t.textTheme.titleMedium?.copyWith(color: c.primary),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              const RoadmapProgressBar(value: .2),
              const SizedBox(height: 18),
              const RoadmapLegend(),
            ],
          ),
        ),
        Divider(height: 1, thickness: 1, color: c.outlineVariant),
      ],
    );
  }
}

class _RoadmapCanvas extends StatelessWidget {
  const _RoadmapCanvas();
  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context),
        c = t.colorScheme,
        s = t.extension<LakuSemanticColors>()!;
    return LayoutBuilder(
      builder: (_, b) {
        final w = b.maxWidth.clamp(0.0, 480.0);
        final l = RoadmapLayoutCalculator.compute(
          availableWidth: w,
          textScaler: MediaQuery.textScalerOf(context),
        );
        final problemBottom = l.nodes
            .firstWhere((n) => n.data.id == 'pemecahan-masalah')
            .bounds
            .bottom;
        final projectTop = l.nodes
            .firstWhere((n) => n.data.id == 'proyek-akhir-lan')
            .bounds
            .top;
        final badgeTop = (problemBottom + projectTop) / 2 - 16;
        return ClipRect(
          child: SingleChildScrollView(
            key: const ValueKey('roadmap-viewport'),
            primary: false,
            child: Center(
              child: SizedBox(
                width: l.width,
                height: l.height + 28,
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Positioned.fill(
                      child: CustomPaint(
                        painter: RoadmapConnectorsPainter(
                          connectors: l.connectors,
                          primary: c.primary,
                          completed: s.success,
                          locked: c.onSurfaceVariant,
                        ),
                      ),
                    ),
                    for (final n in l.nodes)
                      Positioned.fromRect(
                        rect: n.bounds,
                        child: RoadmapNodeCard(
                          key: ValueKey(n.data.id),
                          node: n.data,
                        ),
                      ),
                    Positioned(
                      left: 0,
                      right: 0,
                      top: badgeTop,
                      height: 32,
                      child: Center(
                        child: Container(
                          constraints: const BoxConstraints(
                            minWidth: 198,
                            minHeight: 32,
                          ),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: s.accent,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.emoji_events_outlined,
                                size: 20,
                                color: c.primary,
                              ),
                              const SizedBox(width: 8),
                              Text(
                                'Tantangan akhir',
                                style: t.textTheme.labelLarge?.copyWith(
                                  color: s.onAccent,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    Positioned(
                      left: 0,
                      right: 0,
                      top: l.height,
                      child: Text(
                        'Akhir jalur Jaringan',
                        textAlign: TextAlign.center,
                        style: t.textTheme.labelMedium?.copyWith(
                          color: c.onSurfaceVariant,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
