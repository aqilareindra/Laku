import 'package:flutter/material.dart';

import 'auth_text_field.dart';

class AuthPasswordField extends StatelessWidget {
  const AuthPasswordField({
    super.key,
    required this.label,
    required this.hintText,
    this.controller,
    this.focusNode,
    this.enabled = true,
    this.helperText,
    this.helperInset = 0,
    this.feedback = AuthFieldFeedback.none,
    this.visible = false,
  });

  final String label;
  final String hintText;
  final TextEditingController? controller;
  final FocusNode? focusNode;
  final bool enabled;
  final String? helperText;
  final double helperInset;
  final AuthFieldFeedback feedback;
  final bool visible;

  @override
  Widget build(BuildContext context) {
    return AuthTextField(
      label: label,
      hintText: hintText,
      controller: controller,
      focusNode: focusNode,
      enabled: enabled,
      helperText: helperText,
      helperInset: helperInset,
      feedback: feedback,
      suffixIcon: visible ? Icons.visibility : Icons.visibility_off,
      suffixSemanticLabel: visible
          ? 'Kata sandi terlihat'
          : 'Kata sandi tersembunyi',
      keyboardType: TextInputType.visiblePassword,
      obscureText: !visible,
    );
  }
}
