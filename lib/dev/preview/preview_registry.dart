import 'package:flutter/widgets.dart';

import '../../features/auth/views/login_screen.dart';
import 'theme_sample.dart';

typedef PreviewEntry = ({String id, String name, WidgetBuilder builder});

class PreviewCategory {
  PreviewCategory({
    required this.id,
    required this.name,
    required List<PreviewEntry> entries,
  }) : entries = List.unmodifiable(entries);

  final String id;
  final String name;
  final List<PreviewEntry> entries;
}

class PreviewRegistry {
  PreviewRegistry(List<PreviewCategory> categories)
    : categories = List.unmodifiable(categories) {
    final ids = <String>{};
    for (final category in categories) {
      for (final id in [
        category.id,
        for (final entry in category.entries) entry.id,
      ]) {
        if (id.trim().isEmpty || !ids.add(id)) {
          throw ArgumentError.value(
            id,
            'id',
            'Expected a non-empty, unique preview ID',
          );
        }
      }
    }
  }

  final List<PreviewCategory> categories;
}

PreviewRegistry createPreviewRegistry() => PreviewRegistry([
  PreviewCategory(
    id: 'design',
    name: 'Sistem desain',
    entries: [
      (id: 'theme', name: 'Contoh tema', builder: (_) => const ThemeSample()),
    ],
  ),
  PreviewCategory(
    id: 'auth',
    name: 'Autentikasi',
    entries: [(id: '7916', name: 'Login', builder: (_) => const LoginScreen())],
  ),
]);
