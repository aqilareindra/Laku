import 'package:flutter/material.dart';

import '../../../core/theme/laku_colors.dart';
import '../../../core/theme/laku_dimensions.dart';

enum AuthButtonVariant { filled, text }

class AuthButton extends StatelessWidget {
  const AuthButton({
    super.key,
    required this.label,
    required this.variant,
    required this.onPressed,
    this.loading = false,
    this.expanded = true,
    this.horizontalPadding = LakuSpacing.s16,
    this.focusNode,
  });

  final String label;
  final AuthButtonVariant variant;
  final VoidCallback? onPressed;
  final bool loading;
  final bool expanded;
  final double horizontalPadding;
  final FocusNode? focusNode;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final semantic = theme.extension<LakuSemanticColors>()!;
    final enabled = onPressed != null && !loading;
    final textColor = loading
        ? variant == AuthButtonVariant.filled
              ? theme.colorScheme.onPrimary
              : theme.colorScheme.primary
        : !enabled
        ? semantic.disabled
        : variant == AuthButtonVariant.filled
        ? theme.colorScheme.onPrimary
        : theme.colorScheme.primary;
    final textStyle = theme.textTheme.labelLarge?.copyWith(color: textColor);
    final child = loading
        ? SizedBox.square(
            dimension: LakuIconSize.i20,
            child: CircularProgressIndicator(
              strokeWidth: 2,
              valueColor: AlwaysStoppedAnimation<Color>(
                variant == AuthButtonVariant.filled
                    ? theme.colorScheme.onPrimary
                    : theme.colorScheme.primary,
              ),
            ),
          )
        : Text(label, style: textStyle);
    final content = loading
        ? Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              child,
              const SizedBox(width: LakuSpacing.s8),
              Text(label, style: textStyle),
            ],
          )
        : child;
    final style = ButtonStyle(
      minimumSize: const WidgetStatePropertyAll(Size(0, LakuTouchSize.t48)),
      padding: WidgetStatePropertyAll(
        EdgeInsets.symmetric(horizontal: horizontalPadding),
      ),
      shape: const WidgetStatePropertyAll(StadiumBorder()),
      overlayColor: const WidgetStatePropertyAll(LakuColors.transparent),
      side: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.focused)) {
          return BorderSide(color: semantic.focus, width: LakuBorderWidth.b3);
        }
        return BorderSide.none;
      }),
      foregroundColor: WidgetStateProperty.resolveWith((states) {
        if (loading) {
          return variant == AuthButtonVariant.filled
              ? theme.colorScheme.onPrimary
              : theme.colorScheme.primary;
        }
        if (!enabled) return semantic.disabled;
        return variant == AuthButtonVariant.filled
            ? theme.colorScheme.onPrimary
            : theme.colorScheme.primary;
      }),
      backgroundColor: WidgetStateProperty.resolveWith((states) {
        if (loading && variant == AuthButtonVariant.filled) {
          return theme.colorScheme.primary;
        }
        if (variant == AuthButtonVariant.text) {
          return states.contains(WidgetState.pressed)
              ? theme.colorScheme.secondaryContainer
              : LakuColors.transparent;
        }
        if (!enabled) return theme.colorScheme.surfaceContainerHigh;
        return states.contains(WidgetState.pressed)
            ? theme.colorScheme.onPrimaryContainer
            : theme.colorScheme.primary;
      }),
    );
    final button = variant == AuthButtonVariant.filled
        ? FilledButton(
            focusNode: focusNode,
            onPressed: enabled ? onPressed : null,
            style: style,
            child: content,
          )
        : TextButton(
            focusNode: focusNode,
            onPressed: enabled ? onPressed : null,
            style: style,
            child: content,
          );
    return SizedBox(width: expanded ? double.infinity : null, child: button);
  }
}
