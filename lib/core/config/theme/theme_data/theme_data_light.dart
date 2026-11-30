import 'package:flutter/material.dart';
import '../app_color.dart';

ThemeData getLightTheme() {
  return ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,

    // Scaffold
    scaffoldBackgroundColor: AppColors.grey25,

    // Color Scheme
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.primary500,
      brightness: Brightness.light,
      primary: AppColors.grey900,
      secondary: AppColors.grey300,
      surface: AppColors.grey0,
      error: AppColors.error100,
    ),

    // AppBar
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.grey0,
      foregroundColor: AppColors.grey900,
      elevation: 0,
      centerTitle: false,
      iconTheme: IconThemeData(color: AppColors.primary500),
      titleTextStyle: TextStyle(
        color: AppColors.grey900,
        fontSize: 20,
        fontWeight: FontWeight.w600,
      ),
    ),

    // Text Theme
    textTheme: ThemeData.light().textTheme.apply(
      bodyColor: AppColors.grey900,
      displayColor: AppColors.grey900,

    ),

    // Bottom Navigation Bar
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: AppColors.grey0,
      selectedItemColor: AppColors.primary500,
      unselectedItemColor: AppColors.grey400,
      selectedIconTheme: IconThemeData(color: AppColors.primary500),
      unselectedIconTheme: IconThemeData(color: AppColors.grey400),
      selectedLabelStyle: TextStyle(fontWeight: FontWeight.w600),
      elevation: 4,
      type: BottomNavigationBarType.fixed,
    ),

    // Floating Action Button
    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor: AppColors.primary500,
      foregroundColor: AppColors.grey0,
      splashColor: AppColors.primary300,
      elevation: 2,
    ),

    // List Tile
    listTileTheme: const ListTileThemeData(
      iconColor: AppColors.primary500,
      textColor: AppColors.grey900,
      subtitleTextStyle: TextStyle(color: AppColors.grey500),
    ),

    // Input Decoration
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: AppColors.grey0,

      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),

      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: AppColors.grey100),
      ),

      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: AppColors.grey100),
      ),

      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: AppColors.primary500, width: 1.5),
      ),

      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: AppColors.error100),
      ),

      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: AppColors.error100, width: 1.5),
      ),

      hintStyle: const TextStyle(color: AppColors.grey400, fontSize: 14),

      labelStyle: const TextStyle(color: AppColors.grey600),

      prefixIconColor: AppColors.grey500,
      suffixIconColor: AppColors.grey500,
    ),

    // Card
    cardTheme: CardThemeData(
      color: AppColors.grey0,
      elevation: 1,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    ),

    // Elevated Button
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.primary500,
        foregroundColor: AppColors.grey0,
        elevation: 0,
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    ),

    // Divider
    dividerColor: AppColors.grey100,
  );
}
