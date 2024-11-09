import "package:flutter/material.dart";
import "package:google_fonts/google_fonts.dart";

import "app_colors.dart";

/// houses all the configurations for the OnBuddy theme
class ThemeConfig {
  const ThemeConfig._();
  static const instance = ThemeConfig._();
  factory ThemeConfig() => instance;

  Size get _buttonSize => const Size.fromHeight(48);

  BorderRadiusGeometry get _buttonRadius =>
      const BorderRadius.all(Radius.circular(4));

  TextButtonThemeData get _textButtonTheme => TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: AppColors.green,
          textStyle: const TextStyle(fontWeight: FontWeight.bold),
        ),
      );

  ElevatedButtonThemeData get _elevatedButtonTheme => ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          elevation: 0,
          backgroundColor: AppColors.green,
          foregroundColor: Colors.white,
          fixedSize: _buttonSize,
          textStyle: const TextStyle(fontWeight: FontWeight.bold),
          shape: RoundedRectangleBorder(borderRadius: _buttonRadius),
        ),
      );

  OutlinedButtonThemeData get _outlinedButtonTheme => OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          elevation: 0,
          fixedSize: _buttonSize,
          foregroundColor: AppColors.green,
          textStyle: const TextStyle(fontWeight: FontWeight.bold),
          side: const BorderSide(color: AppColors.green),
          shape: RoundedRectangleBorder(borderRadius: _buttonRadius),
        ),
      );

  ThemeData get lightTheme => ThemeData(
        colorSchemeSeed: AppColors.green,
        scaffoldBackgroundColor: Colors.white,
        appBarTheme: const AppBarTheme(backgroundColor: Colors.white),
        textTheme: GoogleFonts.openSansTextTheme(),
        elevatedButtonTheme: _elevatedButtonTheme,
        outlinedButtonTheme: _outlinedButtonTheme,
        textButtonTheme: _textButtonTheme,
      );
}
