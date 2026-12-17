
import 'package:flutter/material.dart';

class AppTheme {
  static const Color primaryColor = Color(0xFF7056A8);
  static const Color backgroundColor = Color(0xFFFAF8FC);
  static const Color textColor = Color(0xFF292333);

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: primaryColor,
        brightness: Brightness.light,
      ),
      scaffoldBackgroundColor: backgroundColor,
      appBarTheme: const AppBarTheme(
        backgroundColor: backgroundColor,
        foregroundColor: textColor,
        elevation: 0,
        centerTitle: false,
      ),
      navigationBarTheme: const NavigationBarThemeData(
        backgroundColor: Colors.white,
        indicatorColor: Color(0xFFEAE2F7),
        labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
      ),
      fontFamily: 'Roboto',
    );
  }
}
