import 'package:flutter/material.dart';

abstract final class LakuTextTheme {
  static final base = TextTheme(
    displayLarge: _style(57, 64, FontWeight.w700, -1),
    displayMedium: _style(45, 52, FontWeight.w700, -0.8),
    displaySmall: _style(36, 44, FontWeight.w700, -0.5),
    headlineLarge: _style(32, 40, FontWeight.w700, -0.4),
    headlineMedium: _style(28, 36, FontWeight.w700, -0.3),
    headlineSmall: _style(24, 32, FontWeight.w700, -0.2),
    titleLarge: _style(22, 28, FontWeight.w700, 0),
    titleMedium: _style(16, 24, FontWeight.w600, 0.15),
    titleSmall: _style(14, 20, FontWeight.w600, 0.1),
    bodyLarge: _style(16, 24, FontWeight.w400, 0.3),
    bodyMedium: _style(14, 20, FontWeight.w400, 0.2),
    bodySmall: _style(12, 16, FontWeight.w400, 0.3),
    labelLarge: _style(14, 20, FontWeight.w600, 0.1),
    labelMedium: _style(12, 16, FontWeight.w600, 0.5),
    labelSmall: _style(11, 16, FontWeight.w600, 0.5),
  );

  static TextStyle _style(
    double size,
    double lineHeight,
    FontWeight weight,
    double spacing,
  ) {
    return TextStyle(
      fontFamily: 'Figtree',
      fontSize: size,
      height: lineHeight / size,
      fontWeight: weight,
      letterSpacing: spacing,
    );
  }
}
