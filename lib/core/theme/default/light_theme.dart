import 'package:flutter/material.dart';

import '../interface/i_theme.dart';
import 'light_theme_colors.dart';
import 'light_theme_text.dart';

class LightTheme extends ITheme {
  @override
  late final data = ThemeData(
    brightness: Brightness.light,
    useMaterial3: true,
    primaryColor: _color.primary,
    scaffoldBackgroundColor: _color.background,
    appBarTheme: AppBarTheme(
      color: _color.background,
      surfaceTintColor: _color.background,
    ),
    extensions: <ThemeExtension>[_color, _text],
  );

  final _color = LightThemeColors();
  late final _text = LightThemeTexts(_color);

  @override
  String get id => 'light';
}
