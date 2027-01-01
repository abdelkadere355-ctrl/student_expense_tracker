import 'package:material_ui/material_ui.dart';

class AppTheme {
  static const primary = Color(0xFF14605A);
  static const background = Color(0xFFF3F6F5);

  static ThemeData get light => ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: primary, primary: primary),
        scaffoldBackgroundColor: background,
        appBarTheme: const AppBarTheme(backgroundColor: background),
      );
}
