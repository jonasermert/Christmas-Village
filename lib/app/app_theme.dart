import 'package:material_ui/material_ui.dart';

class AppTheme {
  AppTheme._();

  static const background = Color(0xFF081322);
  static const surface = Color(0xFF142338);
  static const gold = Color(0xFFE9C987);
  static const snow = Color(0xFFE7F0F6);
  static const pineGreen = Color(0xFF23483F);
  static const christmasRed = Color(0xFFA63740);

  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: background,
      colorScheme: ColorScheme.fromSeed(
        seedColor: gold,
        brightness: Brightness.dark,
        surface: surface,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: background,
        foregroundColor: gold,
        centerTitle: true,
        elevation: 0,
      ),
    );
  }
}
