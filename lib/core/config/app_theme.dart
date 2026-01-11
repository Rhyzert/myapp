
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  // Define the color palette
  static const Color _blackColor = Color(0xFF121212);
  static const Color _whiteColor = Color(0xFFFFFFFF);
  static const Color _goldColor = Color(0xFFFFD700);
  static const Color _darkGreyColor = Color(0xFF1E1E1E);

  // Define the TextTheme
  static final TextTheme _textTheme = TextTheme(
    displayLarge: GoogleFonts.montserrat(fontSize: 57, fontWeight: FontWeight.bold, color: _goldColor),
    titleLarge: GoogleFonts.montserrat(fontSize: 24, fontWeight: FontWeight.bold, color: _whiteColor),
    bodyLarge: GoogleFonts.montserrat(fontSize: 16, color: _whiteColor),
    bodyMedium: GoogleFonts.montserrat(fontSize: 14, color: _whiteColor),
    labelLarge: GoogleFonts.montserrat(fontSize: 16, fontWeight: FontWeight.w500, color: _blackColor),
  );

  // --- Light Theme ---
  static final ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    primaryColor: _goldColor,
    scaffoldBackgroundColor: _whiteColor,
    colorScheme: const ColorScheme.light(
      primary: _goldColor,
      secondary: _goldColor,
      onPrimary: _blackColor,
      surface: _whiteColor,
      onSurface: _blackColor,
      error: Colors.redAccent,
      onError: _whiteColor,
    ),
    textTheme: _textTheme.apply(
      bodyColor: _blackColor,
      displayColor: _blackColor,
    ),
    appBarTheme: AppBarTheme(
      backgroundColor: _blackColor,
      foregroundColor: _whiteColor,
      elevation: 0,
      titleTextStyle: _textTheme.titleLarge?.copyWith(color: _whiteColor),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        foregroundColor: _blackColor,
        backgroundColor: _goldColor,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
        padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
        textStyle: _textTheme.labelLarge,
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: Colors.grey[200],
      hintStyle: GoogleFonts.montserrat(color: Colors.grey[600]),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(30),
        borderSide: BorderSide.none,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(30),
        borderSide: const BorderSide(color: _goldColor, width: 2),
      ),
    ),
  );

  // --- Dark Theme ---
  static final ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    primaryColor: _goldColor,
    scaffoldBackgroundColor: _blackColor,
    colorScheme: const ColorScheme.dark(
      primary: _goldColor,
      secondary: _goldColor,
      onPrimary: _blackColor,
      surface: _darkGreyColor,
      onSurface: _whiteColor,
      error: Colors.redAccent,
      onError: _whiteColor,
    ),
    textTheme: _textTheme,
    appBarTheme: AppBarTheme(
      backgroundColor: _darkGreyColor,
      foregroundColor: _whiteColor,
      elevation: 0,
      titleTextStyle: _textTheme.titleLarge?.copyWith(color: _whiteColor),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        foregroundColor: _blackColor, 
        backgroundColor: _goldColor,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
        padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
        textStyle: _textTheme.labelLarge,
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: _darkGreyColor,
      hintStyle: GoogleFonts.montserrat(color: Colors.grey[500]),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(30),
        borderSide: BorderSide.none,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(30),
        borderSide: const BorderSide(color: _goldColor, width: 2),
      ),
    ),
  );
}
