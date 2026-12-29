import 'package:flutter/material.dart';

import '../../core/theme/laku_dimensions.dart';
import 'preview_inspector_screen.dart';
import 'preview_registry.dart';

class PreviewGalleryScreen extends StatelessWidget {
  const PreviewGalleryScreen({super.key, required this.registry});

  final PreviewRegistry registry;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final margin = MediaQuery.sizeOf(context).width < 600
        ? LakuSpacing.s16
        : LakuSpacing.s24;
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: EdgeInsets.all(margin),
          children: [
            Semantics(
              header: true,
              child: Text(
                'Galeri pratinjau',
                style: theme.textTheme.headlineMedium,
              ),
            ),
            const SizedBox(height: LakuSpacing.s8),
            const Text('Untuk menutup pratinjau, gunakan Kembali di Android.'),
            for (final category in registry.categories) ...[
              const SizedBox(height: LakuSpacing.s24),
              Semantics(
                header: true,
                child: Text(
                  '${category.name} (${category.id})',
                  style: theme.textTheme.titleMedium?.copyWith(
                    color: theme.colorScheme.primary,
                  ),
                ),
              ),
              for (final entry in category.entries)
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(entry.name),
                  subtitle: Text('ID: ${entry.id}'),
                  trailing: const Icon(
                    Icons.chevron_right,
                    size: LakuIconSize.i24,
                  ),
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) =>
                          PreviewInspectorScreen(builder: entry.builder),
                    ),
                  ),
                ),
            ],
          ],
        ),
      ),
    );
  }
}
