import 'package:flutter/material.dart';

import 'laku_colors.dart';
import 'laku_text_theme.dart';

abstract final class LakuTheme {
  static final light = ThemeData(
    useMaterial3: true,
    colorScheme: LakuColors.lightScheme,
    scaffoldBackgroundColor: LakuColors.background,
    textTheme: LakuTextTheme.base,
    primaryTextTheme: LakuTextTheme.base,
    extensions: const [LakuSemanticColors.light],
  );
}
