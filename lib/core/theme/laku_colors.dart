import 'package:flutter/material.dart';

abstract final class LakuColors {
  static const background = Color(0xFFF6FBF7);
  static const transparent = Color(0x00000000);

  static const lightScheme = ColorScheme(
    brightness: Brightness.light,
    primary: Color(0xFF006B4D),
    onPrimary: Color(0xFFFFFFFF),
    primaryContainer: Color(0xFFA1F3CD),
    onPrimaryContainer: Color(0xFF003826),
    secondary: Color(0xFF415F68),
    onSecondary: Color(0xFFFFFFFF),
    secondaryContainer: Color(0xFFD1E9EF),
    onSecondaryContainer: Color(0xFF173840),
    tertiary: Color(0xFF585D90),
    onTertiary: Color(0xFFFFFFFF),
    tertiaryContainer: Color(0xFFE1E3FF),
    onTertiaryContainer: Color(0xFF323863),
    error: Color(0xFFB3261E),
    onError: Color(0xFFFFFFFF),
    errorContainer: Color(0xFFFFE4E0),
    onErrorContainer: Color(0xFFB3261E),
    surface: Color(0xFFFFFFFF),
    onSurface: Color(0xFF17211C),
    onSurfaceVariant: Color(0xFF475B52),
    surfaceContainerLow: Color(0xFFEFF5F1),
    surfaceContainerHigh: Color(0xFFE3EBE6),
    surfaceContainerHighest: Color(0xFFD9E4DD),
    outline: Color(0xFF6B7E74),
    outlineVariant: Color(0xFFCBDAD1),
    inverseSurface: Color(0xFF21372E),
    onInverseSurface: Color(0xFFF6FBF7),
    inversePrimary: Color(0xFFA1F3CD),
  );
}

@immutable
class LakuSemanticColors extends ThemeExtension<LakuSemanticColors> {
  const LakuSemanticColors({
    required this.accent,
    required this.onAccent,
    required this.success,
    required this.successSoft,
    required this.warning,
    required this.warningSoft,
    required this.info,
    required this.infoSoft,
    required this.review,
    required this.reviewSoft,
    required this.focus,
    required this.disabled,
  });

  static const light = LakuSemanticColors(
    accent: Color(0xFFFFC65A),
    onAccent: Color(0xFF1F351F),
    success: Color(0xFF246B3F),
    successSoft: Color(0xFFD0F5D8),
    warning: Color(0xFF815100),
    warningSoft: Color(0xFFFFF0CD),
    info: Color(0xFF155799),
    infoSoft: Color(0xFFE0EFFF),
    review: Color(0xFF704395),
    reviewSoft: Color(0xFFF2E6FF),
    focus: Color(0xFF005BAD),
    disabled: Color(0xFF596960),
  );

  final Color accent;
  final Color onAccent;
  final Color success;
  final Color successSoft;
  final Color warning;
  final Color warningSoft;
  final Color info;
  final Color infoSoft;
  final Color review;
  final Color reviewSoft;
  final Color focus;
  final Color disabled;

  @override
  LakuSemanticColors copyWith({
    Color? accent,
    Color? onAccent,
    Color? success,
    Color? successSoft,
    Color? warning,
    Color? warningSoft,
    Color? info,
    Color? infoSoft,
    Color? review,
    Color? reviewSoft,
    Color? focus,
    Color? disabled,
  }) {
    return LakuSemanticColors(
      accent: accent ?? this.accent,
      onAccent: onAccent ?? this.onAccent,
      success: success ?? this.success,
      successSoft: successSoft ?? this.successSoft,
      warning: warning ?? this.warning,
      warningSoft: warningSoft ?? this.warningSoft,
      info: info ?? this.info,
      infoSoft: infoSoft ?? this.infoSoft,
      review: review ?? this.review,
      reviewSoft: reviewSoft ?? this.reviewSoft,
      focus: focus ?? this.focus,
      disabled: disabled ?? this.disabled,
    );
  }

  @override
  LakuSemanticColors lerp(LakuSemanticColors? other, double t) {
    if (other == null) return this;
    return LakuSemanticColors(
      accent: Color.lerp(accent, other.accent, t)!,
      onAccent: Color.lerp(onAccent, other.onAccent, t)!,
      success: Color.lerp(success, other.success, t)!,
      successSoft: Color.lerp(successSoft, other.successSoft, t)!,
      warning: Color.lerp(warning, other.warning, t)!,
      warningSoft: Color.lerp(warningSoft, other.warningSoft, t)!,
      info: Color.lerp(info, other.info, t)!,
      infoSoft: Color.lerp(infoSoft, other.infoSoft, t)!,
      review: Color.lerp(review, other.review, t)!,
      reviewSoft: Color.lerp(reviewSoft, other.reviewSoft, t)!,
      focus: Color.lerp(focus, other.focus, t)!,
      disabled: Color.lerp(disabled, other.disabled, t)!,
    );
  }
}
