import 'package:flutter/material.dart';

// Norix Color Palette
class NorixColors {
  // Primary Brand Colors
  static const Color primary = Color(0xFF2A8A8C); // Teal
  static const Color primaryHover = Color(0xFF238085);
  static const Color primaryDark = Color(0xFF1f6a6c);
  static const Color primaryLight = Color(0xFF2A8A8C);

  // Secondary (Employer/Indigo)
  static const Color secondary = Color(0xFF4C3DFF);
  static const Color secondaryHover = Color(0xFF3F34CC);

  // Semantic Colors
  static const Color success = Color(0xFF10b981);
  static const Color successLight = Color(0xFFd1fae5);
  static const Color warning = Color(0xFFf59e0b);
  static const Color warningLight = Color(0xFFfef3c7);
  static const Color error = Color(0xFFef4444);
  static const Color errorLight = Color(0xFFfee2e2);

  // Neutral Colors
  static const Color background = Color(0xFFffffff);
  static const Color surface = Color(0xFFf8fafc);
  static const Color surfaceSecondary = Color(0xFFf0f1ff);
  static const Color textPrimary = Color(0xFF1e293b);
  static const Color textSecondary = Color(0xFF64748b);
  static const Color textMuted = Color(0xFF94a3b8);
  static const Color border = Color(0xFFe2e8f0);
  static const Color borderLight = Color(0xFFf1f5f9);

  // Opacity Variants
  static Color primaryWithOpacity(double opacity) => primary.withValues(alpha: opacity);
  static Color secondaryWithOpacity(double opacity) => secondary.withValues(alpha: opacity);
}

// Typography
class NorixTypography {
  static const String fontFamily = 'Inter';

  static const TextStyle heading1 = TextStyle(
    fontSize: 28,
    fontWeight: FontWeight.bold,
    fontFamily: fontFamily,
    color: NorixColors.textPrimary,
    height: 1.2,
  );

  static const TextStyle heading2 = TextStyle(
    fontSize: 22,
    fontWeight: FontWeight.w600,
    fontFamily: fontFamily,
    color: NorixColors.textPrimary,
    height: 1.3,
  );

  static const TextStyle heading3 = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w600,
    fontFamily: fontFamily,
    color: NorixColors.textPrimary,
    height: 1.4,
  );

  static const TextStyle bodyLarge = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.normal,
    fontFamily: fontFamily,
    color: NorixColors.textPrimary,
    height: 1.5,
  );

  static const TextStyle body = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.normal,
    fontFamily: fontFamily,
    color: NorixColors.textPrimary,
    height: 1.5,
  );

  static const TextStyle bodySmall = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.normal,
    fontFamily: fontFamily,
    color: NorixColors.textSecondary,
    height: 1.4,
  );

  static const TextStyle button = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    fontFamily: fontFamily,
    height: 1.2,
  );

  static const TextStyle caption = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w500,
    fontFamily: fontFamily,
    color: NorixColors.textMuted,
    height: 1.4,
  );
}

// Spacing Scale
class NorixSpacing {
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 16;
  static const double lg = 24;
  static const double xl = 32;
  static const double xxl = 48;
}

// Border Radius
class NorixBorderRadius {
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 24;
}

// Shadows
class NorixShadows {
  static const BoxShadow sm = BoxShadow(
    color: Color(0x0D000000),
    blurRadius: 4,
    offset: Offset(0, 2),
  );

  static const BoxShadow md = BoxShadow(
    color: Color(0x14000000),
    blurRadius: 8,
    offset: Offset(0, 4),
  );

  static const BoxShadow lg = BoxShadow(
    color: Color(0x1A000000),
    blurRadius: 16,
    offset: Offset(0, 8),
  );
}

// Button Styles
class NorixButtonStyles {
  static ButtonStyle primary = ElevatedButton.styleFrom(
    backgroundColor: NorixColors.primary,
    foregroundColor: Colors.white,
    elevation: 0,
    shadowColor: Colors.transparent,
    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(NorixBorderRadius.md),
    ),
    textStyle: NorixTypography.button,
  );

  static ButtonStyle primaryHover = ElevatedButton.styleFrom(
    backgroundColor: NorixColors.primaryHover,
    foregroundColor: Colors.white,
    elevation: 0,
    shadowColor: Colors.transparent,
    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(NorixBorderRadius.md),
    ),
    textStyle: NorixTypography.button,
  );

  static ButtonStyle secondary = OutlinedButton.styleFrom(
    foregroundColor: NorixColors.primary,
    side: const BorderSide(color: NorixColors.primary, width: 1.5),
    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(NorixBorderRadius.md),
    ),
    textStyle: NorixTypography.button,
  );

  static ButtonStyle ghost = TextButton.styleFrom(
    foregroundColor: NorixColors.textSecondary,
    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(NorixBorderRadius.md),
    ),
    textStyle: NorixTypography.button,
  );
}

// Card Styles
class NorixCardStyles {
  static BoxDecoration card = BoxDecoration(
    color: NorixColors.background,
    borderRadius: BorderRadius.circular(NorixBorderRadius.lg),
    border: Border.all(color: NorixColors.border, width: 1),
    boxShadow: [NorixShadows.sm],
  );

  static BoxDecoration cardElevated = BoxDecoration(
    color: NorixColors.background,
    borderRadius: BorderRadius.circular(NorixBorderRadius.lg),
    border: Border.all(color: NorixColors.border, width: 1),
    boxShadow: [NorixShadows.md],
  );
}

// Input Decoration
class NorixInputDecorations {
  static InputDecoration primary = InputDecoration(
    filled: true,
    fillColor: NorixColors.surface,
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(NorixBorderRadius.md),
      borderSide: const BorderSide(color: NorixColors.border, width: 1),
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(NorixBorderRadius.md),
      borderSide: const BorderSide(color: NorixColors.border, width: 1),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(NorixBorderRadius.md),
      borderSide: const BorderSide(color: NorixColors.primary, width: 2),
    ),
    errorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(NorixBorderRadius.md),
      borderSide: const BorderSide(color: NorixColors.error, width: 1),
    ),
    focusedErrorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(NorixBorderRadius.md),
      borderSide: const BorderSide(color: NorixColors.error, width: 2),
    ),
    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
    hintStyle: NorixTypography.body.copyWith(color: NorixColors.textMuted),
    labelStyle: NorixTypography.body.copyWith(color: NorixColors.textSecondary),
    errorStyle: NorixTypography.bodySmall.copyWith(color: NorixColors.error),
  );
}

// Theme Data
class NorixTheme {
  static ThemeData get lightTheme {
    return ThemeData(
      fontFamily: NorixTypography.fontFamily,
      primaryColor: NorixColors.primary,
      scaffoldBackgroundColor: NorixColors.surface,
      colorScheme: const ColorScheme.light(
        primary: NorixColors.primary,
        secondary: NorixColors.secondary,
        surface: NorixColors.background,
        error: NorixColors.error,
      ),
      textTheme: TextTheme(
        headlineLarge: NorixTypography.heading1,
        headlineMedium: NorixTypography.heading2,
        headlineSmall: NorixTypography.heading3,
        bodyLarge: NorixTypography.bodyLarge,
        bodyMedium: NorixTypography.body,
        bodySmall: NorixTypography.bodySmall,
        labelLarge: NorixTypography.button,
        labelSmall: NorixTypography.caption,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(style: NorixButtonStyles.primary),
      outlinedButtonTheme: OutlinedButtonThemeData(style: NorixButtonStyles.secondary),
      textButtonTheme: TextButtonThemeData(style: NorixButtonStyles.ghost),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: NorixColors.surface,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(NorixBorderRadius.md),
          borderSide: const BorderSide(color: NorixColors.border, width: 1),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(NorixBorderRadius.md),
          borderSide: const BorderSide(color: NorixColors.border, width: 1),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(NorixBorderRadius.md),
          borderSide: const BorderSide(color: NorixColors.primary, width: 2),
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: NorixColors.background,
        foregroundColor: NorixColors.textPrimary,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
      ),
    );
  }
}
