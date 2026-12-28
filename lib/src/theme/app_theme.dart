
import 'package:material_ui/material_ui.dart';

abstract final class AppColors {
  static const Color bgLavender = Color(0xFFF6F4FF);
  static const Color surfaceWhite = Color(0xFFFFFFFF);
  static const Color primaryPurple = Color(0xFF5B35B5);
  static const Color primaryPurpleDark = Color(0xFF42228E);
  static const Color purplePill = Color(0xFFEAE3FF);
  static const Color accentYellow = Color(0xFFFFD65C);
  static const Color accentYellowBorder = Color(0xFFE0B12B);
  static const Color softMint = Color(0xFFE2F5EE);
  static const Color inkPrimary = Color(0xFF1F1638);
  static const Color inkSecondary = Color(0xFF5F5678);
  static const Color borderSubtle = Color(0xFFE4DEF5);
}

abstract final class AppTheme {
  static ThemeData get light {
    const colorScheme = ColorScheme(
      brightness: Brightness.light,
      primary: AppColors.primaryPurple,
      onPrimary: Colors.white,
      secondary: AppColors.accentYellow,
      onSecondary: AppColors.inkPrimary,
      error: Color(0xFFB3261E),
      onError: Colors.white,
      surface: AppColors.surfaceWhite,
      onSurface: AppColors.inkPrimary,
      surfaceContainerLowest: AppColors.bgLavender,
      outlineVariant: AppColors.borderSubtle,
    );

    const textTheme = TextTheme(
      headlineLarge: TextStyle(
        fontSize: 32,
        fontWeight: FontWeight.w800,
        color: AppColors.inkPrimary,
        letterSpacing: -0.5,
        height: 1.15,
      ),
      headlineMedium: TextStyle(
        fontSize: 24,
        fontWeight: FontWeight.w800,
        color: AppColors.inkPrimary,
        height: 1.2,
      ),
      titleMedium: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w700,
        color: AppColors.inkPrimary,
      ),
      bodyMedium: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        color: AppColors.inkSecondary,
        height: 1.4,
      ),
      labelMedium: TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w700,
        color: AppColors.primaryPurple,
      ),
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: AppColors.bgLavender,
      textTheme: textTheme,
    );
  }
}