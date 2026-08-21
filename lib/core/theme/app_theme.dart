import 'package:flutter/material.dart';

class AppTheme {
  AppTheme._();

  // ─────────────────────────────────────────────
  // Brand Colors
  // ─────────────────────────────────────────────

  static const Color primary = Color(0xFF4F46E5);
  static const Color primaryDark = Color(0xFF3730A3);
  static const Color primaryLight = Color(0xFFE0E7FF);

  static const Color secondary = Color(0xFF0891B2);
  static const Color secondaryLight = Color(0xFFCFFAFE);

  // ─────────────────────────────────────────────
  // Background / Surface
  // ─────────────────────────────────────────────

  static const Color background = Color(0xFFF8FAFC);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceVariant = Color(0xFFF1F5F9);
  static const Color surfaceMuted = Color(0xFFF8FAFC);

  // ─────────────────────────────────────────────
  // Text
  // ─────────────────────────────────────────────

  static const Color textPrimary = Color(0xFF0F172A);
  static const Color textSecondary = Color(0xFF475569);
  static const Color textMuted = Color(0xFF94A3B8);
  static const Color textOnPrimary = Color(0xFFFFFFFF);

  // ─────────────────────────────────────────────
  // Borders / Dividers
  // ─────────────────────────────────────────────

  static const Color border = Color(0xFFE2E8F0);
  static const Color borderLight = Color(0xFFF1F5F9);
  static const Color divider = Color(0xFFE2E8F0);

  // ─────────────────────────────────────────────
  // Semantic Colors
  // ─────────────────────────────────────────────

  static const Color success = Color(0xFF16A34A);
  static const Color successLight = Color(0xFFDCFCE7);

  static const Color error = Color(0xFFDC2626);
  static const Color errorLight = Color(0xFFFEE2E2);

  static const Color warning = Color(0xFFD97706);
  static const Color warningLight = Color(0xFFFEF3C7);

  static const Color info = Color(0xFF0284C7);
  static const Color infoLight = Color(0xFFE0F2FE);

  // ─────────────────────────────────────────────
  // Resource Colors
  // ─────────────────────────────────────────────

  static const Color postColor = Color(0xFF4F46E5);
  static const Color commentColor = Color(0xFF7C3AED);
  static const Color albumColor = Color(0xFF0891B2);
  static const Color photoColor = Color(0xFFDB2777);
  static const Color todoColor = Color(0xFF16A34A);
  static const Color userColor = Color(0xFFEA580C);

  // ─────────────────────────────────────────────
  // Theme
  // ─────────────────────────────────────────────

  static ThemeData get lightTheme {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: primary,
      brightness: Brightness.light,
    ).copyWith(
      primary: primary,
      onPrimary: textOnPrimary,
      primaryContainer: primaryLight,
      onPrimaryContainer: primaryDark,

      secondary: secondary,
      onSecondary: Colors.white,
      secondaryContainer: secondaryLight,
      onSecondaryContainer: const Color(0xFF164E63),

      surface: surface,
      onSurface: textPrimary,

      error: error,
      onError: Colors.white,
      errorContainer: errorLight,
      onErrorContainer: const Color(0xFF7F1D1D),

      outline: border,
      outlineVariant: borderLight,

      surfaceContainerLowest: Colors.white,
      surfaceContainerLow: surfaceMuted,
      surfaceContainer: surfaceVariant,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,

      colorScheme: colorScheme,

      scaffoldBackgroundColor: background,

      fontFamily: 'Inter',

      // ─────────────────────────────────────────
      // App Bar
      // ─────────────────────────────────────────

      appBarTheme: const AppBarTheme(
        backgroundColor: background,
        foregroundColor: textPrimary,
        elevation: 0,
        scrolledUnderElevation: 0.5,
        centerTitle: false,

        titleTextStyle: TextStyle(
          color: textPrimary,
          fontSize: 21,
          fontWeight: FontWeight.w700,
          letterSpacing: -0.3,
        ),

        iconTheme: IconThemeData(
          color: textPrimary,
          size: 22,
        ),
      ),

      // ─────────────────────────────────────────
      // Card
      // ─────────────────────────────────────────

      cardTheme: CardThemeData(
        color: surface,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: const BorderSide(
            color: border,
            width: 1,
          ),
        ),
      ),

      // ─────────────────────────────────────────
      // Divider
      // ─────────────────────────────────────────

      dividerTheme: const DividerThemeData(
        color: divider,
        thickness: 1,
        space: 1,
      ),

      // ─────────────────────────────────────────
      // Input Fields
      // ─────────────────────────────────────────

      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: surface,

        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 15,
        ),

        hintStyle: const TextStyle(
          color: textMuted,
          fontSize: 14,
          fontWeight: FontWeight.w400,
        ),

        labelStyle: const TextStyle(
          color: textSecondary,
          fontSize: 14,
          fontWeight: FontWeight.w500,
        ),

        floatingLabelStyle: const TextStyle(
          color: primary,
          fontSize: 14,
          fontWeight: FontWeight.w600,
        ),

        prefixIconColor: textMuted,
        suffixIconColor: textMuted,

        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(
            color: border,
          ),
        ),

        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(
            color: border,
          ),
        ),

        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(
            color: primary,
            width: 1.5,
          ),
        ),

        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(
            color: error,
          ),
        ),

        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(
            color: error,
            width: 1.5,
          ),
        ),

        errorStyle: const TextStyle(
          color: error,
          fontSize: 12,
          fontWeight: FontWeight.w500,
        ),
      ),

      // ─────────────────────────────────────────
      // Elevated Button
      // ─────────────────────────────────────────

      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primary,
          foregroundColor: Colors.white,

          elevation: 0,

          minimumSize: const Size(0, 48),

          padding: const EdgeInsets.symmetric(
            horizontal: 22,
            vertical: 13,
          ),

          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),

          textStyle: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),

      // ─────────────────────────────────────────
      // Outlined Button
      // ─────────────────────────────────────────

      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: primary,

          minimumSize: const Size(0, 48),

          padding: const EdgeInsets.symmetric(
            horizontal: 20,
            vertical: 13,
          ),

          side: const BorderSide(
            color: border,
          ),

          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),

          textStyle: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),

      // ─────────────────────────────────────────
      // Text Button
      // ─────────────────────────────────────────

      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: primary,

          padding: const EdgeInsets.symmetric(
            horizontal: 12,
            vertical: 10,
          ),

          textStyle: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),

      // ─────────────────────────────────────────
      // Floating Action Button
      // ─────────────────────────────────────────

      floatingActionButtonTheme:
          const FloatingActionButtonThemeData(
        backgroundColor: primary,
        foregroundColor: Colors.white,
        elevation: 3,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(
            Radius.circular(16),
          ),
        ),
      ),

      // ─────────────────────────────────────────
      // Navigation
      // ─────────────────────────────────────────

      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: surface,
        elevation: 3,

        height: 72,

        indicatorColor: primaryLight,

        labelTextStyle: WidgetStateProperty.resolveWith(
          (states) {
            if (states.contains(WidgetState.selected)) {
              return const TextStyle(
                color: primary,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              );
            }

            return const TextStyle(
              color: textMuted,
              fontSize: 12,
              fontWeight: FontWeight.w500,
            );
          },
        ),
      ),

      // ─────────────────────────────────────────
      // Chip
      // ─────────────────────────────────────────

      chipTheme: ChipThemeData(
        backgroundColor: surfaceVariant,
        selectedColor: primaryLight,

        side: const BorderSide(
          color: border,
        ),

        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),

        labelStyle: const TextStyle(
          color: textSecondary,
          fontSize: 12,
          fontWeight: FontWeight.w500,
        ),

        padding: const EdgeInsets.symmetric(
          horizontal: 8,
          vertical: 6,
        ),
      ),

      // ─────────────────────────────────────────
      // Dialog
      // ─────────────────────────────────────────

      dialogTheme: DialogThemeData(
        backgroundColor: surface,
        elevation: 8,

        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),

        titleTextStyle: const TextStyle(
          color: textPrimary,
          fontSize: 20,
          fontWeight: FontWeight.w700,
        ),

        contentTextStyle: const TextStyle(
          color: textSecondary,
          fontSize: 14,
          height: 1.5,
        ),
      ),

      // ─────────────────────────────────────────
      // SnackBar
      // ─────────────────────────────────────────

      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,

        backgroundColor: textPrimary,
        contentTextStyle: const TextStyle(
          color: Colors.white,
          fontSize: 14,
          fontWeight: FontWeight.w500,
        ),

        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),

        insetPadding: const EdgeInsets.all(16),
      ),

      // ─────────────────────────────────────────
      // Progress Indicator
      // ─────────────────────────────────────────

      progressIndicatorTheme: const ProgressIndicatorThemeData(
        color: primary,
        circularTrackColor: primaryLight,
      ),

      // ─────────────────────────────────────────
      // List Tiles
      // ─────────────────────────────────────────

      listTileTheme: const ListTileThemeData(
        tileColor: surface,
        iconColor: textSecondary,

        titleTextStyle: TextStyle(
          color: textPrimary,
          fontSize: 15,
          fontWeight: FontWeight.w600,
        ),

        subtitleTextStyle: TextStyle(
          color: textSecondary,
          fontSize: 13,
        ),

        contentPadding: EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 4,
        ),
      ),

      // ─────────────────────────────────────────
      // Switch
      // ─────────────────────────────────────────

      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith(
          (states) {
            if (states.contains(WidgetState.selected)) {
              return Colors.white;
            }

            return textMuted;
          },
        ),
        trackColor: WidgetStateProperty.resolveWith(
          (states) {
            if (states.contains(WidgetState.selected)) {
              return success;
            }

            return surfaceVariant;
          },
        ),
      ),

      // ─────────────────────────────────────────
      // Checkbox
      // ─────────────────────────────────────────

      checkboxTheme: CheckboxThemeData(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(5),
        ),

        fillColor: WidgetStateProperty.resolveWith(
          (states) {
            if (states.contains(WidgetState.selected)) {
              return success;
            }

            return Colors.transparent;
          },
        ),

        side: const BorderSide(
          color: border,
          width: 1.5,
        ),
      ),
    );
  }
}
