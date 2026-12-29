import 'package:flutter/material.dart';

import '../../core/theme/laku_dimensions.dart';

class TopicFilters extends StatelessWidget {
  const TopicFilters(this.filters, {super.key});
  final List<(String, double)> filters;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    return Wrap(
      spacing: LakuSpacing.s8,
      runSpacing: LakuSpacing.s8,
      children: [
        for (final (label, width) in filters)
          Semantics(
            selected: label == 'Semua',
            button: true,
            enabled: false,
            child: Container(
              constraints: BoxConstraints(
                minWidth: width,
                minHeight: LakuTouchSize.t48,
              ),
              padding: const EdgeInsets.symmetric(
                horizontal: 8,
                vertical: LakuSpacing.s8,
              ),
              decoration: BoxDecoration(
                color: label == 'Semua'
                    ? colors.primaryContainer
                    : colors.surface,
                borderRadius: BorderRadius.circular(LakuRadius.r12),
                border: Border.all(
                  color: label == 'Semua' ? colors.primary : colors.outline,
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (label == 'Semua') ...[
                    Icon(
                      Icons.check,
                      color: colors.primary,
                      size: LakuIconSize.i20,
                    ),
                    const SizedBox(width: LakuSpacing.s4),
                  ],
                  Flexible(
                    child: Text(label, style: theme.textTheme.labelLarge),
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }
}
