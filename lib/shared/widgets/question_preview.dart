import 'package:flutter/material.dart';

import '../../core/theme/laku_dimensions.dart';
import 'preview_button.dart';

class QuestionButtonPair extends StatelessWidget {
  const QuestionButtonPair({
    super.key,
    this.first = 'Sebelumnya',
    this.second = 'Berikutnya',
  });

  final String first;
  final String second;

  @override
  Widget build(BuildContext context) {
    final left = PreviewButton(
      label: first,
      horizontalPadding: 12,
      variant: PreviewButtonVariant.outlined,
    );
    final right = PreviewButton(
      label: second,
      horizontalPadding: 12,
      variant: PreviewButtonVariant.tonal,
    );
    return LayoutBuilder(
      builder: (context, bounds) {
        if (bounds.maxWidth <
            16 + 2 * (24 + MediaQuery.textScalerOf(context).scale(88))) {
          return Column(children: [left, const SizedBox(height: 8), right]);
        }
        return Row(
          children: [
            Expanded(child: left),
            const SizedBox(width: 16),
            Expanded(child: right),
          ],
        );
      },
    );
  }
}

class QuestionChoice extends StatelessWidget {
  const QuestionChoice({
    super.key,
    required this.label,
    required this.selected,
    this.unselectedIconColor,
  });
  final String label;
  final bool selected;
  final Color? unselectedIconColor;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Semantics(
      container: true,
      label: label,
      selected: selected,
      enabled: false,
      inMutuallyExclusiveGroup: true,
      checked: selected,
      excludeSemantics: true,
      child: Container(
        constraints: const BoxConstraints(minHeight: 64),
        padding: const EdgeInsets.fromLTRB(8, 6, 16, 6),
        decoration: BoxDecoration(
          color: selected ? colors.primaryContainer : colors.surface,
          borderRadius: BorderRadius.circular(LakuRadius.r12),
          border: Border.all(
            color: selected ? colors.primary : colors.outlineVariant,
            width: selected ? 2 : 1,
          ),
        ),
        child: Row(
          children: [
            SizedBox.square(
              dimension: LakuTouchSize.t48,
              child: Icon(
                selected
                    ? Icons.radio_button_checked
                    : Icons.radio_button_unchecked,
                color: selected
                    ? colors.primary
                    : unselectedIconColor ?? colors.outline,
              ),
            ),
            const SizedBox(width: LakuSpacing.s8),
            Expanded(
              child: Text(
                label,
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: selected
                      ? colors.onPrimaryContainer
                      : colors.onSurface,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
