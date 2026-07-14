import 'package:flutter/material.dart';
import 'app_color_scheme.dart';

abstract final class AppTheme {
  static ThemeData get light => ThemeData(
    brightness: Brightness.light,
    scaffoldBackgroundColor: AppColorScheme.light.base.abyss,
    colorScheme: ColorScheme.light(
      surface: AppColorScheme.light.base.deep,
    ),
  );

  static ThemeData get dark => ThemeData(
    brightness: Brightness.dark,
    scaffoldBackgroundColor: AppColorScheme.dark.base.abyss,
    colorScheme: ColorScheme.dark(
      surface: AppColorScheme.dark.base.deep,
    ),
  );
}
