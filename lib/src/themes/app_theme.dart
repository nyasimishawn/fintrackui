import 'package:flutter/material.dart';
import 'package:fintrack/src/themes/color_scheme.dart';
import 'package:fintrack/src/themes/text_theme.dart';
import 'package:fintrack/src/themes/button_theme.dart';
import 'package:fintrack/src/themes/input_theme.dart';

class AppTheme {
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      colorScheme: AppColorScheme.lightColorScheme,
      scaffoldBackgroundColor: AppColorScheme.lightColorScheme.background,
      appBarTheme: AppBarTheme(
        backgroundColor: AppColorScheme.lightColorScheme.surface,
        foregroundColor: AppColorScheme.lightColorScheme.onSurface,
        elevation: 0,
        centerTitle: false,
        titleTextStyle: AppTextTheme.titleLarge.copyWith(
          fontWeight: FontWeight.w700,
        ),
      ),
      textTheme: AppTextTheme.textTheme,
      primaryTextTheme: AppTextTheme.primaryTextTheme,
      iconTheme: IconThemeData(
        color: AppColorScheme.lightColorScheme.onSurfaceVariant,
      ),
      dividerTheme: DividerThemeData(
        color: AppColorScheme.lightColorScheme.outline.withOpacity(0.3),
        thickness: 1,
        space: 1,
      ),
      cardTheme: CardThemeData(
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        color: AppColorScheme.lightColorScheme.surface,
        shadowColor: AppColorScheme.lightColorScheme.shadow.withOpacity(0.1),
        margin: EdgeInsets.zero,
        clipBehavior: Clip.antiAlias,
      ),
      inputDecorationTheme: AppInputTheme.lightInputDecorationTheme,
      elevatedButtonTheme: AppButtonTheme.elevatedButtonTheme,
      textButtonTheme: AppButtonTheme.textButtonTheme,
      outlinedButtonTheme: AppButtonTheme.outlinedButtonTheme,
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: AppColorScheme.lightColorScheme.primary,
        foregroundColor: AppColorScheme.lightColorScheme.onPrimary,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
      ),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: AppColorScheme.lightColorScheme.surface,
        selectedItemColor: AppColorScheme.lightColorScheme.primary,
        unselectedItemColor: AppColorScheme.lightColorScheme.onSurfaceVariant,
        elevation: 4,
        type: BottomNavigationBarType.fixed,
      ),
      tabBarTheme: TabBarThemeData( // ✅ FIXED
        indicator: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          color: AppColorScheme.lightColorScheme.primary,
        ),
        labelColor: AppColorScheme.lightColorScheme.onPrimary,
        unselectedLabelColor: AppColorScheme.lightColorScheme.onSurfaceVariant,
        indicatorSize: TabBarIndicatorSize.tab,
      ),
      dialogTheme: DialogThemeData( // ✅ FIXED
        backgroundColor: AppColorScheme.lightColorScheme.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        elevation: 4,
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: AppColorScheme.lightColorScheme.inverseSurface,
        contentTextStyle: AppTextTheme.bodyMedium.copyWith(
          color: AppColorScheme.lightColorScheme.onInverseSurface,
        ),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
      ),
    );
  }

  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: AppColorScheme.darkColorScheme,
      scaffoldBackgroundColor: AppColorScheme.darkColorScheme.background,
      appBarTheme: AppBarTheme(
        backgroundColor: AppColorScheme.darkColorScheme.surface,
        foregroundColor: AppColorScheme.darkColorScheme.onSurface,
        elevation: 0,
        centerTitle: false,
        titleTextStyle: AppTextTheme.titleLarge.copyWith(
          fontWeight: FontWeight.w700,
        ),
      ),
      textTheme: AppTextTheme.textTheme,
      primaryTextTheme: AppTextTheme.primaryTextTheme,
      iconTheme: IconThemeData(
        color: AppColorScheme.darkColorScheme.onSurfaceVariant,
      ),
      dividerTheme: DividerThemeData(
        color: AppColorScheme.darkColorScheme.outline.withOpacity(0.3),
        thickness: 1,
        space: 1,
      ),
      cardTheme: CardThemeData(
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        color: AppColorScheme.darkColorScheme.surface,
        shadowColor: AppColorScheme.darkColorScheme.shadow.withOpacity(0.3),
        margin: EdgeInsets.zero,
        clipBehavior: Clip.antiAlias,
      ),
      inputDecorationTheme: AppInputTheme.darkInputDecorationTheme,
      elevatedButtonTheme: AppButtonTheme.elevatedButtonTheme,
      textButtonTheme: AppButtonTheme.textButtonTheme,
      outlinedButtonTheme: AppButtonTheme.outlinedButtonTheme,
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: AppColorScheme.darkColorScheme.primary,
        foregroundColor: AppColorScheme.darkColorScheme.onPrimary,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
      ),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: AppColorScheme.darkColorScheme.surface,
        selectedItemColor: AppColorScheme.darkColorScheme.primary,
        unselectedItemColor: AppColorScheme.darkColorScheme.onSurfaceVariant,
        elevation: 4,
        type: BottomNavigationBarType.fixed,
      ),
      tabBarTheme: TabBarThemeData( // ✅ FIXED
        indicator: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          color: AppColorScheme.darkColorScheme.primary,
        ),
        labelColor: AppColorScheme.darkColorScheme.onPrimary,
        unselectedLabelColor: AppColorScheme.darkColorScheme.onSurfaceVariant,
        indicatorSize: TabBarIndicatorSize.tab,
      ),
      dialogTheme: DialogThemeData( // ✅ FIXED
        backgroundColor: AppColorScheme.darkColorScheme.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        elevation: 4,
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: AppColorScheme.darkColorScheme.inverseSurface,
        contentTextStyle: AppTextTheme.bodyMedium.copyWith(
          color: AppColorScheme.darkColorScheme.onInverseSurface,
        ),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
      ),
    );
  }
}
