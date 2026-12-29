part of 'auth_text_field.dart';

class _AuthFieldFrame extends StatelessWidget {
  const _AuthFieldFrame({
    required this.label,
    required this.hintText,
    required this.controller,
    required this.focusNode,
    required this.enabled,
    required this.autofocus,
    required this.keyboardType,
    required this.obscureText,
    required this.feedback,
    required this.focused,
    required this.helperInset,
    this.helperText,
    this.suffixIcon,
    this.suffixSemanticLabel,
  });

  final String label;
  final String hintText;
  final TextEditingController? controller;
  final FocusNode focusNode;
  final bool enabled;
  final bool autofocus;
  final TextInputType? keyboardType;
  final bool obscureText;
  final AuthFieldFeedback feedback;
  final bool focused;
  final String? helperText;
  final double helperInset;
  final IconData? suffixIcon;
  final String? suffixSemanticLabel;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final semantic = theme.extension<LakuSemanticColors>()!;
    final error = enabled && feedback == AuthFieldFeedback.error;
    final success = enabled && feedback == AuthFieldFeedback.success;
    final borderColor = !enabled
        ? theme.colorScheme.outlineVariant
        : error
        ? theme.colorScheme.error
        : success
        ? semantic.success
        : focused
        ? semantic.focus
        : theme.colorScheme.outline;
    final labelColor = !enabled
        ? semantic.disabled
        : error
        ? theme.colorScheme.error
        : success
        ? semantic.success
        : focused
        ? semantic.focus
        : theme.colorScheme.onSurfaceVariant;
    final valueColor = !enabled
        ? semantic.disabled
        : theme.colorScheme.onSurface;
    final helperColor = error
        ? theme.colorScheme.error
        : success
        ? semantic.success
        : theme.colorScheme.onSurfaceVariant;
    final borderWidth = !enabled || (!focused && !error && !success)
        ? LakuBorderWidth.b1
        : LakuBorderWidth.b2;
    final hintColor = !enabled
        ? semantic.disabled
        : theme.colorScheme.onSurfaceVariant;
    final scaler = MediaQuery.textScalerOf(context);
    final labelStyle = theme.textTheme.labelMedium!;
    final valueStyle = theme.textTheme.bodyLarge!;
    final valueHeight =
        scaler.scale(valueStyle.fontSize!) * (valueStyle.height ?? 1);
    // The 44 dp reference text block has equal insets in the 64 dp container.
    const referenceHeight = 64.0;
    const verticalInset = (referenceHeight - 44) / 2;
    final textDirection = Directionality.of(context);
    final suffixSpace = suffixIcon == null ? 0.0 : LakuSpacing.s32;

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        LayoutBuilder(
          builder: (context, constraints) {
            final labelPainter =
                TextPainter(
                  text: TextSpan(text: label, style: labelStyle),
                  textDirection: textDirection,
                  textScaler: scaler,
                )..layout(
                  maxWidth:
                      constraints.maxWidth - LakuSpacing.s32 - suffixSpace,
                );
            final valueTop =
                verticalInset + labelPainter.height + LakuSpacing.s4;
            labelPainter.dispose();
            final tapPaddingTop =
                (LakuTouchSize.t48 - valueHeight - verticalInset).clamp(
                  0.0,
                  valueTop,
                );

            return DecoratedBox(
              decoration: BoxDecoration(
                color: enabled
                    ? theme.colorScheme.surface
                    : theme.colorScheme.surfaceContainerHigh,
                border: Border.all(color: borderColor, width: borderWidth),
                borderRadius: BorderRadius.circular(LakuRadius.r12),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: LakuSpacing.s16,
                ),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(minHeight: referenceHeight),
                  child: Stack(
                    clipBehavior: Clip.none,
                    children: [
                      Padding(
                        padding: EdgeInsets.only(
                          top: valueTop - tapPaddingTop,
                          right: suffixSpace,
                        ),
                        child: Semantics(
                          label: label,
                          child: TextField(
                            controller: controller,
                            focusNode: focusNode,
                            enabled: enabled,
                            autofocus: autofocus,
                            keyboardType: keyboardType,
                            obscureText: obscureText,
                            style: valueStyle.copyWith(color: valueColor),
                            textAlignVertical: TextAlignVertical.top,
                            decoration: InputDecoration(
                              isCollapsed: true,
                              border: InputBorder.none,
                              contentPadding: EdgeInsets.only(
                                top: tapPaddingTop,
                                bottom: verticalInset,
                              ),
                              // Wrap the hint independently of the single-line input.
                              hint: Text(
                                hintText,
                                style: valueStyle.copyWith(color: hintColor),
                              ),
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                        top: verticalInset,
                        left: 0,
                        right: suffixSpace,
                        child: Text(
                          label,
                          style: labelStyle.copyWith(color: labelColor),
                        ),
                      ),
                      if (suffixIcon case final icon?)
                        Positioned(
                          top: 0,
                          bottom: 0,
                          right: -LakuSpacing.s12,
                          width: LakuTouchSize.t48,
                          child: Align(
                            child: SizedBox.square(
                              dimension: LakuTouchSize.t48,
                              child: Center(
                                child: Semantics(
                                  label: suffixSemanticLabel,
                                  child: Icon(
                                    icon,
                                    size: LakuIconSize.i24,
                                    color: enabled
                                        ? theme.colorScheme.primary
                                        : semantic.disabled,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
        const SizedBox(height: LakuSpacing.s4),
        Padding(
          padding: EdgeInsets.only(left: helperInset),
          child: Text(
            helperText ?? ' ',
            style: theme.textTheme.bodySmall?.copyWith(color: helperColor),
          ),
        ),
        const SizedBox(height: LakuSpacing.s4),
      ],
    );
  }
}
