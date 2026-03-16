import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../colors/appColors.dart';

/// Lumio Design System — Central Theme
/// Neo-Brutalist: high contrast, 2px borders, hard shadows, bold type.

// ─── Spacing Constants ─────────────────────────────────────────────────
class AppSpacing {
  static const double xs = 4.0;
  static const double sm = 8.0;
  static const double md = 12.0;
  static const double base = 16.0;
  static const double lg = 20.0;
  static const double xl = 24.0;
  static const double xxl = 32.0;
  static const double xxxl = 48.0;
  static const double containerPadding = 24.0;
}

// ─── Border Radius Constants ───────────────────────────────────────────
class AppRadius {
  static const double sm = 8.0;
  static const double md = 12.0;      // Base radius (--radius: 0.75rem)
  static const double button = 12.0;   // Button radius
  static const double buttonPink = 14.0;
  static const double card = 20.0;     // Card radius
  static const double input = 12.0;    // Input radius
  static const double pill = 100.0;    // Badge/tag radius
  static const double sheet = 28.0;    // Bottom sheet top radius

  static BorderRadius get cardRadius => BorderRadius.circular(card);
  static BorderRadius get buttonRadius => BorderRadius.circular(button);
  static BorderRadius get inputRadius => BorderRadius.circular(input);
  static BorderRadius get pillRadius => BorderRadius.circular(pill);
}

// ─── Shadow Definitions ────────────────────────────────────────────────
class AppShadows {
  /// Hard shadow — 3px offset, no blur (Neo-Brutalist signature)
  static List<BoxShadow> hardBlack({double offset = 3.0}) => [
    BoxShadow(
      color: AppColors.shadowBlack,
      offset: Offset(offset, offset),
      blurRadius: 0,
    ),
  ];

  /// Hard shadow — pink accent
  static List<BoxShadow> hardPink({double offset = 3.0}) => [
    BoxShadow(
      color: AppColors.shadowPink,
      offset: Offset(offset, offset),
      blurRadius: 0,
    ),
  ];

  /// Card shadow — 5px offset, no blur
  static List<BoxShadow> card = [
    const BoxShadow(
      color: AppColors.shadowBlack,
      offset: Offset(5, 5),
      blurRadius: 0,
    ),
  ];

  /// Elevated card shadow — 7px offset (hover state)
  static List<BoxShadow> cardHover = [
    const BoxShadow(
      color: AppColors.shadowBlack,
      offset: Offset(7, 7),
      blurRadius: 0,
    ),
  ];

  /// Subtle shadow — gentle elevation for surfaces
  static List<BoxShadow> subtle = [
    BoxShadow(
      color: AppColors.foreground.withOpacity(0.08),
      offset: const Offset(0, 2),
      blurRadius: 8,
    ),
  ];
}

// ─── Component Decoration Helpers ──────────────────────────────────────
class AppDecorations {
  /// Neo-Brutalist card
  static BoxDecoration card = BoxDecoration(
    color: AppColors.card,
    border: Border.all(color: AppColors.border, width: 2),
    borderRadius: AppRadius.cardRadius,
    boxShadow: AppShadows.card,
  );

  /// Neo-Brutalist bold button (dark bg + pink shadow)
  static BoxDecoration buttonBold = BoxDecoration(
    color: AppColors.foreground,
    border: Border.all(color: AppColors.border, width: 2),
    borderRadius: AppRadius.buttonRadius,
    boxShadow: AppShadows.hardPink(),
  );

  /// Neo-Brutalist pink button (pink bg + black shadow)
  static BoxDecoration buttonPink = BoxDecoration(
    color: AppColors.primary,
    border: Border.all(color: AppColors.border, width: 2),
    borderRadius: BorderRadius.circular(AppRadius.buttonPink),
    boxShadow: AppShadows.hardBlack(),
  );

  /// Input field
  static BoxDecoration input = BoxDecoration(
    color: AppColors.card,
    border: Border.all(color: AppColors.border, width: 2),
    borderRadius: AppRadius.inputRadius,
  );

  /// Input field focused
  static BoxDecoration inputFocused = BoxDecoration(
    color: AppColors.card,
    border: Border.all(color: AppColors.primary, width: 2),
    borderRadius: AppRadius.inputRadius,
  );
}

// ─── ThemeData ─────────────────────────────────────────────────────────
class AppTheme {
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,

      // Colors
      colorScheme: const ColorScheme.light(
        primary: AppColors.primary,
        onPrimary: AppColors.textOnPrimary,
        secondary: AppColors.secondary,
        onSecondary: AppColors.textOnPrimary,
        surface: AppColors.card,
        onSurface: AppColors.textPrimary,
        error: AppColors.error,
        onError: AppColors.textOnDark,
      ),
      scaffoldBackgroundColor: AppColors.background,
      canvasColor: AppColors.background,

      // Typography
      textTheme: GoogleFonts.interTextTheme().copyWith(
        displayLarge: GoogleFonts.spaceGrotesk(
          fontSize: 48, fontWeight: FontWeight.w700, color: AppColors.textPrimary,
        ),
        displayMedium: GoogleFonts.spaceGrotesk(
          fontSize: 36, fontWeight: FontWeight.w700, color: AppColors.textPrimary,
        ),
        displaySmall: GoogleFonts.spaceGrotesk(
          fontSize: 28, fontWeight: FontWeight.w700, color: AppColors.textPrimary,
        ),
        headlineLarge: GoogleFonts.spaceGrotesk(
          fontSize: 32, fontWeight: FontWeight.w700, color: AppColors.textPrimary,
        ),
        headlineMedium: GoogleFonts.spaceGrotesk(
          fontSize: 24, fontWeight: FontWeight.w700, color: AppColors.textPrimary,
        ),
        headlineSmall: GoogleFonts.spaceGrotesk(
          fontSize: 20, fontWeight: FontWeight.w700, color: AppColors.textPrimary,
        ),
        titleLarge: GoogleFonts.inter(
          fontSize: 18, fontWeight: FontWeight.w600, color: AppColors.textPrimary,
        ),
        titleMedium: GoogleFonts.inter(
          fontSize: 16, fontWeight: FontWeight.w600, color: AppColors.textPrimary,
        ),
        titleSmall: GoogleFonts.inter(
          fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.textPrimary,
        ),
        bodyLarge: GoogleFonts.inter(
          fontSize: 16, fontWeight: FontWeight.w400, color: AppColors.textPrimary,
        ),
        bodyMedium: GoogleFonts.inter(
          fontSize: 14, fontWeight: FontWeight.w400, color: AppColors.textSecondary,
        ),
        bodySmall: GoogleFonts.inter(
          fontSize: 13, fontWeight: FontWeight.w400, color: AppColors.textMuted,
        ),
        labelLarge: GoogleFonts.inter(
          fontSize: 15, fontWeight: FontWeight.w700, color: AppColors.textOnDark,
        ),
        labelMedium: GoogleFonts.inter(
          fontSize: 14, fontWeight: FontWeight.w500, color: AppColors.textPrimary,
        ),
        labelSmall: GoogleFonts.inter(
          fontSize: 12, fontWeight: FontWeight.w500, color: AppColors.textMuted,
        ),
      ),

      // AppBar
      appBarTheme: AppBarTheme(
        backgroundColor: AppColors.background,
        foregroundColor: AppColors.textPrimary,
        elevation: 0,
        centerTitle: false,
        titleTextStyle: GoogleFonts.spaceGrotesk(
          fontSize: 22, fontWeight: FontWeight.w700, color: AppColors.textPrimary,
        ),
      ),

      // Card
      cardTheme: CardThemeData(
        color: AppColors.card,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: AppRadius.cardRadius,
          side: const BorderSide(color: AppColors.border, width: 2),
        ),
      ),

      // Elevated Button
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.foreground,
          foregroundColor: AppColors.textOnDark,
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: AppRadius.buttonRadius,
            side: const BorderSide(color: AppColors.border, width: 2),
          ),
          textStyle: GoogleFonts.inter(
            fontSize: 15, fontWeight: FontWeight.w700,
          ),
        ),
      ),

      // Outlined Button
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.foreground,
          padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 14),
          side: const BorderSide(color: AppColors.border, width: 2),
          shape: RoundedRectangleBorder(
            borderRadius: AppRadius.buttonRadius,
          ),
          textStyle: GoogleFonts.inter(
            fontSize: 15, fontWeight: FontWeight.w700,
          ),
        ),
      ),

      // Text Button
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: AppColors.primary,
          textStyle: GoogleFonts.inter(
            fontSize: 14, fontWeight: FontWeight.w600,
          ),
        ),
      ),

      // Input Decoration
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.card,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        border: OutlineInputBorder(
          borderRadius: AppRadius.inputRadius,
          borderSide: const BorderSide(color: AppColors.border, width: 2),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: AppRadius.inputRadius,
          borderSide: const BorderSide(color: AppColors.border, width: 2),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: AppRadius.inputRadius,
          borderSide: const BorderSide(color: AppColors.primary, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: AppRadius.inputRadius,
          borderSide: const BorderSide(color: AppColors.error, width: 2),
        ),
        hintStyle: GoogleFonts.inter(
          fontSize: 15, fontWeight: FontWeight.w400, color: AppColors.textMuted,
        ),
        labelStyle: GoogleFonts.inter(
          fontSize: 14, fontWeight: FontWeight.w500, color: AppColors.textSecondary,
        ),
      ),

      // Bottom Navigation Bar
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: AppColors.card,
        selectedItemColor: AppColors.primary,
        unselectedItemColor: AppColors.textMuted,
        type: BottomNavigationBarType.fixed,
        elevation: 0,
      ),

      // Divider
      dividerTheme: const DividerThemeData(
        color: AppColors.divider,
        thickness: 1,
        space: 0,
      ),

      // Snackbar
      snackBarTheme: SnackBarThemeData(
        backgroundColor: AppColors.foreground,
        contentTextStyle: GoogleFonts.inter(
          fontSize: 14, fontWeight: FontWeight.w500, color: AppColors.textOnDark,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.md),
          side: const BorderSide(color: AppColors.border, width: 2),
        ),
        behavior: SnackBarBehavior.floating,
      ),

      // Dialog
      dialogTheme: DialogThemeData(
        backgroundColor: AppColors.card,
        shape: RoundedRectangleBorder(
          borderRadius: AppRadius.cardRadius,
          side: const BorderSide(color: AppColors.border, width: 2),
        ),
      ),

      // Bottom Sheet
      bottomSheetTheme: const BottomSheetThemeData(
        backgroundColor: AppColors.card,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(AppRadius.sheet),
          ),
        ),
      ),

      // Switch
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) return AppColors.card;
          return AppColors.textMuted;
        }),
        trackColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) return AppColors.primary;
          return AppColors.muted;
        }),
      ),

      // Progress Indicator
      progressIndicatorTheme: const ProgressIndicatorThemeData(
        color: AppColors.primary,
        linearTrackColor: AppColors.muted,
      ),
    );
  }
}
