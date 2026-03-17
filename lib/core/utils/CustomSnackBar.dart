import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'colors/appColors.dart';
import 'theme/app_theme.dart';

/// Neo-Brutalist themed snackbar.
/// Shows a card-styled snackbar with a colored left accent bar.
void showCustomSnackBar(
    BuildContext context,
    String message, {
      Color color = const Color(0xFFE53E3E), // AppColors.error default
      IconData icon = Icons.error_outline,
      bool isPersistent = false,
    }) {
  // Map legacy colors to theme palette
  final Color accentColor = _mapToThemeColor(color);

  if (icon == Icons.error_outline && color != const Color(0xFFE53E3E)) {
    icon = _getIconForColor(accentColor);
  }

  final snackBar = SnackBar(
    backgroundColor: Colors.transparent,
    elevation: 0,
    behavior: SnackBarBehavior.floating,
    margin: const EdgeInsets.all(16),
    duration: isPersistent ? const Duration(seconds: 4) : const Duration(seconds: 3),
    padding: EdgeInsets.zero,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(AppRadius.md),
    ),
    content: TweenAnimationBuilder(
      duration: const Duration(milliseconds: 300),
      tween: Tween<double>(begin: 0, end: 1),
      builder: (context, double value, child) {
        return Transform.translate(
          offset: Offset(0, 12 * (1 - value)),
          child: Opacity(
            opacity: value,
            child: child,
          ),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.card,
          border: Border.all(color: AppColors.border, width: 2),
          borderRadius: BorderRadius.circular(AppRadius.md),
          boxShadow: AppShadows.hardBlack(offset: 3),
        ),
        clipBehavior: Clip.antiAlias,
        child: IntrinsicHeight(
          child: Row(
            children: [
              // Colored accent bar
              Container(
                width: 5,
                color: accentColor,
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                  child: Row(
                    children: [
                      Container(
                        width: 32,
                        height: 32,
                        decoration: BoxDecoration(
                          color: accentColor.withOpacity(0.12),
                          border: Border.all(color: AppColors.border, width: 2),
                          borderRadius: BorderRadius.circular(AppRadius.sm),
                        ),
                        child: Icon(
                          icon,
                          color: accentColor,
                          size: 18,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          message,
                          style: GoogleFonts.inter(
                            color: AppColors.textPrimary,
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            height: 1.4,
                          ),
                        ),
                      ),
                      if (!isPersistent)
                        GestureDetector(
                          onTap: () {
                            ScaffoldMessenger.of(context).hideCurrentSnackBar();
                          },
                          child: Container(
                            width: 28,
                            height: 28,
                            decoration: BoxDecoration(
                              color: AppColors.muted,
                              borderRadius: BorderRadius.circular(AppRadius.sm),
                              border: Border.all(color: AppColors.border, width: 1.5),
                            ),
                            child: const Icon(
                              Icons.close,
                              size: 14,
                              color: AppColors.foreground,
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    ),
  );

  ScaffoldMessenger.of(context).showSnackBar(snackBar);
}

/// Maps legacy Material colors to the theme palette
Color _mapToThemeColor(Color color) {
  if (color == Colors.green || color == const Color(0xFF23A094)) return AppColors.success;
  if (color == Colors.blue) return AppColors.accentBlue;
  if (color == Colors.orange) return AppColors.warning;
  if (color == Colors.purple) return AppColors.primary;
  if (color == Colors.redAccent || color == const Color(0xFFE53E3E)) return AppColors.error;
  return color;
}

IconData _getIconForColor(Color color) {
  if (color == AppColors.success) return Icons.check_circle_outline;
  if (color == AppColors.accentBlue) return Icons.info_outline;
  if (color == AppColors.warning) return Icons.warning_amber_outlined;
  if (color == AppColors.primary) return Icons.notifications_outlined;
  return Icons.celebration_outlined;
}