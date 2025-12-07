import 'package:flutter/material.dart';

class ThemeDesign {
  // 🎨 Paleta de cores
  static const Color primary = Color(0xFF38E07B);
  static const Color backgroundLight = Color(0xFFF6F8F7);
  static const Color backgroundDark = Color(0xFF122017);
  static const Color textLight = Colors.black87;
  static const Color textDark = Colors.white70;

  // 🖋️ Fonte padrão
  static const String fontFamily = 'Lexend';

  // final Color primary = const Color(0xFF38E07B);
  // final Color backgroundLight = const Color(0xFFF6F8F7);
  // final Color backgroundDark = const Color(0xFF122017);
  static const String fontDisplay = 'Lexend';

  // 🌞 Tema Claro
  static final ThemeData lightTheme = ThemeData(
    brightness: Brightness.light,
    colorScheme: const ColorScheme.light(
      primary: primary,
      surface: backgroundLight,
    ),
    fontFamily: fontFamily,
    textTheme: const TextTheme(
      bodyMedium: TextStyle(color: textLight, fontFamily: fontFamily),
    ),
  );

  // 🌚 Tema Escuro
  static final ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
    colorScheme: const ColorScheme.dark(
      primary: primary,
      surface: backgroundDark,
    ),
    fontFamily: fontFamily,
    textTheme: const TextTheme(
      bodyMedium: TextStyle(color: textDark, fontFamily: fontFamily),
    ),
  );
}
