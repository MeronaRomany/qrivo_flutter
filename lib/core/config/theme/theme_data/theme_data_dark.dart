import 'package:flutter/material.dart';
import '../app_color.dart';

ThemeData getDarkTheme() {
return ThemeData(
useMaterial3: true,
brightness: Brightness.dark,

// Scaffold
scaffoldBackgroundColor: AppColors.grey900,

// Color Scheme
colorScheme: ColorScheme.fromSeed(
seedColor: AppColors.primary500,
brightness: Brightness.dark,
primary: AppColors.primary300,
secondary: AppColors.primary400,
surface: AppColors.grey800,
error: AppColors.error50,
),

// AppBar
appBarTheme: const AppBarTheme(
backgroundColor: AppColors.grey900,
foregroundColor: AppColors.grey0,
elevation: 0,
centerTitle: false,
iconTheme: IconThemeData(
color: AppColors.primary300,
),
titleTextStyle: TextStyle(
color: AppColors.grey0,
fontSize: 20,
fontWeight: FontWeight.w600,
),
),

// Text Theme
textTheme: ThemeData.dark().textTheme.apply(
bodyColor: AppColors.grey0,
displayColor: AppColors.grey0,
),

// Bottom Navigation Bar
bottomNavigationBarTheme: const BottomNavigationBarThemeData(
backgroundColor: AppColors.grey800,
selectedItemColor: AppColors.primary300,
unselectedItemColor: AppColors.grey400,
selectedIconTheme: IconThemeData(
color: AppColors.primary300,
),
unselectedIconTheme: IconThemeData(
color: AppColors.grey400,
),
selectedLabelStyle: TextStyle(
fontWeight: FontWeight.w600,
),
elevation: 4,
type: BottomNavigationBarType.fixed,
),

// Floating Action Button
floatingActionButtonTheme: const FloatingActionButtonThemeData(
backgroundColor: AppColors.primary500,
foregroundColor: AppColors.grey0,
splashColor: AppColors.primary300,
elevation: 4,
),

// List Tile
listTileTheme: const ListTileThemeData(
iconColor: AppColors.primary300,
textColor: AppColors.grey0,
subtitleTextStyle: TextStyle(
color: AppColors.grey300,
),
),

// Input Decoration
inputDecorationTheme: InputDecorationTheme(
filled: true,

fillColor: AppColors.grey800,

contentPadding: const EdgeInsets.symmetric(
horizontal: 16,
vertical: 14,
),

border: OutlineInputBorder(
borderRadius: BorderRadius.circular(10),
borderSide: const BorderSide(
color: AppColors.grey700,
),
),

enabledBorder: OutlineInputBorder(
borderRadius: BorderRadius.circular(10),
borderSide: const BorderSide(
color: AppColors.grey700,
),
),

focusedBorder: OutlineInputBorder(
borderRadius: BorderRadius.circular(10),
borderSide: const BorderSide(
color: AppColors.primary300,
width: 1.5,
),
),

errorBorder: OutlineInputBorder(
borderRadius: BorderRadius.circular(10),
borderSide: const BorderSide(
color: AppColors.error100,
),
),

focusedErrorBorder: OutlineInputBorder(
borderRadius: BorderRadius.circular(10),
borderSide: const BorderSide(
color: AppColors.error100,
width: 1.5,
),
),

hintStyle: const TextStyle(
color: AppColors.grey400,
fontSize: 14,
),

labelStyle: const TextStyle(
color: AppColors.grey300,
),

prefixIconColor: AppColors.grey300,
suffixIconColor: AppColors.grey300,
),

// Card
cardTheme: CardThemeData(
color: AppColors.grey800,
elevation: 1,
shape: RoundedRectangleBorder(
borderRadius: BorderRadius.circular(12),
),
),

// Elevated Button
elevatedButtonTheme: ElevatedButtonThemeData(
style: ElevatedButton.styleFrom(
backgroundColor: AppColors.primary500,
foregroundColor: AppColors.grey0,
elevation: 0,
padding: const EdgeInsets.symmetric(
horizontal: 24,
vertical: 14,
),
shape: RoundedRectangleBorder(
borderRadius: BorderRadius.circular(10),
),
),
),

// Divider
dividerColor: AppColors.grey700,
);
}
