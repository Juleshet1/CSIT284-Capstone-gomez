import 'package:flutter/material.dart';

class AppColors {
  static const forest = Color(0xFF3E503C);
  static const sage = Color(0xFF7F886A);
  static const cream = Color(0xFFF3ECDB);
  static const orange = Color(0xFFFF6F3D);

  static const surface = Color(0xFFFBF8F0);
  static const sageLight = Color(0xFFE2E5D6);
  static const border = Color(0xFFDDD5BF);
  static const ink = Color(0xFF26301F);
  static const inkSoft = Color(0xFF5C6551);
  static const orangeDark = Color(0xFFB8431A);
  static const orangeLight = Color(0xFFFFE2D6);
}

class AppTheme {
  static ThemeData get light {
    const scheme = ColorScheme(
      brightness: Brightness.light,
      primary: AppColors.forest,
      onPrimary: AppColors.cream,
      primaryContainer: AppColors.sageLight,
      onPrimaryContainer: AppColors.forest,
      secondary: AppColors.sage,
      onSecondary: Colors.white,
      secondaryContainer: AppColors.sageLight,
      onSecondaryContainer: AppColors.forest,
      tertiary: AppColors.orange,
      onTertiary: AppColors.ink,
      tertiaryContainer: AppColors.orangeLight,
      onTertiaryContainer: AppColors.orangeDark,
      error: Color(0xFFB3261E),
      onError: Colors.white,
      errorContainer: Color(0xFFF9DEDC),
      onErrorContainer: Color(0xFF410E0B),
      surface: AppColors.surface,
      onSurface: AppColors.ink,
      onSurfaceVariant: AppColors.inkSoft,
      outline: AppColors.sage,
      outlineVariant: AppColors.border,
      surfaceContainerLowest: AppColors.cream,
      surfaceContainerHighest: Color(0xFFEAE3CD),
    );

    final radius = BorderRadius.circular(12);
    OutlineInputBorder inputBorder(Color color, [double width = 1]) =>
        OutlineInputBorder(
          borderRadius: radius,
          borderSide: BorderSide(color: color, width: width),
        );

    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: AppColors.cream,
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.forest,
        foregroundColor: AppColors.cream,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleTextStyle: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: AppColors.cream,
        ),
      ),
      cardTheme: CardThemeData(
        color: AppColors.surface,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: const BorderSide(color: AppColors.border),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.surface,
        border: inputBorder(AppColors.border),
        enabledBorder: inputBorder(AppColors.border),
        focusedBorder: inputBorder(AppColors.forest, 1.5),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: const Size(0, 44),
          shape: RoundedRectangleBorder(borderRadius: radius),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          minimumSize: const Size(0, 44),
          foregroundColor: AppColors.forest,
          side: const BorderSide(color: AppColors.sage),
          shape: RoundedRectangleBorder(borderRadius: radius),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: AppColors.surface,
        surfaceTintColor: Colors.transparent,
        indicatorColor: AppColors.orangeLight,
        labelTextStyle: WidgetStateProperty.resolveWith(
          (states) => TextStyle(
            fontSize: 12,
            fontWeight: states.contains(WidgetState.selected)
                ? FontWeight.w700
                : FontWeight.w500,
            color: states.contains(WidgetState.selected)
                ? AppColors.forest
                : AppColors.inkSoft,
          ),
        ),
        iconTheme: WidgetStateProperty.resolveWith(
          (states) => IconThemeData(
            color: states.contains(WidgetState.selected)
                ? AppColors.forest
                : AppColors.inkSoft,
          ),
        ),
      ),
      navigationRailTheme: const NavigationRailThemeData(
        backgroundColor: AppColors.surface,
        indicatorColor: AppColors.orangeLight,
        selectedIconTheme: IconThemeData(color: AppColors.forest),
        unselectedIconTheme: IconThemeData(color: AppColors.inkSoft),
        selectedLabelTextStyle: TextStyle(
          color: AppColors.forest,
          fontWeight: FontWeight.w700,
          fontSize: 12,
        ),
        unselectedLabelTextStyle: TextStyle(
          color: AppColors.inkSoft,
          fontSize: 12,
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: AppColors.forest,
        contentTextStyle: const TextStyle(color: AppColors.cream),
        shape: RoundedRectangleBorder(borderRadius: radius),
      ),
    );
  }
}