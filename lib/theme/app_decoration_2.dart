import 'package:flutter/material.dart';
import 'package:iwellhub/utils/size_utils.dart';
import 'package:iwellhub/theme/theme_helper_2.dart';

class AppDecoration {
  // Fill decorations
  static BoxDecoration get fillAmber => BoxDecoration(
        color: appTheme.amber200,
      );

  static BoxDecoration get fillBlueGray => BoxDecoration(
        color: appTheme.blueGray10075,
      );

  static BoxDecoration get fillCyan => BoxDecoration(
        color: appTheme.cyan100,
      );

  static BoxDecoration get fillDeepPurple => BoxDecoration(
        color: appTheme.deepPurple10001,
      );

  static BoxDecoration get fillDeepPurple100 => BoxDecoration(
        color: appTheme.deepPurple100,
      );

  static BoxDecoration get fillDeepPurple300 => BoxDecoration(
        color: appTheme.deepPurple300,
      );

  static BoxDecoration get fillGray => BoxDecoration(
        color: appTheme.gray100,
      );

  static BoxDecoration get fillGreen => BoxDecoration(
        color: appTheme.green50,
      );

  static BoxDecoration get fillLightGreen => BoxDecoration(
        color: appTheme.lightGreen200,
      );

  static BoxDecoration get fillLime => BoxDecoration(
        color: appTheme.lime100,
      );

  static BoxDecoration get fillOnError => BoxDecoration(
        color: theme.colorScheme.onError,
      );

  static BoxDecoration get fillOnPrimary => BoxDecoration(
        color: theme.colorScheme.onPrimary,
      );

  static BoxDecoration get fillTeal => BoxDecoration(
        color: appTheme.teal10099,
      );

  static BoxDecoration get fillTeal100 => BoxDecoration(
        color: appTheme.teal100,
      );
}

class BorderRadiusStyle {
  // Circle borders
  static BorderRadius get circleBorder30 => BorderRadius.circular(
        30.h,
      );

  static BorderRadius get circleBorder38 => BorderRadius.circular(
        38.h,
      );

  // Rounded borders
  static BorderRadius get roundedBorder12 => BorderRadius.circular(
        12.h,
      );

  static BorderRadius get roundedBorder16 => BorderRadius.circular(
        16.h,
      );

  static BorderRadius get roundedBorder20 => BorderRadius.circular(
        20.h,
      );

  static BorderRadius get roundedBorder24 => BorderRadius.circular(
        24.h,
      );

  static BorderRadius get roundedBorder4 => BorderRadius.circular(
        4.h,
      );
}
