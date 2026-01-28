import 'package:flutter/material.dart';
import 'package:iwellhub/theme/theme_helper.dart';

class AppDecoration {
  // Asklepios decorations
  static BoxDecoration get asklepiosGray10 => BoxDecoration(
        color: appTheme.gray100,
      );

  static BoxDecoration get asklepiosGrayWhite => BoxDecoration(
        color: appTheme.whiteA700,
      );

  // Therapeia decorations
  static BoxDecoration get therapeiaBlue20 => BoxDecoration(
        color: appTheme.blue50,
      );

  // Transparent decorations
  static BoxDecoration get transparentWhite32 => BoxDecoration(
        color: appTheme.whiteA700.withOpacity(0.32),
      );
}

class BorderRadiusStyle {
  // Rounded borders
  static BorderRadius get roundedBorder2 => BorderRadius.circular(2);
}
