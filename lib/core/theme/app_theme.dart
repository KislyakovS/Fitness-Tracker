import 'package:flutter/material.dart';
import 'color_schemes.dart';

class AppTheme {
  static ThemeData lightTheme = ThemeData(
    colorScheme: lightColorScheme,
    useMaterial3: true,
    scaffoldBackgroundColor: lightColorScheme.background,
    appBarTheme: const AppBarTheme(elevation: 0),
  );

  static ThemeData darkTheme = ThemeData(
    colorScheme: darkColorScheme,
    useMaterial3: true,
    scaffoldBackgroundColor: darkColorScheme.background,
    appBarTheme: const AppBarTheme(elevation: 0),
  );
}
