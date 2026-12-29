import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../../core/theme/laku_theme.dart';
import 'preview_gallery_screen.dart';
import 'preview_registry.dart';

class PreviewGalleryApp extends StatelessWidget {
  const PreviewGalleryApp({super.key, this.enabled = true});

  final bool enabled;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Galeri pratinjau',
      debugShowCheckedModeBanner: false,
      theme: LakuTheme.light,
      themeMode: ThemeMode.light,
      home: kDebugMode && enabled
          ? PreviewGalleryScreen(registry: createPreviewRegistry())
          : const Scaffold(
              body: SafeArea(
                child: Center(
                  child: Text('Pratinjau hanya tersedia dalam mode debug.'),
                ),
              ),
            ),
    );
  }
}
