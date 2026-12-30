
import 'package:flutter/material.dart';
import 'package:carrentalsystem/theme/app_color.dart';

ThemeData getApplicationThemeData() {
  final radius = BorderRadius.circular(12);

  final buttonStyle = ButtonStyle(
    minimumSize: const WidgetStatePropertyAll(
      Size(64, 48),
    ),
    shape: WidgetStatePropertyAll(
      RoundedRectangleBorder(
        borderRadius: radius,
      ),
    ),
  );

  return ThemeData(
    useMaterial3: true,

    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColor.primary,
      primary: AppColor.primary,
      secondary: AppColor.secondary,
      error: AppColor.error,
      surface: AppColor.white,
    ),

    scaffoldBackgroundColor: AppColor.background,

    fontFamily: 'Inter',

    appBarTheme: const AppBarTheme(
      backgroundColor: AppColor.primary,
      foregroundColor: Colors.white,
      centerTitle: true,
      elevation: 0,
    ),

    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: AppColor.white,

      border: OutlineInputBorder(
        borderRadius: radius,
        borderSide: const BorderSide(
          color: AppColor.border,
        ),
      ),

      enabledBorder: OutlineInputBorder(
        borderRadius: radius,
        borderSide: const BorderSide(
          color: AppColor.border,
        ),
      ),

      focusedBorder: OutlineInputBorder(
        borderRadius: radius,
        borderSide: const BorderSide(
          color: AppColor.primary,
          width: 2,
        ),
      ),

      errorBorder: OutlineInputBorder(
        borderRadius: radius,
        borderSide: const BorderSide(
          color: AppColor.error,
        ),
      ),

      focusedErrorBorder: OutlineInputBorder(
        borderRadius: radius,
        borderSide: const BorderSide(
          color: AppColor.error,
          width: 2,
        ),
      ),

      disabledBorder: OutlineInputBorder(
        borderRadius: radius,
        borderSide: const BorderSide(
          color: AppColor.disabledBorder,
        ),
      ),
    ),

    filledButtonTheme: FilledButtonThemeData(
      style: buttonStyle,
    ),

    outlinedButtonTheme: OutlinedButtonThemeData(
      style: buttonStyle,
    ),
  );
}
