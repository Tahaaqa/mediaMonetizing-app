import 'package:animated_flip_counter/animated_flip_counter.dart';
import 'package:currency_code_to_currency_symbol/currency_code_to_currency_symbol.dart';
import 'package:flutter/material.dart';

import '../../../../core/utils/colors/appColors.dart';
import '../../../../core/utils/currency/Cur_Decimals.dart';
import '../../../../core/utils/textStyles/textStyles.dart';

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
    final totalBalance = widget.current + widget.pending;

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 24,
            offset: const Offset(0, 8),
          ),
          BoxShadow(
            color: AppColors.primary.withOpacity(0.15),
            blurRadius: 20,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "TOTAL BALANCE",
                style: AppTextStyles.caption.copyWith(
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textSecondary,
                  letterSpacing: 2.5,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFF3B82F6).withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                    color: const Color(0xFF3B82F6).withValues(alpha: 0.2),
                    width: 1,
                  ),
                ),
                child: Text(
                  currencySymbol,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF3B82F6),
                    letterSpacing: 0.5,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 28),

          // Main balance display
          Center(
            child: Column(
              children: [
                Text(
                  "Available",
                  style: TextStyle(
                    fontSize: 13,
                    color: Colors.grey.shade600,
                    fontWeight: FontWeight.w500,
                    letterSpacing: 0.5,
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(top: 8),
                      child: Text(
                        currencySymbol,
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.w400,
                          color: Colors.grey.shade700,
                          height: 1.0,
                        ),
                      ),
                    ),
                    const SizedBox(width: 6),
                    AnimatedFlipCounter(
                      value: currentValue,
                      duration: calculateDuration(currentValue),
                      fractionDigits: 2,
                      textStyle: const TextStyle(
                        fontSize: 56,
                        fontWeight: FontWeight.w700,
                        color: AppColors.darkBlue,
                        height: 1.0,
                        letterSpacing: -2.0,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: 28),

          // Divider with gradient
          Container(
            height: 1,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Colors.transparent,
                  Colors.grey.shade300,
                  Colors.transparent,
                ],
              ),
            ),
          ),

          const SizedBox(height: 20),

          // Pending or available status
          if (hasPendingBalance) ...[
            _buildPendingSection(currencySymbol, totalBalance),
          ] else ...[
            _buildAllAvailableSection(),
          ],

          const SizedBox(height: 16),

          // Footer
          Center(
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.shield_outlined,
                  color: Colors.grey.shade500,
                  size: 14,
                ),
                const SizedBox(width: 6),
                Text(
                  "Protected & Encrypted",
                  style: TextStyle(
                    fontSize: 11,
                    color: Colors.grey.shade500,
                    fontWeight: FontWeight.w500,
                    letterSpacing: 0.3,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPendingSection(String currencySymbol, int totalBalance) {
    return Column(
      children: [
        // Progress bar
        Container(
          height: 4,
          decoration: BoxDecoration(
            color: Colors.grey.shade200,
            borderRadius: BorderRadius.circular(2),
          ),
          child: Stack(
            children: [
              FractionallySizedBox(
                widthFactor: widget.current / totalBalance,
                child: Container(
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFF3B82F6), Color(0xFF5856D6)],
                    ),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),

        // Pending info card
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.orange.shade50.withValues(alpha: 0.5),
            borderRadius: BorderRadius.circular(18),
            border: Border.all(
              color: Colors.orange.shade200.withValues(alpha: 0.5),
              width: 1,
            ),
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.orange.shade100,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.schedule_rounded,
                  color: Colors.orange.shade700,
                  size: 16,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Pending clearance",
                      style: TextStyle(
                        fontSize: 11,
                        color: Colors.grey.shade600,
                        fontWeight: FontWeight.w500,
                        letterSpacing: 0.3,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      "$currencySymbol${(widget.pending / 100).toStringAsFixed(2)}",
                      style: TextStyle(
                        fontSize: 17,
                        color: Colors.grey.shade900,
                        fontWeight: FontWeight.w700,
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

  Widget _buildAllAvailableSection() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.accentBlue.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: AppColors.accentBlue.withValues(alpha: 0.3),
          width: 1,
        ),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: AppColors.accentBlue.withValues(alpha: 0.2),
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.check_circle_rounded,
              color: AppColors.accentBlue,
              size: 16,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              "All funds available for withdrawal",
              style: TextStyle(
                fontSize: 12,
                color: AppColors.darkBlue,
                fontWeight: FontWeight.w600,
                letterSpacing: 0.2,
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
