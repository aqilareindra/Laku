import 'package:flutter/material.dart';

import '../../../shared/widgets/preview_button.dart';

class QuizNavigationButtons extends StatelessWidget {
  const QuizNavigationButtons({super.key});

  @override
  Widget build(BuildContext context) {
    const previous = PreviewButton(
      label: 'Sebelumnya',
      horizontalPadding: 12,
      variant: PreviewButtonVariant.outlined,
    );
    const next = PreviewButton(
      label: 'Berikutnya',
      horizontalPadding: 12,
      variant: PreviewButtonVariant.tonal,
    );
    return LayoutBuilder(
      builder: (context, bounds) {
        if (bounds.maxWidth <
            16 + 2 * (24 + MediaQuery.textScalerOf(context).scale(88))) {
          return const Column(children: [previous, SizedBox(height: 8), next]);
        }
        return const Row(
          children: [
            Expanded(child: previous),
            SizedBox(width: 16),
            Expanded(child: next),
          ],
        );
      },
    );
  }
}

class QuizPreviewLayout extends StatelessWidget {
  const QuizPreviewLayout({
    super.key,
    required this.title,
    required this.content,
    required this.actions,
    this.pinActions = false,
    this.topPadding = 16,
  });

  final String title;
  final List<Widget> content;
  final List<Widget> actions;
  final bool pinActions;
  final double topPadding;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final scale = MediaQuery.textScalerOf(context).scale(22) / 22;
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        toolbarHeight: scale > 1.3 ? 104 : 64,
        leadingWidth: 56,
        leading: Padding(
          padding: const EdgeInsets.only(left: 8),
          child: Semantics(
            label: 'Kembali',
            button: true,
            enabled: false,
            excludeSemantics: true,
            child: Icon(Icons.arrow_back, color: colors.primary),
          ),
        ),
        titleSpacing: 8,
        title: Text(
          title,
          maxLines: 2,
          softWrap: true,
          style: theme.textTheme.titleLarge,
        ),
        backgroundColor: theme.scaffoldBackgroundColor,
        surfaceTintColor: Colors.transparent,
      ),
      body: SafeArea(
        top: false,
        child: LayoutBuilder(
          builder: (context, bounds) {
            final gutter = bounds.maxWidth < 600 ? 16.0 : 24.0;
            final pinned =
                pinActions && bounds.maxHeight >= 650 && scale <= 1.3;
            final footer = Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: actions,
            );
            final scroll = SingleChildScrollView(
              padding: EdgeInsets.fromLTRB(
                gutter,
                topPadding,
                gutter,
                pinned ? 8 : 16,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  ...content,
                  if (!pinned) ...[const SizedBox(height: 24), footer],
                ],
              ),
            );
            if (!pinned) return scroll;
            return Column(
              children: [
                Expanded(child: scroll),
                Padding(
                  padding: EdgeInsets.fromLTRB(gutter, 8, gutter, 16),
                  child: footer,
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
