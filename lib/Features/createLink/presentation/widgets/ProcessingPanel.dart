import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import '../../../../../../../../../core/utils/colors/appColors.dart';
import '../../../../../../../../../core/utils/theme/app_theme.dart';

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
    // StatefulBuilder setState ref — set once builder runs
    StateSetter? _setState;

    void safeSetState(VoidCallback fn) {
      if (!isClosing && _setState != null) {
        try {
          _setState!(fn);
        } catch (_) {}
      }
    }

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      isDismissible: false,
      enableDrag: false,
      builder: (context) {
        progressTimer = Timer.periodic(const Duration(milliseconds: 800), (
          timer,
        ) {
          if (isClosing) {
            timer.cancel();
            return;
          }

          if (currentProgress >= 0.85) {
            isFrozen = true;
            timer.cancel();

            frozenProgressTimer = Timer.periodic(const Duration(seconds: 20), (
              frozenTimer,
            ) {
              if (isClosing) {
                frozenTimer.cancel();
                return;
              }
              safeSetState(() {
                currentProgress = (currentProgress + 0.01).clamp(0, 0.99);
              });
            });
            return;
          }

          double increment;
          if (currentProgress < 0.4) {
            increment = 0.005;
          } else if (currentProgress < 0.7) {
            increment = 0.004;
          } else {
            increment = 0.0025;
          }
          increment *= (0.8 + random.nextDouble() * 0.4);

          safeSetState(() {
            currentProgress = (currentProgress + increment).clamp(0, 0.85);
          });
        });

        return StatefulBuilder(
          builder: (context, setState) {
            _setState = setState; // capture setState safely
            return Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 40),
              decoration: BoxDecoration(
                color: AppColors.card,
                border: const Border(
                  top: BorderSide(color: AppColors.border, width: 2),
                  left: BorderSide(color: AppColors.border, width: 2),
                  right: BorderSide(color: AppColors.border, width: 2),
                ),
                borderRadius: BorderRadius.vertical(
                  top: Radius.circular(AppRadius.sheet),
                ),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    "Securing and Uploading Your File",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: AppColors.foreground,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    "Please don't turn off your phone while the process",
                    style: TextStyle(
                      fontSize: 14,
                      color: AppColors.textSecondary,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 40),
                  Stack(
                    alignment: Alignment.center,
                    children: [
                      Container(
                        width: 120,
                        height: 120,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: AppColors.muted,
                        ),
                      ),
                      SizedBox(
                        width: 100,
                        height: 100,
                        child: CircularProgressIndicator(
                          value: currentProgress,
                          strokeWidth: 6,
                          backgroundColor: AppColors.muted,
                          valueColor: AlwaysStoppedAnimation<Color>(
                            AppColors.primary,
                          ),
                        ),
                      ),
                      Text(
                        "${(currentProgress * 100).toStringAsFixed(0)}%",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                          color: AppColors.foreground,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 30),
                  if (isFrozen)
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.primary.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Text(
                        "Finalizing...",
                        style: TextStyle(
                          fontSize: 14,
                          color: AppColors.primary,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  const SizedBox(height: 30),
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
                          foregroundColor: AppColors.textMuted,
                          padding: const EdgeInsets.symmetric(vertical: 12),
                        ),
                        child: const Text(
                          "Cancel Process",
                          style: TextStyle(fontSize: 14),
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
      isClosing = true;
      _setState = null;
      progressTimer?.cancel();
      frozenProgressTimer?.cancel();
    });
  }

  static void hide(BuildContext context) {
    Navigator.of(context).pop();
  }
}
