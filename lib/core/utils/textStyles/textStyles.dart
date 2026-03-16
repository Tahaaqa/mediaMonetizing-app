import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../colors/appColors.dart';

/// Lumio Design System — Typography
/// Headings: Space Grotesk (Bold 700)
/// Body/Labels: Inter (400–600)
class AppTextStyles {
  // ─── Display / Hero ──────────────────────────────────────────────────
  static TextStyle displayLarge = GoogleFonts.spaceGrotesk(
    textStyle: const TextStyle(
      fontSize: 48.0,
      fontWeight: FontWeight.w700,
      color: AppColors.textPrimary,
      letterSpacing: -0.5,
      height: 1.05,
    ),
  );

  // ─── Headline / H1 ──────────────────────────────────────────────────
  static TextStyle header = GoogleFonts.spaceGrotesk(
    textStyle: const TextStyle(
      fontSize: 32.0,
      fontWeight: FontWeight.w700,
      color: AppColors.textPrimary,
      letterSpacing: -0.25,
      height: 1.1,
    ),
  );

  // ─── H2 / Section Header ────────────────────────────────────────────
  static TextStyle headlineMedium = GoogleFonts.spaceGrotesk(
    textStyle: const TextStyle(
      fontSize: 24.0,
      fontWeight: FontWeight.w700,
      color: AppColors.textPrimary,
      letterSpacing: 0,
      height: 1.2,
    ),
  );

  // ─── Body Text ──────────────────────────────────────────────────────
  static TextStyle bodyText1 = GoogleFonts.inter(
    textStyle: const TextStyle(
      fontSize: 16.0,
      fontWeight: FontWeight.w400,
      color: AppColors.textPrimary,
      letterSpacing: 0,
      height: 1.5,
    ),
  );

  static TextStyle bodySmall = GoogleFonts.inter(
    textStyle: const TextStyle(
      fontSize: 14.0,
      fontWeight: FontWeight.w400,
      color: AppColors.textSecondary,
      letterSpacing: 0,
      height: 1.5,
    ),
  );

  // ─── Labels ─────────────────────────────────────────────────────────
  static TextStyle labelMedium = GoogleFonts.inter(
    textStyle: const TextStyle(
      fontSize: 14.0,
      fontWeight: FontWeight.w500,
      color: AppColors.textPrimary,
      letterSpacing: 0,
    ),
  );

  static TextStyle labelSmall = GoogleFonts.inter(
    textStyle: const TextStyle(
      fontSize: 13.0,
      fontWeight: FontWeight.w400,
      color: AppColors.textMuted,
      letterSpacing: 0,
    ),
  );

  // ─── Button Text ────────────────────────────────────────────────────
  static TextStyle buttonBold = GoogleFonts.inter(
    textStyle: const TextStyle(
      fontSize: 15.0,
      fontWeight: FontWeight.w700,
      color: AppColors.textOnDark,
      letterSpacing: 0,
    ),
  );

  static TextStyle buttonPink = GoogleFonts.inter(
    textStyle: const TextStyle(
      fontSize: 16.0,
      fontWeight: FontWeight.w700,
      color: AppColors.textOnPrimary,
      letterSpacing: 0,
    ),
  );

  // ─── Balance / Financial ────────────────────────────────────────────
  static TextStyle AvailableBalance = GoogleFonts.spaceGrotesk(
    textStyle: const TextStyle(
      fontSize: 12.0,
      fontWeight: FontWeight.w700,
      color: AppColors.textPrimary,
      letterSpacing: 1.5,
    ),
  );

  static TextStyle pendingBalance = GoogleFonts.spaceGrotesk(
    textStyle: const TextStyle(
      fontSize: 12.0,
      fontWeight: FontWeight.w700,
      color: AppColors.textPrimary,
      letterSpacing: 1.5,
    ),
  );

  static TextStyle balanceTitles = GoogleFonts.spaceGrotesk(
    textStyle: const TextStyle(
      fontSize: 16.0,
      fontWeight: FontWeight.w600,
      color: AppColors.primary,
      letterSpacing: 1.0,
    ),
  );

  static TextStyle balance = GoogleFonts.spaceGrotesk(
    textStyle: const TextStyle(
      fontSize: 32.0,
      fontWeight: FontWeight.w700,
      color: AppColors.foreground,
      letterSpacing: 0,
    ),
  );

  // ─── Settings ───────────────────────────────────────────────────────
  static TextStyle btnTextSettings = GoogleFonts.inter(
    textStyle: const TextStyle(
      fontSize: 16.0,
      fontWeight: FontWeight.w600,
      color: AppColors.foreground,
      letterSpacing: 0,
    ),
  );

  // ─── Text Fields ────────────────────────────────────────────────────
  static TextStyle textFieldTitle = GoogleFonts.inter(
    textStyle: const TextStyle(
      fontSize: 14.0,
      fontWeight: FontWeight.w600,
      color: AppColors.textPrimary,
      letterSpacing: 0,
    ),
  );

  // ─── Regular Text Variants ──────────────────────────────────────────
  static TextStyle blackRegularText = GoogleFonts.inter(
    textStyle: const TextStyle(
      fontSize: 18.0,
      fontWeight: FontWeight.w400,
      color: AppColors.textPrimary,
      letterSpacing: 0,
    ),
  );

  static TextStyle blackRegularTitle = GoogleFonts.spaceGrotesk(
    textStyle: const TextStyle(
      fontSize: 28.0,
      fontWeight: FontWeight.w700,
      color: AppColors.textPrimary,
      letterSpacing: 0,
    ),
  );

  static TextStyle blueBoldTitle = GoogleFonts.spaceGrotesk(
    textStyle: const TextStyle(
      fontSize: 32.0,
      fontWeight: FontWeight.w700,
      color: AppColors.primary,
      letterSpacing: 0,
    ),
  );

  // ─── Link Styles ────────────────────────────────────────────────────
  static TextStyle blackBoldTxtLink = GoogleFonts.inter(
    textStyle: const TextStyle(
      fontSize: 12.0,
      fontWeight: FontWeight.w700,
      color: AppColors.textPrimary,
      letterSpacing: 0,
    ),
  );

  static TextStyle greyRegularTxtLink = GoogleFonts.inter(
    textStyle: const TextStyle(
      fontSize: 14.0,
      fontWeight: FontWeight.w400,
      color: AppColors.textSecondary,
      letterSpacing: 0,
    ),
  );

  // ─── Caption ────────────────────────────────────────────────────────
  static TextStyle caption = GoogleFonts.inter(
    textStyle: const TextStyle(
      fontSize: 14.0,
      fontWeight: FontWeight.w400,
      color: AppColors.textSecondary,
      letterSpacing: 0,
    ),
  );

  // ─── Login Links ────────────────────────────────────────────────────
  static TextStyle bottomLoginTextUrls = GoogleFonts.inter(
    textStyle: const TextStyle(
      fontWeight: FontWeight.w600,
      color: AppColors.primary,
      decoration: TextDecoration.underline,
      decorationStyle: TextDecorationStyle.solid,
      decorationColor: AppColors.primary,
      decorationThickness: 2.0,
      letterSpacing: 0,
    ),
  );

  // ─── Placeholder Text ──────────────────────────────────────────────
  static TextStyle placeHolder = GoogleFonts.inter(
    textStyle: const TextStyle(
      fontSize: 16.0,
      fontWeight: FontWeight.w400,
      color: AppColors.textMuted,
    ),
  );

  // ─── Button Text (large) ───────────────────────────────────────────
  static TextStyle buttonText = GoogleFonts.inter(
    textStyle: const TextStyle(
      fontSize: 16.0,
      fontWeight: FontWeight.w700,
      color: AppColors.foreground,
    ),
  );

  // ─── Error Text ────────────────────────────────────────────────────
  static TextStyle errorText = GoogleFonts.inter(
    textStyle: const TextStyle(
      fontSize: 14.0,
      fontWeight: FontWeight.w500,
      color: AppColors.error,
    ),
  );

  // ─── Success Text ──────────────────────────────────────────────────
  static TextStyle successText = GoogleFonts.inter(
    textStyle: const TextStyle(
      fontSize: 14.0,
      fontWeight: FontWeight.w500,
      color: AppColors.success,
    ),
  );
}
