import 'package:flutter/material.dart';

/// Thème et couleurs PNJDR — application française INS/MV v3.
class AppTheme {
  AppTheme._();

  // Couleurs (const pour usage dans const Icon(..., color: AppTheme.medievalGold))
  static const Color medievalGold = Color(0xFFC9A227);
  static const Color medievalBronze = Color(0xFF8B6914);
  static const Color medievalCream = Color(0xFFF5E6C8);
  static const Color medievalDarkBrown = Color(0xFF3D2B1F);
  static const Color medievalBrown = Color(0xFF6B5344);
  static const Color medievalRed = Color(0xFF8B0000);

  static const Color manuscriptFieldBg = Color(0xFFF8F0E0);

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      colorScheme: ColorScheme.fromSeed(
        seedColor: medievalGold,
        brightness: Brightness.light,
        primary: medievalGold,
        secondary: medievalBronze,
        surface: medievalCream,
      ),
      scaffoldBackgroundColor: const Color(0xFFF5E6C8),
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: medievalDarkBrown,
      ),
      cardTheme: CardThemeData(
        color: medievalCream,
        elevation: 2,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
    );
  }

  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: ColorScheme.fromSeed(
        seedColor: medievalGold,
        brightness: Brightness.dark,
        primary: medievalGold,
        secondary: medievalBronze,
      ),
      scaffoldBackgroundColor: const Color(0xFF2C2416),
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: medievalCream,
      ),
      cardTheme: CardThemeData(
        color: const Color(0xFF3D3528),
        elevation: 2,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
    );
  }

  static TextStyle manuscriptTitle(BuildContext context, {double? fontSize}) {
    return TextStyle(
      fontSize: fontSize ?? 24,
      fontWeight: FontWeight.bold,
      color: medievalDarkBrown,
      fontFamily: 'Serif',
    );
  }

  static TextStyle manuscriptBody(BuildContext context, {double? fontSize}) {
    return TextStyle(
      fontSize: fontSize ?? 14,
      color: medievalDarkBrown,
      height: 1.35,
    );
  }

  static TextStyle manuscriptSectionTitle(BuildContext context, {Color? color}) {
    return TextStyle(
      fontSize: 16,
      fontWeight: FontWeight.bold,
      color: color ?? medievalDarkBrown,
      letterSpacing: 0.5,
    );
  }
}
