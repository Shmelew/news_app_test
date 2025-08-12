// ignore_for_file: implementation_imports

import 'dart:ui';

import 'package:flutter/src/material/theme_data.dart';
import 'package:flutter/src/painting/text_style.dart';
import 'package:news_app_test/core/theme/interface/i_colors.dart';
import 'package:news_app_test/core/theme/interface/i_texts.dart';

class LightThemeTexts implements ITexts {
  LightThemeTexts(this._color);

  @override
  late final TextStyle s17w400 = TextStyle(
    fontFamily: 'Satoshi',
    fontSize: 17,
    fontWeight: FontWeight.w400,
    color: _color.mainText,
  );

  @override
  late final TextStyle s19w400 = TextStyle(
    fontFamily: 'Satoshi',
    fontSize: 19,
    fontWeight: FontWeight.w400,
    color: _color.mainText,
  );

  @override
  late final TextStyle s24w700 = TextStyle(
    fontFamily: 'Satoshi',
    fontSize: 24,
    fontWeight: FontWeight.w700,
    color: _color.mainText,
  );

  @override
  late final TextStyle s26w400 = TextStyle(
    fontFamily: 'Satoshi',
    fontSize: 26,
    fontWeight: FontWeight.w400,
    color: _color.mainText,
  );

  @override
  late final TextStyle s27w400 = TextStyle(
    fontFamily: 'Satoshi',
    fontSize: 27,
    fontWeight: FontWeight.w400,
    color: _color.mainText,
  );

  @override
  late final TextStyle s33w700 = TextStyle(
    fontFamily: 'Satoshi',
    fontSize: 33,
    fontWeight: FontWeight.w700,
    color: _color.mainText,
  );

  final IColors _color;

  @override
  ThemeExtension<ITexts> copyWith() {
    return this;
  }

  @override
  ThemeExtension<ITexts> lerp(
    covariant ThemeExtension<ITexts>? other,
    double t,
  ) {
    return this;
  }

  @override
  Object get type => ITexts;
}
