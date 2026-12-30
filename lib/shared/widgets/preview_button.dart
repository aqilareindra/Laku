import 'package:flutter/material.dart';

import '../../core/theme/laku_colors.dart';
import '../../core/theme/laku_dimensions.dart';

enum PreviewButtonVariant {
  /// Frame 5267 / 3852 / 3858 primary action: green fill, white label.
  filled,

  /// Frame 3861 "Berikutnya": mint container, dark label.
  tonal,

  /// Frame 3861 "Sebelumnya" and disabled 5265.
  outlined,
}

/// Static product action used by Phase 1A previews.
///
/// Phase 1A keeps product actions inert: the control is never focusable or
/// tappable, and semantics report it as a disabled button. [disabled] and
/// [variant] only reproduce the visual state verified in FigCraft, so frame
/// 5267 keeps its active look while the product action stays inert.
class PreviewButton extends StatelessWidget {
  const PreviewButton({
    super.key,
    required this.label,
    this.variant = PreviewButtonVariant.filled,
    this.disabled = false,
    this.expanded = true,
    this.minWidth = 0,
    this.horizontalPadding = LakuSpacing.s24,
  });

  final String label;
  final PreviewButtonVariant variant;
  final bool disabled;
  final bool expanded;
  final double minWidth;
  final double horizontalPadding;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final semantic = theme.extension<LakuSemanticColors>()!;
    late final Color background;
    late final Color foreground;
    BorderSide? side;
    switch (variant) {
      case PreviewButtonVariant.filled:
        background = disabled ? colors.surfaceContainerHigh : colors.primary;
        foreground = disabled ? semantic.disabled : colors.onPrimary;
      case PreviewButtonVariant.tonal:
        background = disabled
            ? colors.surfaceContainerHigh
            : colors.primaryContainer;
        foreground = disabled ? semantic.disabled : colors.onPrimaryContainer;
      case PreviewButtonVariant.outlined:
        background = disabled ? colors.surfaceContainerHigh : colors.surface;
        foreground = disabled ? semantic.disabled : colors.primary;
        side = BorderSide(
          color: disabled ? colors.outlineVariant : colors.outline,
          width: LakuBorderWidth.b1,
        );
    }
    final style = ButtonStyle(
      minimumSize: const WidgetStatePropertyAll(Size(0, LakuTouchSize.t48)),
      padding: WidgetStatePropertyAll(
        EdgeInsets.symmetric(horizontal: horizontalPadding),
      ),
      shape: const WidgetStatePropertyAll(StadiumBorder()),
      overlayColor: const WidgetStatePropertyAll(LakuColors.transparent),
      side: WidgetStatePropertyAll(side),
      backgroundColor: WidgetStatePropertyAll(background),
      foregroundColor: WidgetStatePropertyAll(foreground),
      textStyle: WidgetStatePropertyAll(theme.textTheme.labelLarge),
      tapTargetSize: MaterialTapTargetSize.padded,
    );
    final child = Text(
      label,
      textAlign: TextAlign.center,
      style: theme.textTheme.labelLarge?.copyWith(color: foreground),
    );
    final Widget button = switch (variant) {
      PreviewButtonVariant.filled => FilledButton(
        onPressed: null,
        style: style,
        child: child,
      ),
      PreviewButtonVariant.tonal => FilledButton.tonal(
        onPressed: null,
        style: style,
        child: child,
      ),
      PreviewButtonVariant.outlined => OutlinedButton(
        onPressed: null,
        style: style,
        child: child,
      ),
    };
    return Semantics(
      container: true,
      excludeSemantics: true,
      button: true,
      enabled: false,
      label: label,
      child: ExcludeFocus(
        child: ConstrainedBox(
          constraints: BoxConstraints(minWidth: minWidth),
          child: SizedBox(
            width: expanded ? double.infinity : null,
            child: button,
          ),
        ),
      ),
    );
  }
}
