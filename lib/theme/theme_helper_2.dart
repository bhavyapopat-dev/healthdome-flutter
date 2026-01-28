import 'package:flutter/material.dart';

String _appTheme = "lightCode";
LightCodeColors get appTheme => ThemeHelper().themeColor();
ThemeData get theme => ThemeHelper().themeData();

/// Helper class for managing themes and colors.
/// ignore_for_file: must_be_immutable
class ThemeHelper {
  // A map of custom color themes supported by the app
  Map<String, LightCodeColors> _supportedCustomColor = {
    "lightCode": LightCodeColors(),
  };

  // A map of color schemes supported by the app
  Map<String, ColorScheme> _supportedColorScheme = {
    "lightCode": ColorSchemes.lightCodeColorScheme,
  };

  // Changes the app theme to [_newTheme].
  void changeTheme(String _newTheme) {
    _appTheme = _newTheme;
  }

  // Returns the lightCode colors for the current theme.
  LightCodeColors _getThemeColors() {
    return _supportedCustomColor[_appTheme] ?? LightCodeColors();
  }

  // Returns the current theme data.
  ThemeData _getThemeData() {
    var colorScheme =
        _supportedColorScheme[_appTheme] ?? ColorSchemes.lightCodeColorScheme;
    return ThemeData(
      visualDensity: VisualDensity.standard,
      colorScheme: colorScheme,
      textTheme: TextThemes.textTheme(colorScheme),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: colorScheme.primary,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
        ),
      ),
    );
  }

  /// Returns the lightCode colors for the current theme.
  LightCodeColors themeColor() => _getThemeColors();

  /// Returns the current theme data.
  ThemeData themeData() => _getThemeData();
}

/// Class containing the supported text theme styles.
class TextThemes {
  static TextTheme textTheme(ColorScheme colorScheme) => TextTheme(
        bodyLarge: TextStyle(
          color: colorScheme.primary,
          fontSize: 17.5,
          fontFamily: 'Raleway',
          fontWeight: FontWeight.w400,
        ),
        bodyMedium: TextStyle(
          color: appTheme.gray70001,
          fontSize: 15.5,
          fontFamily: 'Raleway',
          fontWeight: FontWeight.w400,
        ),
        bodySmall: TextStyle(
          color: colorScheme.onError,
          fontSize: 12.5,
          fontFamily: 'Raleway',
          fontWeight: FontWeight.w400,
        ),
        displayMedium: TextStyle(
          color: colorScheme.primary,
          fontSize: 42.5,
          fontFamily: 'Raleway',
          fontWeight: FontWeight.w500,
        ),
        // More text styles go here
      );
}

/// Class containing the supported color schemes.
class ColorSchemes {
  static final lightCodeColorScheme = ColorScheme.light(
    primary: Color(0xFF0E88E0),
    primaryContainer: Color(0xFFCFF1C2),
    secondaryContainer: Color(0xFFCFF7070),
    onError: Color(0xFFFFFFFF),
    onPrimary: Color(0xFF333052),
    onPrimaryContainer: Color(0xFF90CCA),
  );
}

/// Class containing custom colors for a lightCode theme.
class LightCodeColors {
  // Amber
  Color get amber200 => Color(0xFFFFE492);

  // Blue
  Color get blueA700 => Color(0xFF0067FF);

  // BlueGray
  Color get blueGray100 => Color(0xFFCCE2E5);
  Color get blueGray10075 => Color(0x75C6DCDF);

  // Cyan
  Color get cyan100 => Color(0xFFBCE7F0);

  // DeepPurple
  Color get deepPurple100 => Color(0xFFC7BEFC);
  Color get deepPurple10001 => Color(0xFFDAD3FF);
  Color get deepPurple300 => Color(0xFF9B89E7);

  // Gray
  Color get gray100 => Color(0xFFF6F6F6);
  Color get gray200 => Color(0xFFE5E5E5);
  Color get gray500 => Color(0xFF949494);
  Color get gray700 => Color(0xFFE5E5E5);
  Color get gray70001 => Color(0xFF676767);
  Color get gray800 => Color(0xFF364F38);

  // Green
  Color get green100 => Color(0xFFBDEBC0);
  Color get green300 => Color(0xFF79D392);
  Color get green30001 => Color(0xFF7AD393);
  Color get green400 => Color(0xFF5DD978);
  Color get green50 => Color(0xFFD9FBDB);

  // LightGreen
  Color get lightGreen200 => Color(0xFFD0FF5AA);
  Color get lightGreen800 => Color(0xFF577A34);

  // Lime
  Color get lime100 => Color(0xFFFFF6D0);
  Color get lime10001 => Color(0xFFE7EFBE);

  // Teal
  Color get teal100 => Color(0xFFC0DFE4);
  Color get teal10099 => Color(0x99BFD6D9);
  Color get teal200 => Color(0xFF92CCD8);
  Color get teal500 => Color(0xFFE0AC7C);
  Color get teal700 => Color(0xFF009063);
}
