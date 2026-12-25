
import 'package:material_ui/material_ui.dart';

abstract final class AppColors {
  static const Color creamBackground = Color(0xFFF9F7F2);
  static const Color surfaceWhite = Color(0xFFFFFFFF);
  static const Color mintSoft = Color(0xFFD6F3E5);
  static const Color mintPill = Color(0xFFCFEEDF);
  static const Color forestDark = Color(0xFF164A36);
  static const Color inkPrimary = Color(0xFF132A21);
  static const Color inkSecondary = Color(0xFF4B5D55);
  static const Color warmYellow = Color(0xFFFCE29C);
  static const Color lavenderSoft = Color(0xFFE7E2F8);
  static const Color borderSubtle = Color(0xFFE3E7E4);
}

abstract final class AppTheme {
  static ThemeData get light {
    const colorScheme = ColorScheme(
      brightness: Brightness.light,
      primary: AppColors.forestDark,
      onPrimary: Colors.white,
      secondary: AppColors.mintSoft,
      onSecondary: AppColors.inkPrimary,
      error: Color(0xFFB3261E),
      onError: Colors.white,
      surface: AppColors.surfaceWhite,
      onSurface: AppColors.inkPrimary,
      surfaceContainerLowest: AppColors.creamBackground,
      outlineVariant: AppColors.borderSubtle,
    );

    const textTheme = TextTheme(
      headlineMedium: TextStyle(
        fontSize: 24,
        fontWeight: FontWeight.w700,
        color: AppColors.inkPrimary,
        height: 1.2,
      ),
      titleMedium: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w600,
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
        fontWeight: FontWeight.w600,
        color: AppColors.forestDark,
      ),
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: AppColors.creamBackground,
      textTheme: textTheme,
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: AppColors.surfaceWhite,
        indicatorColor: AppColors.mintPill,
        height: 72,
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return TextStyle(
            fontSize: 12,
            fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
            color: selected ? AppColors.forestDark : AppColors.inkSecondary,
          );
        }),
        iconTheme: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return IconThemeData(
            size: 22,
            color: selected ? AppColors.forestDark : AppColors.inkSecondary,
          );
        }),
      ),
    );
  }
}