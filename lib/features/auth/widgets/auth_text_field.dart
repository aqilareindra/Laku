import 'package:flutter/material.dart';

import '../../../core/theme/laku_colors.dart';
import '../../../core/theme/laku_dimensions.dart';

part 'auth_field_frame.dart';

enum AuthFieldFeedback { none, error, success }

class AuthTextField extends StatefulWidget {
  const AuthTextField({
    super.key,
    required this.label,
    required this.hintText,
    this.controller,
    this.focusNode,
    this.enabled = true,
    this.helperText,
    this.helperInset = 0,
    this.feedback = AuthFieldFeedback.none,
    this.suffixIcon,
    this.suffixSemanticLabel,
    this.autofocus = false,
    this.keyboardType,
    this.obscureText = false,
  });

  final String label;
  final String hintText;
  final TextEditingController? controller;
  final FocusNode? focusNode;
  final bool enabled;
  final String? helperText;
  final double helperInset;
  final AuthFieldFeedback feedback;
  final IconData? suffixIcon;
  final String? suffixSemanticLabel;
  final bool autofocus;
  final TextInputType? keyboardType;
  final bool obscureText;

  @override
  State<AuthTextField> createState() => _AuthTextFieldState();
}

class _AuthTextFieldState extends State<AuthTextField> {
  late FocusNode _focusNode;
  late bool _ownsFocusNode;

  @override
  void initState() {
    super.initState();
    _setFocusNode(widget.focusNode);
    _focusNode.addListener(_handleFocusChange);
  }

  @override
  void didUpdateWidget(AuthTextField oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.focusNode != widget.focusNode) {
      _focusNode.removeListener(_handleFocusChange);
      if (_ownsFocusNode) _focusNode.dispose();
      _setFocusNode(widget.focusNode);
      _focusNode.addListener(_handleFocusChange);
    }
  }

  void _setFocusNode(FocusNode? focusNode) {
    _ownsFocusNode = focusNode == null;
    _focusNode = focusNode ?? FocusNode();
  }

  void _handleFocusChange() => setState(() {});

  @override
  void dispose() {
    _focusNode.removeListener(_handleFocusChange);
    if (_ownsFocusNode) _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final field = widget;
    return _AuthFieldFrame(
      label: field.label,
      hintText: field.hintText,
      controller: field.controller,
      focusNode: _focusNode,
      helperText: field.helperText,
      helperInset: field.helperInset,
      feedback: field.feedback,
      enabled: field.enabled,
      autofocus: field.autofocus,
      keyboardType: field.keyboardType,
      obscureText: field.obscureText,
      focused: _focusNode.hasFocus,
      suffixIcon: field.suffixIcon,
      suffixSemanticLabel: field.suffixSemanticLabel,
    );
  }
}
