import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';

class ProcessingPanel {
  static void show({
    required BuildContext context,
    required bool isProcessingFiles,
    VoidCallback? onCancel,
  }) {
    double currentProgress = 0;
    final random = Random();
    Timer? progressTimer;
    Timer? frozenProgressTimer;

    bool isClosing = false;
    bool isFrozen = false;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      isDismissible: false,
      enableDrag: false,
      builder: (context) {
        // Phase 1: Initial processing (0-40%) - 40 seconds
        // Phase 2: Middle processing (40-70%) - 40 seconds
        // Phase 3: Final processing (70-85%) - 40 seconds
        // Then freeze at 85% and increment 1% every 20 seconds

        progressTimer = Timer.periodic(const Duration(milliseconds: 800), (timer) {
          if (isClosing) return;
          if (currentProgress >= 0.85) {
            isFrozen = true;
            timer.cancel();

            // Start the frozen progress timer (1% every 20 seconds)
            frozenProgressTimer = Timer.periodic(const Duration(seconds: 20), (frozenTimer) {
              currentProgress = (currentProgress + 0.01).clamp(0, 0.99);
              (context as Element).markNeedsBuild();
            });
            return;
          }

          double increment;
          if (currentProgress < 0.4) {
            // Phase 1: 0-40% in 40 seconds
            increment = 0.005;
          } else if (currentProgress < 0.7) {
            // Phase 2: 40-70% in 40 seconds
            increment = 0.004;
          } else {
            // Phase 3: 70-85% in 40 seconds
            increment = 0.0025;
          }

          // Add small random variation
          increment *= (0.8 + random.nextDouble() * 0.4);

          currentProgress = (currentProgress + increment).clamp(0, 0.85);
          (context as Element).markNeedsBuild();
        });

        return StatefulBuilder(
          builder: (context, setState) {
            return Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 40),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Title
                  Text(
                    "Securing and Uploading Your File",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF1E40AF),
                    ),
                    textAlign: TextAlign.center,
                  ),

                  const SizedBox(height: 8),

                  // Subtitle
                  Text(
                    "Please don't turn off your phone while the process",
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey.shade600,
                    ),
                    textAlign: TextAlign.center,
                  ),

                  const SizedBox(height: 40),

                  // Single circular progress indicator
                  Stack(
                    alignment: Alignment.center,
                    children: [
                      // Background circle
                      Container(
                        width: 120,
                        height: 120,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Color(0xFFDEEFFF),
                        ),
                      ),

                      // Progress circle
                      SizedBox(
                        width: 100,
                        height: 100,
                        child: CircularProgressIndicator(
                          value: currentProgress,
                          strokeWidth: 6,
                          backgroundColor: Color(0xFF93C5FD),
                          valueColor: AlwaysStoppedAnimation<Color>(
                            Color(0xFF3B82F6),
                          ),
                        ),
                      ),

                      // Percentage text
                      Text(
                        "${(currentProgress * 100).toStringAsFixed(0)}%",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF1E40AF),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 30),

                  // Status message (only shows when frozen)
                  if (isFrozen)
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      decoration: BoxDecoration(
                        color: Color(0xFF3B82F6).withOpacity(0.1),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Text(
                        "Finalizing...",
                        style: TextStyle(
                          fontSize: 14,
                          color: Color(0xFF1D4ED8),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),

                  const SizedBox(height: 30),

                  // Cancel button (only if provided)
                  if (onCancel != null)
                    SizedBox(
                      width: double.infinity,
                      child: TextButton(
                        onPressed: () {
                          isClosing = true;
                          progressTimer?.cancel();
                          frozenProgressTimer?.cancel();
                          onCancel();
                        },
                        style: TextButton.styleFrom(
                          foregroundColor: Colors.grey.shade600,
                          padding: const EdgeInsets.symmetric(vertical: 12),
                        ),
                        child: const Text(
                          "Cancel Process",
                          style: TextStyle(
                            fontSize: 14,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            );
          },
        );
      },
    ).whenComplete(() {
      progressTimer?.cancel();
      frozenProgressTimer?.cancel();
    });
  }

  static void hide(BuildContext context) {
    Navigator.of(context).pop();
  }
}