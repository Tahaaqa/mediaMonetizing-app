import 'package:animated_flip_counter/animated_flip_counter.dart';
import 'package:currency_code_to_currency_symbol/currency_code_to_currency_symbol.dart';
import 'package:flutter/material.dart';

import '../../../../core/utils/colors/appColors.dart';
import '../../../../core/utils/currency/Cur_Decimals.dart';
import '../../../../core/utils/textStyles/textStyles.dart';
import '../../../../core/utils/theme/app_theme.dart';

class _DotGridPainter extends CustomPainter {
  final Color color;
  final double spacing;
  final double dotRadius;

  _DotGridPainter({
    required this.color,
    this.spacing = 18.0,
    this.dotRadius = 0.75, // 1.5px diameter
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    for (double x = 0; x < size.width; x += spacing) {
      for (double y = 0; y < size.height; y += spacing) {
        canvas.drawCircle(Offset(x, y), dotRadius, paint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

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
    final currencySymbol =
        symbol == null || symbol!.isEmpty
            ? widget.currency.toUpperCase()
            : symbol!;
    final hasPendingBalance = widget.pending > 0;

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      child: Stack(
        children: [
          // Background Offset Shadow (6px)
          Positioned(
            top: 6,
            left: 6,
            right: 0,
            bottom: 0,
            child: Container(
              decoration: BoxDecoration(
                color: const Color(0xFF1A1A1A),
                borderRadius: BorderRadius.circular(20),
              ),
            ),
          ),
          
          // Main Card
          Container(
            width: double.infinity,
            clipBehavior: Clip.antiAlias,
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border.all(color: const Color(0xFF1A1A1A), width: 2.5),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Stack(
              children: [
                // Dotted background
                Positioned.fill(
                  child: CustomPaint(
                    painter: _DotGridPainter(
                      color: const Color(0xFFE0DDD8),
                    ),
                  ),
                ),
                
                // Content
                Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Top row
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            "TOTAL BALANCE",
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                              color: Colors.grey,
                              letterSpacing: 2.5,
                            ),
                          ),
                          
                          // Currency Pill Badge with Offset Shadow
                          SizedBox(
                            height: 32,
                            child: Stack(
                              children: [
                                Positioned(
                                  top: 2,
                                  left: 2,
                                  right: 0,
                                  bottom: 0,
                                  child: Container(
                                    decoration: BoxDecoration(
                                      color: const Color(0xFF1A1A1A),
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                  ),
                                ),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 14,
                                    vertical: 4,
                                  ),
                                  margin: const EdgeInsets.only(bottom: 2, right: 2),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFFFD6EF),
                                    border: Border.all(color: const Color(0xFF1A1A1A), width: 2),
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: Center(
                                    child: Text(
                                      currencySymbol,
                                      style: const TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w900,
                                        color: Color(0xFF1A1A1A),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
          
                      const SizedBox(height: 28),
          
                      // Main balance display
                      Center(
                        child: Column(
                          children: [
                            const Text(
                              "AVAILABLE",
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                                color: Colors.grey,
                                letterSpacing: 1.0,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Padding(
                                  padding: const EdgeInsets.only(top: 8),
                                  child: Text(
                                    currencySymbol,
                                    style: const TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.w800,
                                      color: Color(0xFF1A1A1A),
                                      height: 1.0,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 4),
                                AnimatedFlipCounter(
                                  value: currentValue,
                                  duration: calculateDuration(currentValue),
                                  fractionDigits: 2,
                                  textStyle: const TextStyle(
                                    fontSize: 56,
                                    fontWeight: FontWeight.w900,
                                    color: Color(0xFF1A1A1A),
                                    height: 1.0,
                                    letterSpacing: -3.0,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
          
                      const SizedBox(height: 28),
          
                      // Divider
                      Container(
                        height: 2,
                        width: double.infinity,
                        color: const Color(0xFF1A1A1A),
                      ),
          
                      const SizedBox(height: 20),
          
                      // Pending Status Badge
                      if (hasPendingBalance) ...[
                        _buildPendingBadge(currencySymbol),
                      ] else ...[
                        _buildAllAvailableBadge(),
                      ],
          
                      const SizedBox(height: 16),
          
                      // Footer
                      const Center(
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.shield_outlined,
                              color: Colors.grey,
                              size: 14,
                            ),
                            SizedBox(width: 6),
                            Text(
                              "Protected & Encrypted",
                              style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                                color: Colors.grey,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPendingBadge(String currencySymbol) {
    return Stack(
      children: [
        // Pending Drop Shadow (Orange)
        Positioned(
          top: 3,
          left: 3,
          right: 0,
          bottom: 0,
          child: Container(
            decoration: BoxDecoration(
              color: const Color(0xFFE8A800),
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
        Container(
          padding: const EdgeInsets.all(12),
          margin: const EdgeInsets.only(bottom: 3, right: 3),
          decoration: BoxDecoration(
            color: const Color(0xFFFFFBEA),
            border: Border.all(color: const Color(0xFFE8A800), width: 2),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: const Color(0xFFFFE066),
                  shape: BoxShape.circle,
                  border: Border.all(color: const Color(0xFFE8A800), width: 1.5),
                ),
                child: const Icon(
                  Icons.schedule_rounded,
                  color: Color(0xFFB87800),
                  size: 20,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "PENDING CLEARANCE",
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFFB87800),
                        letterSpacing: 0.5,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      "$currencySymbol${(widget.pending / 100).toStringAsFixed(2)}",
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w900,
                        color: Color(0xFF1A1A1A),
                        letterSpacing: -0.5,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildAllAvailableBadge() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFE8F0FE),
        border: Border.all(color: const Color(0xFF1A1A1A), width: 2),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: const Color(0xFFC2D7FA),
              border: Border.all(color: const Color(0xFF1A1A1A), width: 2),
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Icon(
              Icons.check_circle_rounded,
              color: Color(0xFF1A1A1A),
              size: 20,
            ),
          ),
          const SizedBox(width: 12),
          const Expanded(
            child: Text(
              "All funds available for withdrawal",
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: Color(0xFF1A1A1A),
              ),
            ),
          ),
        ],
      ),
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
