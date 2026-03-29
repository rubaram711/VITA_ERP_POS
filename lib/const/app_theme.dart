import 'package:flutter/material.dart';
import 'colors.dart';

class AppTheme {
  static TextTheme englishTextTheme = const TextTheme(
    displayLarge: TextStyle(fontFamily: "OfeliaText", fontWeight: FontWeight.w700, fontSize: 46),
    displayMedium: TextStyle(fontFamily: "OfeliaText", fontWeight: FontWeight.w700, fontSize: 38),
    displaySmall: TextStyle(fontFamily: "OfeliaText", fontWeight: FontWeight.w600, fontSize: 30),

    headlineLarge: TextStyle(fontFamily: "OfeliaText", fontWeight: FontWeight.w600, fontSize: 26),
    headlineMedium: TextStyle(fontFamily: "OfeliaText", fontWeight: FontWeight.w500, fontSize: 20),
    headlineSmall: TextStyle(fontFamily: "OfeliaText", fontWeight: FontWeight.w500, fontSize: 18),

    titleLarge: TextStyle(fontFamily: "OfeliaText", fontWeight: FontWeight.w500, fontSize: 16),
    titleMedium: TextStyle(fontFamily: "OfeliaText", fontWeight: FontWeight.w400, fontSize: 14),
    titleSmall: TextStyle(fontFamily: "OfeliaText", fontWeight: FontWeight.w300, fontSize: 12),

    bodyLarge: TextStyle(fontFamily: "OfeliaText", fontWeight: FontWeight.w400, fontSize: 14),
    bodyMedium: TextStyle(fontFamily: "OfeliaText", fontWeight: FontWeight.w300, fontSize: 12),
    bodySmall: TextStyle(fontFamily: "OfeliaText", fontWeight: FontWeight.w300, fontSize: 10),

    labelLarge: TextStyle(fontFamily: "OfeliaText", fontWeight: FontWeight.w500, fontSize: 12),
    labelMedium: TextStyle(fontFamily: "OfeliaText", fontWeight: FontWeight.w400, fontSize: 10),
    labelSmall: TextStyle(fontFamily: "OfeliaText", fontWeight: FontWeight.w300, fontSize: 8),
  );

  static TextTheme arabicTextTheme = const TextTheme(
    displayLarge: TextStyle(fontFamily: "IBMPlexArabic", fontWeight: FontWeight.w700, fontSize: 46),
    displayMedium: TextStyle(fontFamily: "IBMPlexArabic", fontWeight: FontWeight.w700, fontSize: 38),
    displaySmall: TextStyle(fontFamily: "IBMPlexArabic", fontWeight: FontWeight.w600, fontSize: 30),

    headlineLarge: TextStyle(fontFamily: "IBMPlexArabic", fontWeight: FontWeight.w600, fontSize: 26),
    headlineMedium: TextStyle(fontFamily: "IBMPlexArabic", fontWeight: FontWeight.w500, fontSize: 22),
    headlineSmall: TextStyle(fontFamily: "IBMPlexArabic", fontWeight: FontWeight.w500, fontSize: 18),

    titleLarge: TextStyle(fontFamily: "IBMPlexArabic", fontWeight: FontWeight.w500, fontSize: 16),
    titleMedium: TextStyle(fontFamily: "IBMPlexArabic", fontWeight: FontWeight.w400, fontSize: 14),
    titleSmall: TextStyle(fontFamily: "IBMPlexArabic", fontWeight: FontWeight.w300, fontSize: 12),

    bodyLarge: TextStyle(fontFamily: "IBMPlexArabic", fontWeight: FontWeight.w400, fontSize: 14),
    bodyMedium: TextStyle(fontFamily: "IBMPlexArabic", fontWeight: FontWeight.w300, fontSize: 12),
    bodySmall: TextStyle(fontFamily: "IBMPlexArabic", fontWeight: FontWeight.w300, fontSize: 10),

    labelLarge: TextStyle(fontFamily: "IBMPlexArabic", fontWeight: FontWeight.w500, fontSize: 12),
    labelMedium: TextStyle(fontFamily: "IBMPlexArabic", fontWeight: FontWeight.w400, fontSize: 10),
    labelSmall: TextStyle(fontFamily: "IBMPlexArabic", fontWeight: FontWeight.w300, fontSize: 8),
  );

  static ThemeData get lightTheme {
    return ThemeData(
      scaffoldBackgroundColor: Primary.pg,
      brightness: Brightness.light,
      fontFamily: "OfeliaText",
      textTheme: englishTextTheme,
      dividerColor: Colors.transparent,
      dialogTheme: DialogThemeData(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.transparent,
        shape: const RoundedRectangleBorder(
          borderRadius:
          BorderRadius.all(Radius.circular(9)),
        ),
        actionsPadding: EdgeInsets.zero,
        elevation: 0,
        insetPadding: EdgeInsets.zero,
      ),
      textSelectionTheme: const TextSelectionThemeData(
        cursorColor: Colors.black,        // 👈 cursor color
      ),
      inputDecorationTheme: InputDecorationTheme(
        hintStyle: const TextStyle(
          color: Colors.grey,
          fontSize: 14,
        ),

        contentPadding: const EdgeInsets.symmetric(
          vertical: 16.0,
          horizontal: 10.0,
        ),

        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(6),
          borderSide: BorderSide(
            color: Others.fieldBorderColor,
            width: 1,
          ),
        ),

        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(6),
          borderSide: BorderSide(
            color: Primary.primary.withAlpha((0.1 * 255).toInt()),
            width: 1,
          ),
        ),

        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(6),
          borderSide: const BorderSide(
            color: Colors.red,
            width: 1,
          ),
        ),

        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(6),
          borderSide: const BorderSide(
            color: Colors.red,
            width: 1,
          ),
        ),

        errorStyle: const TextStyle(
          fontSize: 10,
        ),
      ),
    );
  }

  static ThemeData get arabicTheme {
    return ThemeData(
      scaffoldBackgroundColor: Primary.pg,
      brightness: Brightness.light,
      fontFamily: "IBMPlexArabic",
      textTheme: arabicTextTheme,
      dividerColor: Colors.transparent,
    );
  }

  static ThemeData get darkTheme {
    return ThemeData(
      scaffoldBackgroundColor: Primary.black,
      brightness: Brightness.dark,
      fontFamily: "OfeliaText",
      textTheme: englishTextTheme,
      dividerColor: Colors.transparent,
      // highlightColor: Primary.primary ,
      hoverColor: Primary.primary,
      focusColor: Colors.transparent,
      splashColor: Primary.primary,
      dialogTheme: DialogThemeData(
        backgroundColor: Primary.black,
        surfaceTintColor: Colors.transparent,
        shape: const RoundedRectangleBorder(
          borderRadius:
          BorderRadius.all(Radius.circular(9)),
        ),
        actionsPadding: EdgeInsets.zero,
        elevation: 0,
        insetPadding: EdgeInsets.zero,
      ),
      textSelectionTheme: const TextSelectionThemeData(
        cursorColor: Colors.white,
      ),
      inputDecorationTheme: InputDecorationTheme(
        hintStyle: const TextStyle(
          color: Colors.grey,
          fontSize: 14,
        ),

        contentPadding: const EdgeInsets.symmetric(
          vertical: 16.0,
          horizontal: 10.0,
        ),

        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(6),
          borderSide: BorderSide(
            color: Others.fieldBorderColor,
            width: 1,
          ),
        ),

        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(6),
          borderSide: BorderSide(
            color:Primary.primary,// Colors.white,
            width: 1,
          ),
        ),

        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(6),
          borderSide: const BorderSide(
            color: Colors.red,
            width: 1,
          ),
        ),

        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(6),
          borderSide: const BorderSide(
            color: Colors.red,
            width: 1,
          ),
        ),

        errorStyle: const TextStyle(
          fontSize: 10,
        ),
      ),
    );
  }
}

