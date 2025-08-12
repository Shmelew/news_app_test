import 'dart:ui';

// ignore: implementation_imports
import 'package:flutter/src/material/theme_data.dart';

import '../interface/i_colors.dart';

class LightThemeColors extends IColors {
  LightThemeColors({
    this.background = const Color(0xFFFFFFFF),
    this.mainText = const Color(0xFF000000),
    this.primary = const Color(0xFF2F78FF),
    this.white = const Color(0xFFFFFFFF),
    this.background2 = const Color(0xFFC1C1C1),
    this.mainRed = const Color(0xFFEB5757),
  });

  @override
  final Color background;

  @override
  final Color background2;

  @override
  final Color mainRed;

  @override
  final Color mainText;

  @override
  final Color primary;

  @override
  final Color white;

  @override
  ThemeExtension<IColors> copyWith() {
    return this;
  }

  @override
  ThemeExtension<IColors> lerp(
    covariant ThemeExtension<IColors>? other,
    double t,
  ) {
    return this;
  }
}
