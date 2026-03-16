import 'package:flutter/material.dart';

/// Lumio Design System — Color Palette
/// Extracted from https://lumio-link-shop.vercel.app
/// Neo-Brutalist visual language: high contrast, bold borders, vibrant accents.
class AppColors {
  // ─── Brand Colors ────────────────────────────────────────────────────
  static const Color primary = Color(0xFFFF90E8);       // Pink — primary brand
  static const Color primaryDark = Color(0xFFE070C8);    // Darker pink for pressed states
  static const Color secondary = Color(0xFFFFD029);      // Yellow — secondary accent
  static const Color secondaryDark = Color(0xFFE0B800);  // Darker yellow

  // ─── Neutral Colors ──────────────────────────────────────────────────
  static const Color foreground = Color(0xFF1A1A1A);     // Near-black — text, borders, shadows
  static const Color background = Color(0xFFF4F4F0);     // Cream — scaffold background
  static const Color card = Color(0xFFFFFFFF);           // White — cards, modals, inputs
  static const Color muted = Color(0xFFECEAE6);          // Muted background
  // Slightly darker for stronger contrast on soft brutalist surfaces
  static const Color mutedForeground = Color(0xFF4A4A4A); // Secondary/muted text

  // ─── Accent Colors ──────────────────────────────────────────────────
  static const Color accentBlue = Color(0xFF90A8ED);     // Supporting blue
  static const Color peach = Color(0xFFFFC09F);          // Supporting peach
  static const Color teal = Color(0xFF23A094);           // Teal (success)
  static const Color orange = Color(0xFFFF8400);         // Orange accent

  // ─── Status Colors ──────────────────────────────────────────────────
  static const Color success = Color(0xFF23A094);        // Teal
  static const Color error = Color(0xFFE53E3E);          // Red
  static const Color warning = Color(0xFFEAB308);        // Amber/warning
  static const Color destructive = Color(0xFFE53E3E);    // Destructive

  // ─── Text Colors ─────────────────────────────────────────────────────
  static const Color textPrimary = Color(0xFF1A1A1A);    // Main text
  static const Color textSecondary = Color(0xFF4A4A4A);   // Secondary text (higher contrast)
  static const Color textMuted = Color(0xFF7A7A7A);       // Muted/caption text
  static const Color textOnPrimary = Color(0xFF1A1A1A);   // Text on pink buttons
  static const Color textOnDark = Color(0xFFFFFFFF);      // Text on dark buttons

  // ─── Border & Surface ────────────────────────────────────────────────
  static const Color border = Color(0xFF1A1A1A);          // 2px solid black borders
  static const Color inputBorder = Color(0xFFD9D9D9);     // Input default border
  static const Color divider = Color(0xFFECEAE6);         // Dividers/separators
  static const Color surfaceHover = Color(0xFFE8E6E3);    // Hover backgrounds

  // ─── Shadow Colors ──────────────────────────────────────────────────
  static const Color shadowBlack = Color(0xFF1A1A1A);     // Hard shadow (black)
  static const Color shadowPink = Color(0xFFFF90E8);      // Hard shadow (pink)

  // ─── Misc / Background Tints ─────────────────────────────────────────
  static const Color transparent = Colors.transparent;
  static const Color white = Color(0xFFFFFFFF);
  static const Color black = Color(0xFF000000);

  // ─── Legacy Aliases (for gradual migration) ──────────────────────────
  static const Color mainBlue = primary;
  static const Color primaryLight = primary;
  static const Color blue = accentBlue;
  static const Color green = success;
  static const Color smallerText = error;
  static const Color darkBlue = foreground;
  static const Color veryLightBlue = muted;
  static const Color buttonsBackground = muted;
  static const Color cardBackground = muted;
  static const Color deepGreyTxt = textSecondary;
  static const Color unUsedIcon = textMuted;
  static const Color accentColor = primary;
}