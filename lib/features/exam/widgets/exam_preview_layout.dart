import 'package:flutter/material.dart';

/// Static examination chrome. Product navigation is deliberately unavailable.
class ExamPreviewLayout extends StatelessWidget {
  const ExamPreviewLayout({
    super.key,
    required this.title,
    required this.content,
    required this.actions,
    this.header,
    this.footerInset = 16,
    this.close = false,
  });

  final String title;
  final List<Widget> content;
  final List<Widget> actions;
  final Widget? header;
  final double footerInset;
  final bool close;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scale = MediaQuery.textScalerOf(context).scale(22) / 22;
    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, bounds) {
            final gutter = bounds.maxWidth < 600 ? 16.0 : 24.0;
            final pinned = bounds.maxHeight >= 714 && scale <= 1.3;
            final footer = Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: actions,
            );
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Container(
                  constraints: const BoxConstraints(minHeight: 64),
                  padding: const EdgeInsets.only(left: 8, right: 16),
                  child: Row(
                    children: [
                      Semantics(
                        label: close ? 'Keluar dari ujian' : 'Kembali',
                        button: true,
                        enabled: false,
                        excludeSemantics: true,
                        child: SizedBox.square(
                          dimension: 48,
                          child: Icon(
                            close ? Icons.close : Icons.arrow_back,
                            color: theme.colorScheme.primary,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(title, style: theme.textTheme.titleLarge),
                      ),
                    ],
                  ),
                ),
                if (header != null)
                  Padding(
                    padding: EdgeInsets.fromLTRB(gutter, 16, gutter, 3),
                    child: header,
                  ),
                Expanded(
                  child: SingleChildScrollView(
                    padding: EdgeInsets.fromLTRB(gutter, 16, gutter, 16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        ...content,
                        if (!pinned) ...[const SizedBox(height: 24), footer],
                      ],
                    ),
                  ),
                ),
                if (pinned)
                  Padding(
                    padding: EdgeInsets.fromLTRB(
                      gutter,
                      8,
                      gutter,
                      footerInset,
                    ),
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

class ExamTimer extends StatelessWidget {
  const ExamTimer({super.key, required this.time, required this.label});
  final String time;
  final String label;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    return Semantics(
      container: true,
      excludeSemantics: true,
      label: label,
      child: Container(
        constraints: const BoxConstraints(minWidth: 138),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
        decoration: BoxDecoration(
          color: colors.surfaceContainerLow,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.schedule, color: colors.primary, size: 20),
            const SizedBox(width: 8),
            Text(
              time,
              style: theme.textTheme.titleMedium?.copyWith(
                color: colors.primary,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
