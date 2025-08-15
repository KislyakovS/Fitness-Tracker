import 'package:flutter/material.dart';

const ColorScheme lightColorScheme = ColorScheme(
  brightness: Brightness.light,
  primary: Color(0xFF006C4F),
  onPrimary: Colors.white,
  secondary: Color(0xFF4CAF50),
  onSecondary: Colors.white,
  background: Color(0xFFFDFDFD),
  onBackground: Colors.black87,
  surface: Colors.white,
  onSurface: Colors.black87,
  error: Color(0xFFB3261E),
  onError: Colors.white,
);

const ColorScheme darkColorScheme = ColorScheme(
  brightness: Brightness.dark,
  primary: Color(0xFF4DD0A0),
  onPrimary: Colors.black,
  secondary: Color(0xFF81C784),
  onSecondary: Colors.black,
  background: Color(0xFF121212),
  onBackground: Colors.white,
  surface: Color(0xFF1E1E1E),
  onSurface: Colors.white,
  error: Color(0xFFCF6679),
  onError: Colors.black,
);
