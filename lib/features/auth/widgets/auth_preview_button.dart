import 'package:flutter/material.dart';

import '../../../core/theme/laku_dimensions.dart';
import 'auth_button.dart';

/// Preserves the reference styling without exposing an actionable control.
class AuthPreviewButton extends StatelessWidget {
  const AuthPreviewButton(
    this.label, {
    super.key,
    this.variant = AuthButtonVariant.text,
    this.expanded = false,
    this.minWidth = 0,
    this.horizontalPadding = LakuSpacing.s16,
  });

  final String label;
  final AuthButtonVariant variant;
  final bool expanded;
  final double minWidth;
  final double horizontalPadding;

  @override
  Widget build(BuildContext context) => Semantics(
    container: true,
    excludeSemantics: true,
    button: true,
    enabled: false,
    label: label,
    child: ExcludeFocus(
      child: IgnorePointer(
        child: ConstrainedBox(
          constraints: BoxConstraints(minWidth: minWidth),
          child: AuthButton(
            label: label,
            variant: variant,
            expanded: expanded,
            horizontalPadding: horizontalPadding,
            onPressed: () {},
          ),
        ),
      ),
    ),
  );
}
