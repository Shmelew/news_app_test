import 'package:flutter/material.dart';

import 'interface/i_colors.dart';
import 'interface/i_texts.dart';

extension ContextThemeUtils on BuildContext {
  IColors get color => Theme.of(this).extension<IColors>()!;
  ITexts get text => Theme.of(this).extension<ITexts>()!;
}
