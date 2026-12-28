import 'package:flutter/painting.dart';

/// Use [shadows] without a second Material shadow on the same surface.
enum LakuElevation {
  level0(0, []),
  level1(1, [
    BoxShadow(color: _keyColor, offset: Offset(0, 1), blurRadius: 2),
    _ambient,
  ]),
  level2(3, [
    BoxShadow(color: _keyColor, offset: Offset(0, 2), blurRadius: 4),
    _ambient,
  ]),
  level3(6, [
    BoxShadow(color: _keyColor, offset: Offset(0, 4), blurRadius: 7),
    _ambient,
  ]),
  level4(8, [
    BoxShadow(color: _keyColor, offset: Offset(0, 6), blurRadius: 9),
    _ambient,
  ]),
  level5(12, [
    BoxShadow(color: _keyColor, offset: Offset(0, 8), blurRadius: 13),
    _ambient,
  ]);

  const LakuElevation(this.dp, this.shadows);

  final double dp;
  final List<BoxShadow> shadows;
}

const _keyColor = Color(0x1F000000);
const _ambient = BoxShadow(
  color: Color(0x14000000),
  offset: Offset(0, 2),
  blurRadius: 4,
);
