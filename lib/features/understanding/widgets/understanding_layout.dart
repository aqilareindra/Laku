import 'package:flutter/material.dart';

import '../../../core/theme/laku_dimensions.dart';

class UnderstandingLayout extends StatelessWidget {
  const UnderstandingLayout({
    super.key,
    required this.title,
    required this.children,
    required this.primary,
    this.secondary,
    this.topGap = LakuSpacing.s16,
  });
  final String title, primary;
  final String? secondary;
  final double topGap;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final margin = MediaQuery.sizeOf(context).width < 600
        ? LakuSpacing.s16
        : LakuSpacing.s24;
    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, bounds) => SingleChildScrollView(
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: bounds.maxHeight),
              child: Padding(
                padding: EdgeInsets.fromLTRB(
                  margin,
                  0,
                  margin,
                  LakuSpacing.s16,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        ConstrainedBox(
                          constraints: const BoxConstraints(
                            minHeight: LakuSpacing.s64,
                          ),
                          child: Row(
                            children: [
                              Semantics(
                                label: 'Kembali',
                                button: true,
                                enabled: false,
                                child: SizedBox.square(
                                  dimension: LakuTouchSize.t48,
                                  child: Align(
                                    alignment: Alignment.centerLeft,
                                    child: Padding(
                                      padding: const EdgeInsets.only(left: 4),
                                      child: Icon(
                                        Icons.arrow_back,
                                        color: theme.colorScheme.primary,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              Expanded(
                                child: Semantics(
                                  header: true,
                                  child: Text(
                                    title,
                                    style: theme.textTheme.titleLarge,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: topGap),
                        ...children,
                        const SizedBox(height: LakuSpacing.s12),
                      ],
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        UnderstandingAction(primary),
                        if (secondary case final label?) ...[
                          const SizedBox(height: 8),
                          UnderstandingAction(label, outlined: true),
                        ],
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class UnderstandingAction extends StatelessWidget {
  const UnderstandingAction(this.label, {super.key, this.outlined = false});
  final String label;
  final bool outlined;
  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final text = Text(label, textAlign: TextAlign.center);
    const size = Size.square(LakuTouchSize.t48);
    return outlined
        ? OutlinedButton(
            onPressed: null,
            style: OutlinedButton.styleFrom(
              minimumSize: size,
              disabledForegroundColor: colors.primary,
              disabledBackgroundColor: colors.surface,
              side: BorderSide(color: colors.outline),
            ),
            child: text,
          )
        : FilledButton(
            onPressed: null,
            style: FilledButton.styleFrom(
              minimumSize: size,
              disabledBackgroundColor: colors.primary,
              disabledForegroundColor: colors.onPrimary,
            ),
            child: text,
          );
  }
}
