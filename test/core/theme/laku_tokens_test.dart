import 'package:flutter/painting.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:laku/core/theme/laku_dimensions.dart';
import 'package:laku/core/theme/laku_elevation.dart';

void main() {
  test('spacing includes the Learning Card padding', () {
    expect(
      [
        LakuSpacing.s0,
        LakuSpacing.s4,
        LakuSpacing.s8,
        LakuSpacing.s12,
        LakuSpacing.s16,
        LakuSpacing.s20,
        LakuSpacing.s24,
        LakuSpacing.s32,
        LakuSpacing.s40,
        LakuSpacing.s48,
        LakuSpacing.s64,
        LakuSpacing.s80,
        LakuSpacing.s96,
      ],
      [0, 4, 8, 12, 16, 20, 24, 32, 40, 48, 64, 80, 96],
    );
  });

  test(
    'shape and control sizes match the scale, including optional tokens',
    () {
      expect(
        [
          LakuRadius.r0,
          LakuRadius.r4,
          LakuRadius.r8,
          LakuRadius.r12,
          LakuRadius.r16,
          LakuRadius.r20,
          LakuRadius.r24,
          LakuRadius.r28,
          LakuRadius.r32,
          LakuRadius.r999,
        ],
        [0, 4, 8, 12, 16, 20, 24, 28, 32, 999],
      );
      expect(
        [
          LakuIconSize.i16,
          LakuIconSize.i20,
          LakuIconSize.i24,
          LakuIconSize.i32,
          LakuIconSize.i40,
          LakuIconSize.i48,
        ],
        [16, 20, 24, 32, 40, 48],
      );
      expect([LakuTouchSize.t48, LakuTouchSize.t56], [48, 56]);
      expect(
        [
          LakuBorderWidth.b1,
          LakuBorderWidth.b2,
          LakuBorderWidth.b3,
          LakuBorderWidth.b4,
        ],
        [1, 2, 3, 4],
      );
    },
  );

  test('elevation levels map to dp and two ordered shadow layers', () {
    expect(LakuElevation.values.map((level) => level.dp), [0, 1, 3, 6, 8, 12]);
    expect(LakuElevation.level0.shadows, isEmpty);
    for (final (level, y, blur) in [
      (LakuElevation.level1, 1.0, 2.0),
      (LakuElevation.level2, 2.0, 4.0),
      (LakuElevation.level3, 4.0, 7.0),
      (LakuElevation.level4, 6.0, 9.0),
      (LakuElevation.level5, 8.0, 13.0),
    ]) {
      expect(level.shadows, [
        BoxShadow(
          color: const Color(0x1F000000),
          offset: Offset(0, y),
          blurRadius: blur,
          spreadRadius: 0,
        ),
        const BoxShadow(
          color: Color(0x14000000),
          offset: Offset(0, 2),
          blurRadius: 4,
          spreadRadius: 0,
        ),
      ], reason: level.name);
    }
  });
}
