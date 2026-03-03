import 'package:flutter/material.dart';

class ThemeConfig {
  // Light Theme Colors
  static const Color primaryColor = Color(0xFF2563EB);
  static const Color primaryLight = Color(0xFF3B82F6);
  static const Color primaryDark = Color(0xFF1D4ED8);

  static const Color secondaryColor = Color(0xFF8B5CF6);
  static const Color secondaryLight = Color(0xFFA78BFA);
  static const Color secondaryDark = Color(0xFF7C3AED);

  static const Color accentColor = Color(0xFF10B981);
  static const Color errorColor = Color(0xFFEF4444);
  static const Color warningColor = Color(0xFFF59E0B);
  static const Color successColor = Color(0xFF10B981);
  static const Color infoColor = Color(0xFF3B82F6);

  // Neutral Colors
  static const Color backgroundColor = Color(0xFFF8FAFC);
  static const Color surfaceColor = Color(0xFFFFFFFF);
  static const Color onBackground = Color(0xFF0F172A);
  static const Color onSurface = Color(0xFF0F172A);

  // Text Colors
  static const Color textPrimary = Color(0xFF0F172A);
  static const Color textSecondary = Color(0xFF64748B);
  static const Color textDisabled = Color(0xFF94A3B8);
  static const Color textHint = Color(0xFFCBD5E1);

  // Border Colors
  static const Color borderColor = Color(0xFFE2E8F0);
  static const Color borderLight = Color(0xFFF1F5F9);
  static const Color borderDark = Color(0xFFCBD5E1);

  // Semantic Colors
  static const Color incomeColor = Color(0xFF10B981);
  static const Color expenseColor = Color(0xFFEF4444);
  static const Color transferColor = Color(0xFF8B5CF6);
  static const Color savingsColor = Color(0xFF06B6D4);

  // Chart Colors
  static const List<Color> chartColors = [
    Color(0xFF2563EB),
    Color(0xFF8B5CF6),
    Color(0xFF10B981),
    Color(0xFFF59E0B),
    Color(0xFFEF4444),
    Color(0xFF06B6D4),
    Color(0xFFF97316),
    Color(0xFF84CC16),
  ];

  // Dark Theme Colors
  static const Color darkPrimaryColor = Color(0xFF3B82F6);
  static const Color darkBackgroundColor = Color(0xFF0F172A);
  static const Color darkSurfaceColor = Color(0xFF1E293B);
  static const Color darkOnBackground = Color(0xFFF1F5F9);
  static const Color darkOnSurface = Color(0xFFF1F5F9);
  static const Color darkTextPrimary = Color(0xFFF1F5F9);
  static const Color darkTextSecondary = Color(0xFF94A3B8);
  static const Color darkBorderColor = Color(0xFF334155);

  // Spacing
  static const double spacingXS = 4.0;
  static const double spacingS = 8.0;
  static const double spacingM = 16.0;
  static const double spacingL = 24.0;
  static const double spacingXL = 32.0;
  static const double spacingXXL = 48.0;

  // Border Radius
  static const double borderRadiusS = 4.0;
  static const double borderRadiusM = 8.0;
  static const double borderRadiusL = 12.0;
  static const double borderRadiusXL = 16.0;
  static const double borderRadiusCircle = 50.0;

  // Shadows
  static const List<BoxShadow> shadowSmall = [
    BoxShadow(
      color: Color(0x0A000000),
      blurRadius: 2,
      offset: Offset(0, 1),
    ),
  ];

  static const List<BoxShadow> shadowMedium = [
    BoxShadow(
      color: Color(0x1A000000),
      blurRadius: 8,
      offset: Offset(0, 4),
    ),
  ];

  static const List<BoxShadow> shadowLarge = [
    BoxShadow(
      color: Color(0x33000000),
      blurRadius: 16,
      offset: Offset(0, 8),
    ),
  ];

  // Animation Durations
  static const Duration animationShort = Duration(milliseconds: 200);
  static const Duration animationMedium = Duration(milliseconds: 300);
  static const Duration animationLong = Duration(milliseconds: 500);

  // Typography Scale
  static const double fontSizeXS = 10.0;
  static const double fontSizeS = 12.0;
  static const double fontSizeM = 14.0;
  static const double fontSizeL = 16.0;
  static const double fontSizeXL = 18.0;
  static const double fontSizeXXL = 20.0;
  static const double fontSizeXXXL = 24.0;
  static const double fontSizeDisplayS = 32.0;
  static const double fontSizeDisplayM = 40.0;
  static const double fontSizeDisplayL = 48.0;

  // Icon Sizes
  static const double iconSizeXS = 16.0;
  static const double iconSizeS = 20.0;
  static const double iconSizeM = 24.0;
  static const double iconSizeL = 32.0;
  static const double iconSizeXL = 40.0;

  // Button Sizes
  static const double buttonHeightS = 36.0;
  static const double buttonHeightM = 44.0;
  static const double buttonHeightL = 52.0;

  // Input Field Sizes
  static const double inputHeightS = 40.0;
  static const double inputHeightM = 48.0;
  static const double inputHeightL = 56.0;
}

class ThemeTextStyles {
  static const String fontFamily = 'Inter';

  static TextStyle displayLarge({Color? color}) => TextStyle(
    fontFamily: fontFamily,
    fontSize: ThemeConfig.fontSizeDisplayL,
    fontWeight: FontWeight.bold,
    color: color ?? ThemeConfig.textPrimary,
  );

  static TextStyle displayMedium({Color? color}) => TextStyle(
    fontFamily: fontFamily,
    fontSize: ThemeConfig.fontSizeDisplayM,
    fontWeight: FontWeight.bold,
    color: color ?? ThemeConfig.textPrimary,
  );

  static TextStyle displaySmall({Color? color}) => TextStyle(
    fontFamily: fontFamily,
    fontSize: ThemeConfig.fontSizeDisplayS,
    fontWeight: FontWeight.bold,
    color: color ?? ThemeConfig.textPrimary,
  );

  static TextStyle headlineLarge({Color? color}) => TextStyle(
    fontFamily: fontFamily,
    fontSize: ThemeConfig.fontSizeXXXL,
    fontWeight: FontWeight.w600,
    color: color ?? ThemeConfig.textPrimary,
  );

  static TextStyle headlineMedium({Color? color}) => TextStyle(
    fontFamily: fontFamily,
    fontSize: ThemeConfig.fontSizeXXL,
    fontWeight: FontWeight.w600,
    color: color ?? ThemeConfig.textPrimary,
  );

  static TextStyle headlineSmall({Color? color}) => TextStyle(
    fontFamily: fontFamily,
    fontSize: ThemeConfig.fontSizeXL,
    fontWeight: FontWeight.w600,
    color: color ?? ThemeConfig.textPrimary,
  );

  static TextStyle titleLarge({Color? color}) => TextStyle(
    fontFamily: fontFamily,
    fontSize: ThemeConfig.fontSizeXL,
    fontWeight: FontWeight.w500,
    color: color ?? ThemeConfig.textPrimary,
  );

  static TextStyle titleMedium({Color? color}) => TextStyle(
    fontFamily: fontFamily,
    fontSize: ThemeConfig.fontSizeL,
    fontWeight: FontWeight.w500,
    color: color ?? ThemeConfig.textPrimary,
  );

  static TextStyle titleSmall({Color? color}) => TextStyle(
    fontFamily: fontFamily,
    fontSize: ThemeConfig.fontSizeM,
    fontWeight: FontWeight.w500,
    color: color ?? ThemeConfig.textPrimary,
  );

  static TextStyle bodyLarge({Color? color}) => TextStyle(
    fontFamily: fontFamily,
    fontSize: ThemeConfig.fontSizeL,
    fontWeight: FontWeight.normal,
    color: color ?? ThemeConfig.textPrimary,
  );

  static TextStyle bodyMedium({Color? color}) => TextStyle(
    fontFamily: fontFamily,
    fontSize: ThemeConfig.fontSizeM,
    fontWeight: FontWeight.normal,
    color: color ?? ThemeConfig.textPrimary,
  );

  static TextStyle bodySmall({Color? color}) => TextStyle(
    fontFamily: fontFamily,
    fontSize: ThemeConfig.fontSizeS,
    fontWeight: FontWeight.normal,
    color: color ?? ThemeConfig.textPrimary,
  );

  static TextStyle labelLarge({Color? color}) => TextStyle(
    fontFamily: fontFamily,
    fontSize: ThemeConfig.fontSizeM,
    fontWeight: FontWeight.w500,
    color: color ?? ThemeConfig.textSecondary,
  );

  static TextStyle labelMedium({Color? color}) => TextStyle(
    fontFamily: fontFamily,
    fontSize: ThemeConfig.fontSizeS,
    fontWeight: FontWeight.w500,
    color: color ?? ThemeConfig.textSecondary,
  );

  static TextStyle labelSmall({Color? color}) => TextStyle(
    fontFamily: fontFamily,
    fontSize: ThemeConfig.fontSizeXS,
    fontWeight: FontWeight.w500,
    color: color ?? ThemeConfig.textSecondary,
  );
}