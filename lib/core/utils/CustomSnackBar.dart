import 'package:flutter/material.dart';

void showCustomSnackBar(
    BuildContext context,
    String message, {
      Color color = Colors.redAccent,
      IconData icon = Icons.error_outline,
      bool isPersistent = false,
    }) {
  // Determine text color based on background brightness
  final bool isDark = color.computeLuminance() < 0.5;
  final textColor = isDark ? Colors.white : Colors.black87;
  final iconColor = isDark ? Colors.white.withOpacity(0.9) : Colors.black87.withOpacity(0.9);

  // Different icons based on color
  if (color != Colors.redAccent) {
    icon = _getIconForColor(color);
  }

  final snackBar = SnackBar(
    backgroundColor: Colors.transparent,
    elevation: 0,
    behavior: SnackBarBehavior.floating,
    margin: const EdgeInsets.all(16),
    duration: isPersistent ? const Duration(seconds: 4) : const Duration(seconds: 3),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(12),
    ),
    content: TweenAnimationBuilder(
      duration: const Duration(milliseconds: 300),
      tween: Tween<double>(begin: 0, end: 1),
      builder: (context, double value, child) {
        return Transform.scale(
          scale: Curves.elasticOut.transform(value),
          child: Opacity(
            opacity: value,
            child: child,
          ),
        );
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: color.withOpacity(0.3),
              blurRadius: 10,
              spreadRadius: 1,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            // Animated icon
            ScaleTransition(
              scale: CurvedAnimation(
                parent: const AlwaysStoppedAnimation(1),
                curve: Curves.elasticOut,
              ),
              child: Icon(
                icon,
                color: iconColor,
                size: 24,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                message,
                style: TextStyle(
                  color: textColor,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  height: 1.4,
                ),
              ),
            ),
            if (!isPersistent)
              IconButton(
                icon: Icon(Icons.close, size: 20, color: iconColor),
                onPressed: () {
                  ScaffoldMessenger.of(context).hideCurrentSnackBar();
                },
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(),
              ),
          ],
        ),
      ),
    ),
  );

  ScaffoldMessenger.of(context).showSnackBar(snackBar);
}

IconData _getIconForColor(Color color) {
  if (color == Colors.green) return Icons.check_circle_outline;
  if (color == Colors.blue) return Icons.info_outline;
  if (color == Colors.orange) return Icons.warning_amber_outlined;
  if (color == Colors.purple) return Icons.notifications_outlined;
  return Icons.celebration_outlined;
}

// Example usage:
// Error (default red)
// showCustomSnackBar(context, "Error occurred!");

// Success (green)
// showCustomSnackBar(context, "Action completed!", color: Colors.green);

// Info (blue)
// showCustomSnackBar(context, "New feature available!", color: Colors.blue);

// Warning (orange)
// showCustomSnackBar(context, "This action cannot be undone", color: Colors.orange);

// Special (purple)
// showCustomSnackBar(context, "Premium feature unlocked!", color: Colors.purple);