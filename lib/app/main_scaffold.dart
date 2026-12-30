import 'package:flutter/material.dart';

import '../core/theme/laku_dimensions.dart';

enum MainDestination {
  home('Beranda', Icons.home_outlined),
  roadmap('Roadmap', Icons.account_tree_outlined),
  forum('Forum', Icons.forum_outlined),
  project('Proyek', Icons.folder_outlined),
  profile('Profil', Icons.person_outline);

  const MainDestination(this.label, this.icon);
  final String label;
  final IconData icon;
}

class MainScaffold extends StatelessWidget {
  const MainScaffold({
    super.key,
    required this.destination,
    required this.header,
    required this.content,
    this.floatingActionButton,
    this.boundedContent = false,
  });

  final MainDestination destination;
  final Widget header;
  final Widget content;
  final Widget? floatingActionButton;

  /// Opt-in mode for a non-scrolling header above a content that manages its
  /// own viewport (frame 3855 map and 3861/3864 article layouts).
  final bool boundedContent;

  @override
  Widget build(BuildContext context) {
    final wide = MediaQuery.sizeOf(context).width >= 600;
    final margin = wide ? LakuSpacing.s24 : LakuSpacing.s16;
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final label = theme.textTheme.labelMedium!;
    Icon icon(MainDestination item) =>
        Icon(item.icon, size: LakuIconSize.i24, color: colors.primary);

    return Scaffold(
      bottomNavigationBar: wide
          ? null
          : NavigationBar(
              selectedIndex: destination.index,
              height: LakuSpacing.s80,
              elevation: 0,
              backgroundColor: colors.surfaceContainerLow,
              indicatorColor: colors.primaryContainer,
              indicatorShape: const StadiumBorder(),
              destinations: [
                for (final item in MainDestination.values)
                  // Disabled destinations resolve only the disabled state, even when selected.
                  NavigationBarTheme(
                    data: NavigationBarThemeData(
                      labelTextStyle: WidgetStatePropertyAll(
                        label.copyWith(
                          color: item == destination
                              ? colors.onPrimaryContainer
                              : colors.onSurfaceVariant,
                        ),
                      ),
                    ),
                    child: NavigationDestination(
                      enabled: false,
                      icon: icon(item),
                      label: item.label,
                    ),
                  ),
              ],
            ),
      floatingActionButton: floatingActionButton,
      body: SafeArea(
        bottom: wide,
        child: Row(
          children: [
            if (wide)
              NavigationRail(
                selectedIndex: destination.index,
                backgroundColor: colors.surfaceContainerLow,
                indicatorColor: colors.primaryContainer,
                labelType: NavigationRailLabelType.all,
                scrollable: true,
                destinations: [
                  for (final item in MainDestination.values)
                    NavigationRailDestination(
                      disabled: true,
                      icon: icon(item),
                      label: Text(
                        item.label,
                        style: label.copyWith(
                          color: item == destination
                              ? colors.onPrimaryContainer
                              : colors.onSurfaceVariant,
                        ),
                      ),
                    ),
                ],
              ),
            Expanded(
              child: boundedContent
                  ? Column(
                      children: [
                        header,
                        Expanded(child: content),
                      ],
                    )
                  : SingleChildScrollView(
                      padding: EdgeInsets.fromLTRB(
                        margin,
                        0,
                        margin,
                        floatingActionButton == null
                            ? LakuSpacing.s16
                            : LakuSpacing.s80,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [header, content],
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
