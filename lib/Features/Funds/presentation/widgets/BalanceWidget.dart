import 'package:animated_flip_counter/animated_flip_counter.dart';
import 'package:currency_code_to_currency_symbol/currency_code_to_currency_symbol.dart';
import 'package:flutter/material.dart';

import '../../../../core/utils/colors/appColors.dart';
import '../../../../core/utils/currency/Cur_Decimals.dart';
import '../../../../core/utils/textStyles/textStyles.dart';
import '../../../../core/utils/theme/app_theme.dart';

class BalanceWidget extends StatefulWidget {
  final int current;
  final int pending;
  final String currency;

  const BalanceWidget({
    super.key,
    required this.current,
    required this.pending,
    required this.currency,
  });

  @override
  State<BalanceWidget> createState() => _BalanceWidgetState();
}

class _BalanceWidgetState extends State<BalanceWidget> {
  late final String? symbol = getCurrencySymbol(widget.currency);

  String _formatAmount(int amountRaw) {
    try {
      return CurrencyFormatter.formatAmount(amountRaw, widget.currency);
    } catch (e) {
      final amount = (amountRaw / 100).toStringAsFixed(2);
      return '$amount ${widget.currency.toUpperCase()}';
    }
  }

  double _parseAmount(String formattedAmount) {
    try {
      final numericString = formattedAmount
          .replaceAll(RegExp(r'[^0-9.]'), '')
          .replaceAll(',', '');
      return double.parse(numericString);
    } catch (e) {
      return widget.current / 100.0;
    }
  }

  @override
  Widget build(BuildContext context) {
    final formattedCurrent = _formatAmount(widget.current);
    final currentValue = _parseAmount(formattedCurrent);

    return Column(
      children: [
        // 1. Wallet Card
        Padding(
          padding: const EdgeInsets.only(bottom: 6, right: 6),
          child: Stack(
            children: [
              // Stack offset shadow
              Positioned(
                top: 7,
                left: 7,
                right: 0,
                bottom: 0,
                child: Container(
                  decoration: BoxDecoration(
                    color: const Color(0xFF1A1A1A),
                    borderRadius: BorderRadius.circular(24),
                  ),
                ),
              ),
              // The card itself
              Container(
                width: double.infinity,
                margin: const EdgeInsets.only(bottom: 7, right: 7),
                padding: const EdgeInsets.fromLTRB(24, 18, 24, 18),
                clipBehavior: Clip.hardEdge,
                decoration: BoxDecoration(
                  color: const Color(0xFF1A1A1A),
                  border: Border.all(color: const Color(0xFF1A1A1A), width: 2.5),
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    // Decorative circles
                    Positioned(
                      top: -60,
                      right: -40,
                      child: Container(
                        width: 140,
                        height: 140,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: const Color(0xFF2E2E2E), width: 20),
                        ),
                      ),
                    ),
                    Positioned(
                      top: -20,
                      right: 0,
                      child: Container(
                        width: 80,
                        height: 80,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: const Color(0xFF2E2E2E), width: 12),
                        ),
                      ),
                    ),

                    // Inside the Card
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Top row
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            // Lumio Logo Pill
                            Row(
                              children: [
                                Container(
                                  width: 28,
                                  height: 28,
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFF472B6),
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                  child: const Icon(
                                    Icons.play_arrow_rounded,
                                    color: Color(0xFF1A1A1A),
                                    size: 20,
                                  ),
                                ),
                                const SizedBox(width: 8),
                                const Text(
                                  "LUMIO",
                                  style: TextStyle(
                                    fontFamily: 'DM Sans',
                                    color: Colors.white,
                                    fontSize: 14,
                                    fontWeight: FontWeight.w800,
                                    letterSpacing: 1.0,
                                  ),
                                ),
                              ],
                            ),
                            // Mastercard-style overlapping circles
                            SizedBox(
                              width: 46,
                              height: 28,
                              child: Stack(
                                children: [
                                  Positioned(
                                    left: 0,
                                    child: Container(
                                      width: 28,
                                      height: 28,
                                      decoration: BoxDecoration(
                                        color: const Color(0xFFE8A800).withOpacity(0.9),
                                        shape: BoxShape.circle,
                                      ),
                                    ),
                                  ),
                                  Positioned(
                                    left: 18,
                                    child: Container(
                                      width: 28,
                                      height: 28,
                                      decoration: BoxDecoration(
                                        color: const Color(0xFFF0997B).withOpacity(0.9),
                                        shape: BoxShape.circle,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 24),

                        // Balance Section
                        const Text(
                          "AVAILABLE BALANCE",
                          style: TextStyle(
                            fontFamily: 'DM Sans',
                            color: Color(0xFF666666),
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 2.0,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            const Text(
                              "€",
                              style: TextStyle(
                                fontFamily: 'DM Sans',
                                color: Color(0xFFAAAAAA),
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            AnimatedFlipCounter(
                              value: currentValue,
                              duration: calculateDuration(currentValue),
                              fractionDigits: 2,
                              textStyle: const TextStyle(
                                fontFamily: 'Space Grotesk',
                                fontSize: 42,
                                fontWeight: FontWeight.w900,
                                color: Colors.white,
                                letterSpacing: -3.0,
                                height: 1.0,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 20),

                        // Divider
                        Container(
                          height: 1.5,
                          width: double.infinity,
                          color: const Color(0xFF2E2E2E),
                        ),
                        const SizedBox(height: 16),

                      // Bottom Row
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            "•••• •••• •••• 8421",
                            style: TextStyle(
                              fontFamily: 'DM Sans',
                              color: Color(0xFF888888),
                              fontSize: 13,
                              fontWeight: FontWeight.w700,
                              letterSpacing: 3.0,
                            ),
                          ),
                          Row(
                            children: [
                              const Icon(
                                Icons.shield_rounded,
                                color: Color(0xFF555555),
                                size: 14,
                              ),
                              const SizedBox(width: 4),
                              const Text(
                                "ENCRYPTED",
                                style: TextStyle(
                                  fontFamily: 'DM Sans',
                                  color: Color(0xFF555555),
                                  fontSize: 10,
                                  fontWeight: FontWeight.w600,
                                  letterSpacing: 1.0,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),

      const SizedBox(height: 24),

        // Two Mini Stat Cards
        Padding(
          padding: const EdgeInsets.only(bottom: 6),
          child: Row(
            children: [
              // Left Card - Pending
              Expanded(
                child: Container(
                  margin: const EdgeInsets.only(bottom: 4, right: 10),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFFBEA),
                    border: Border.all(color: const Color(0xFF1A1A1A), width: 2.5),
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: const [
                      BoxShadow(
                        color: Color(0xFFE8A800),
                        offset: Offset(4, 4),
                        blurRadius: 0,
                        spreadRadius: 0,
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 32,
                        height: 32,
                        decoration: BoxDecoration(
                          color: const Color(0xFFFFE066),
                          border: Border.all(color: const Color(0xFF1A1A1A), width: 2),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Icon(
                          Icons.schedule_rounded,
                          color: Color(0xFFB87800),
                          size: 16,
                        ),
                      ),
                      const SizedBox(height: 12),
                      const Text(
                        "PENDING",
                        style: TextStyle(
                          fontFamily: 'DM Sans',
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFFB87800),
                          letterSpacing: 1.5,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        "${currencyCodeToCurrencySymbol(widget.currency)}${(widget.pending / 100).toStringAsFixed(2)}",
                        style: const TextStyle(
                          fontFamily: 'Space Grotesk',
                          fontSize: 22,
                          fontWeight: FontWeight.w900,
                          color: Color(0xFF1A1A1A),
                          letterSpacing: -1.0,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 2),
              // Right Card - Total Earned
              Expanded(
                child: Container(
                  margin: const EdgeInsets.only(bottom: 4, right: 6),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    border: Border.all(color: const Color(0xFF1A1A1A), width: 2.5),
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: const [
                      BoxShadow(
                        color: Color(0xFF1A1A1A),
                        offset: Offset(4, 4),
                        blurRadius: 0,
                        spreadRadius: 0,
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 32,
                        height: 32,
                        decoration: BoxDecoration(
                          color: const Color(0xFFF0EDE6),
                          border: Border.all(color: const Color(0xFF1A1A1A), width: 2),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Icon(
                          Icons.trending_up_rounded,
                          color: Color(0xFF1A1A1A),
                          size: 16,
                        ),
                      ),
                      const SizedBox(height: 12),
                      const Text(
                        "TOTAL EARNED",
                        style: TextStyle(
                          fontFamily: 'DM Sans',
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFFAAAAAA),
                          letterSpacing: 1.5,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        "${currencyCodeToCurrencySymbol(widget.currency)}${((widget.current / 100) + (widget.pending / 100)).toStringAsFixed(2)}",
                        style: const TextStyle(
                          fontFamily: 'Space Grotesk',
                          fontSize: 22,
                          fontWeight: FontWeight.w900,
                          color: Color(0xFF1A1A1A),
                          letterSpacing: -1.0,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

Duration calculateDuration(double currentValue) {
  final double absValue = currentValue.abs();

  if (absValue < 10) return const Duration(milliseconds: 800);
  if (absValue < 100) return const Duration(milliseconds: 1000);
  if (absValue < 1000) return const Duration(milliseconds: 1200);
  return const Duration(milliseconds: 1500);
}
