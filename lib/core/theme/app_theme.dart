import 'package:flutter/material.dart';

import 'app_colors.dart';

abstract final class AppTheme {
  static const _sans = 'Manrope';
  static const _serif = 'PlayfairDisplay';

  static ThemeData get dark {
    final base = ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      fontFamily: _sans,
      scaffoldBackgroundColor: AppColors.background,
      colorScheme: const ColorScheme.dark(
        primary: AppColors.accent,
        onPrimary: AppColors.onAccent,
        secondary: AppColors.inkSecondary,
        onSecondary: AppColors.background,
        surface: AppColors.surface,
        onSurface: AppColors.ink,
        error: AppColors.danger,
        onError: AppColors.ink,
        outline: AppColors.stroke,
      ),
    );

    final textTheme = base.textTheme.apply(
      fontFamily: _sans,
      bodyColor: AppColors.ink,
      displayColor: AppColors.ink,
    );

    return base.copyWith(
      textTheme: textTheme.copyWith(
        displayLarge: const TextStyle(
          fontFamily: _serif,
          fontSize: 52,
          height: 1.04,
          letterSpacing: -1.4,
          fontWeight: FontWeight.w500,
          color: AppColors.ink,
        ),
        displayMedium: const TextStyle(
          fontFamily: _serif,
          fontSize: 40,
          height: 1.08,
          letterSpacing: -1,
          fontWeight: FontWeight.w500,
          color: AppColors.ink,
        ),
        displaySmall: const TextStyle(
          fontFamily: _serif,
          fontSize: 32,
          height: 1.12,
          letterSpacing: -0.6,
          fontWeight: FontWeight.w500,
          color: AppColors.ink,
        ),
        headlineLarge: const TextStyle(
          fontFamily: _serif,
          fontSize: 30,
          height: 1.16,
          letterSpacing: -0.5,
          fontWeight: FontWeight.w500,
          color: AppColors.ink,
        ),
        headlineMedium: const TextStyle(
          fontFamily: _serif,
          fontSize: 26,
          height: 1.2,
          letterSpacing: -0.3,
          fontWeight: FontWeight.w500,
          color: AppColors.ink,
        ),
        headlineSmall: const TextStyle(
          fontFamily: _serif,
          fontSize: 22,
          height: 1.22,
          letterSpacing: -0.2,
          fontWeight: FontWeight.w500,
          color: AppColors.ink,
        ),
        titleLarge: const TextStyle(
          fontFamily: _sans,
          fontSize: 19,
          height: 1.32,
          letterSpacing: -0.2,
          fontWeight: FontWeight.w700,
          color: AppColors.ink,
        ),
        titleMedium: const TextStyle(
          fontFamily: _sans,
          fontSize: 16,
          height: 1.35,
          letterSpacing: -0.1,
          fontWeight: FontWeight.w600,
          color: AppColors.ink,
        ),
        titleSmall: const TextStyle(
          fontFamily: _sans,
          fontSize: 14,
          height: 1.35,
          fontWeight: FontWeight.w600,
          color: AppColors.ink,
        ),
        bodyLarge: const TextStyle(
          fontFamily: _sans,
          fontSize: 16,
          height: 1.6,
          fontWeight: FontWeight.w400,
          color: AppColors.inkSecondary,
        ),
        bodyMedium: const TextStyle(
          fontFamily: _sans,
          fontSize: 14,
          height: 1.55,
          fontWeight: FontWeight.w400,
          color: AppColors.inkSecondary,
        ),
        bodySmall: const TextStyle(
          fontFamily: _sans,
          fontSize: 12,
          height: 1.45,
          letterSpacing: 0.1,
          fontWeight: FontWeight.w500,
          color: AppColors.inkMuted,
        ),
        labelLarge: const TextStyle(
          fontFamily: _sans,
          fontSize: 13,
          height: 1.2,
          letterSpacing: 0.2,
          fontWeight: FontWeight.w700,
          color: AppColors.ink,
        ),
        labelSmall: const TextStyle(
          fontFamily: _sans,
          fontSize: 10,
          height: 1.2,
          letterSpacing: 1.6,
          fontWeight: FontWeight.w700,
          color: AppColors.inkMuted,
        ),
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        iconTheme: IconThemeData(color: AppColors.ink),
        titleTextStyle: TextStyle(
          fontFamily: _sans,
          fontSize: 17,
          fontWeight: FontWeight.w700,
          color: AppColors.ink,
        ),
      ),
      dividerTheme: const DividerThemeData(
        color: AppColors.strokeSoft,
        thickness: 1,
        space: 1,
      ),
      iconTheme: const IconThemeData(
        color: AppColors.ink,
        size: 22,
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: AppColors.surfaceHigh,
        contentTextStyle: const TextStyle(
          fontFamily: _sans,
          fontSize: 13.5,
          fontWeight: FontWeight.w500,
          color: AppColors.ink,
        ),
        behavior: SnackBarBehavior.floating,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
          side: const BorderSide(color: AppColors.stroke),
        ),
        insetPadding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
      ),
      bottomSheetTheme: const BottomSheetThemeData(
        backgroundColor: Colors.transparent,
        surfaceTintColor: Colors.transparent,
      ),
      splashFactory: InkSparkle.splashFactory,
      visualDensity: VisualDensity.standard,
    );
  }
}
