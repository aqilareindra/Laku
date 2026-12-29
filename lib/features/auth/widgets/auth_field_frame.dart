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
    final inputHeight = valueHeight > LakuTouchSize.t48
        ? valueHeight
        : LakuTouchSize.t48;

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        LayoutBuilder(
          builder: (context, constraints) {
            final labelPainter =
                TextPainter(
                  text: TextSpan(text: label, style: labelStyle),
                  textDirection: Directionality.of(context),
                  textScaler: scaler,
                )..layout(
                  maxWidth:
                      constraints.maxWidth -
                      LakuSpacing.s32 -
                      (suffixIcon == null ? 0 : LakuSpacing.s32),
                );
            final inputTop =
                LakuSpacing.s8 +
                labelPainter.height +
                LakuSpacing.s4 -
                (inputHeight - valueHeight) / 2;
            final fieldTop = inputTop > LakuSpacing.s16
                ? inputTop
                : LakuSpacing.s16;
            final containerHeight = fieldTop + inputHeight > 64
                ? fieldTop + inputHeight
                : 64.0;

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
                child: SizedBox(
                  height: containerHeight,
                  child: Stack(
                    clipBehavior: Clip.none,
                    children: [
                      Positioned(
                        top: LakuSpacing.s8,
                        left: 0,
                        right: suffixIcon == null ? 0 : LakuSpacing.s32,
                        child: Text(
                          label,
                          style: labelStyle.copyWith(color: labelColor),
                        ),
                      ),
                      Positioned(
                        top: fieldTop,
                        height: inputHeight,
                        left: 0,
                        right: suffixIcon == null ? 0 : 33,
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
                            textAlignVertical: TextAlignVertical.center,
                            decoration: InputDecoration.collapsed(
                              hintText: hintText,
                              hintStyle: valueStyle.copyWith(color: hintColor),
                            ),
                          ),
                        ),
                      ),
                      if (suffixIcon case final icon?)
                        Positioned(
                          top: (containerHeight - LakuTouchSize.t48) / 2,
                          right: -LakuSpacing.s12,
                          child: SizedBox(
                            width: LakuTouchSize.t48,
                            height: LakuTouchSize.t48,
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
                    ],
                  ),
                ),
              ),
            );
          },
        ),
        const SizedBox(height: LakuSpacing.s4),
        Text(
          helperText ?? ' ',
          style: theme.textTheme.bodySmall?.copyWith(color: helperColor),
        ),
        const SizedBox(height: LakuSpacing.s4),
      ],
    );
  }
}
