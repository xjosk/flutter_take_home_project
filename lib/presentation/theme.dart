import 'package:flutter_take_home_project/flutter_take_home_project.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

ThemeData getAppTheme() {
  final theme = ThemeData(
    sliderTheme: SliderThemeData(
      thumbColor: AppColors.orange,
      thumbSize: WidgetStatePropertyAll(Size.square(20)),
      activeTrackColor: AppColors.orange,
    ),
    primaryColor: AppColors.primary,
    scaffoldBackgroundColor: Colors.white,
    colorScheme: ColorScheme.fromSwatch().copyWith(
      primary: AppColors.primary,
      secondary: AppColors.blue2,
      error: AppColors.red2,
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: AppColors.grey,
      focusColor: AppColors.grey,
      hoverColor: AppColors.grey,
      contentPadding: EdgeInsets.symmetric(horizontal: 8),
      border: defaultInputBorder,
      enabledBorder: defaultInputBorder,
      focusedBorder: defaultInputBorder.copyWith(),
      errorBorder: defaultInputBorder.copyWith(),
      disabledBorder: defaultInputBorder,
    ),
    textTheme: GoogleFonts.nunitoTextTheme(
      TextTheme(
        displayLarge: TextStyle(fontSize: 36, fontWeight: FontWeight.w600),
        displayMedium: TextStyle(fontSize: 34, fontWeight: FontWeight.w500),
        displaySmall: TextStyle(fontSize: 32, fontWeight: FontWeight.w700),

        headlineLarge: TextStyle(fontSize: 30, fontWeight: FontWeight.w500),
        headlineMedium: TextStyle(fontSize: 28, fontWeight: FontWeight.w700),
        headlineSmall: TextStyle(fontSize: 26, fontWeight: FontWeight.w400),

        titleLarge: TextStyle(fontSize: 24, fontWeight: FontWeight.w700),
        titleMedium: TextStyle(fontSize: 22, fontWeight: FontWeight.w600),
        titleSmall: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),

        bodyLarge: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
        bodyMedium: TextStyle(fontSize: 16, fontWeight: FontWeight.w400),
        bodySmall: TextStyle(fontSize: 14, fontWeight: FontWeight.w400),

        labelLarge: TextStyle(fontSize: 12, fontWeight: FontWeight.w300),
        labelMedium: TextStyle(fontSize: 10, fontWeight: FontWeight.w400),
        labelSmall: TextStyle(fontSize: 8, fontWeight: FontWeight.w400),
      ),
    ),
  );

  return theme.copyWith(
    inputDecorationTheme: theme.inputDecorationTheme.copyWith(
      hintStyle: theme.textTheme.bodyMedium?.copyWith(
        color: Color(0xFF9A9A9A),
        fontWeight: FontWeight.w600,
      ),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(7)),
        textStyle: theme.textTheme.bodyLarge?.copyWith(
          fontWeight: FontWeight.w600,
        ),
        minimumSize: Size.fromHeight(50),
        foregroundColor: Colors.white,
        backgroundColor: AppColors.primary,
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(7)),
        textStyle: theme.textTheme.bodySmall?.copyWith(
          color: Colors.white,
          fontWeight: FontWeight.w600,
        ),
      ),
    ),
  );
}

final defaultInputBorder = OutlineInputBorder(
  borderRadius: BorderRadius.circular(100),
  borderSide: BorderSide.none,
  // borderSide: BorderSide(color: AppColors.grey),
);
