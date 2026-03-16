import 'package:flutter/material.dart';
import '../../../../core/utils/colors/appColors.dart';
import '../../../../core/utils/textStyles/textStyles.dart';

class DataContainer extends StatelessWidget {
  final int views;
  final int sales;
  final double price;

  const DataContainer({
    super.key,
    required this.views,
    required this.sales,
    required this.price,
  });

  String _formatNumber(num value) {
    if (value == 0) return "0";
    if (value >= 1000000) {
      return '${(value / 1000000).toStringAsFixed(value % 1000000 == 0 ? 0 : 1)}M';
    }
    if (value >= 1000) {
      return '${(value / 1000).toStringAsFixed(value % 1000 == 0 ? 0 : 1)}K';
    }
    return value.toStringAsFixed(value is int ? 0 : value.truncateToDouble() == value ? 0 : 1);
  }

  String _formatCurrency(double value) {
    if (value == 0) return "\$0";
    if (value >= 1000000) {
      return '\$${(value / 1000000).toStringAsFixed(value % 1000000 == 0 ? 0 : 1)}M';
    }
    if (value >= 1000) {
      return '\$${(value / 1000).toStringAsFixed(value % 1000 == 0 ? 0 : 1)}K';
    }
    return '\$${value.toStringAsFixed(value.truncateToDouble() == value ? 0 : 1)}';
  }

  @override
  Widget build(BuildContext context) {
    final conversionRate = sales == 0 ? 0 : (sales / views) * 100;
    final totalEarnings = (price * 90 / 100) * sales;
    final screenWidth = MediaQuery.of(context).size.width;
    final isCompact = screenWidth < 400;

    return Container(
      margin: EdgeInsets.symmetric(
        horizontal: isCompact ? 16 : 24,
        vertical: 8,
      ),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 20,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          // Header with clean styling
          Container(
            padding: EdgeInsets.fromLTRB(isCompact ? 18 : 24, 20, isCompact ? 18 : 24, 16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(20),
                topRight: Radius.circular(20),
              ),
              border: Border(
                bottom: BorderSide(
                  color: Colors.grey.withOpacity(0.1),
                  width: 1,
                ),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Flexible(
                  child: Text(
                    "Performance",
                    style: AppTextStyles.header.copyWith(
                      fontSize: isCompact ? 18 : 20,
                      fontWeight: FontWeight.w700,
                      color: AppColors.darkBlue,
                      letterSpacing: -0.5,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                if (conversionRate > 0)
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.accentBlue.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      "${conversionRate.toStringAsFixed(1)}% Conversion",
                      style: AppTextStyles.caption.copyWith(
                        fontSize: 12,
                        color: AppColors.accentBlue,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
              ],
            ),
          ),

          // Main metrics cards
          Padding(
            padding: EdgeInsets.fromLTRB(
              isCompact ? 18 : 22,
              20,
              isCompact ? 18 : 22,
              16,
            ),
            child: Row(
              children: [
                // Clicks card
                Expanded(
                  child: _buildMetricCard(
                    icon: Icons.visibility_outlined,
                    label: "Clicks",
                    value: _formatNumber(views),
                    color: AppColors.accentBlue,
                    isCompact: isCompact,
                  ),
                ),

                SizedBox(width: isCompact ? 10 : 14),

                // Sales card
                Expanded(
                  child: _buildMetricCard(
                    icon: Icons.shopping_cart_outlined,
                    label: "Sales",
                    value: _formatNumber(sales),
                    color: AppColors.primary,
                    isCompact: isCompact,
                  ),
                ),

                SizedBox(width: isCompact ? 10 : 14),

                // Earnings card
                Expanded(
                  child: _buildMetricCard(
                    icon: Icons.attach_money_outlined,
                    label: "Earned",
                    value: totalEarnings == 0 ? "\$0" : _formatCurrency(totalEarnings),
                    color: AppColors.primary,
                    isCompact: isCompact,
                  ),
                ),
              ],
            ),
          ),

          // Progress bar section
          Container(
            margin: EdgeInsets.fromLTRB(
              isCompact ? 18 : 22,
              0,
              isCompact ? 18 : 22,
              isCompact ? 18 : 22,
            ),
            padding: EdgeInsets.all(isCompact ? 16 : 18),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 12,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Conversion Progress",
                      style: AppTextStyles.caption.copyWith(
                        fontSize: isCompact ? 12 : 13,
                        color: AppColors.textSecondary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      "${conversionRate.toStringAsFixed(1)}%",
                      style: AppTextStyles.caption.copyWith(
                        fontSize: isCompact ? 12 : 13,
                        color: AppColors.primary,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 12),
                Stack(
                  children: [
                    // Background track
                    Container(
                      height: isCompact ? 8 : 10,
                      decoration: BoxDecoration(
                        color: AppColors.background.withOpacity(0.8),
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    // Progress track
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 800),
                      curve: Curves.easeOutQuart,
                      height: isCompact ? 8 : 10,
                      width: conversionRate == 0
                          ? 0
                          : MediaQuery.of(context).size.width * (conversionRate/100) * 0.6,
                      decoration: BoxDecoration(
                        color: AppColors.primary, // Solid blue instead of gradient
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 10),
                Center(
                  child: Text(
                    "${sales} sales from ${views} clicks",
                    style: AppTextStyles.caption.copyWith(
                      fontSize: isCompact ? 11 : 12,
                      color: AppColors.textSecondary.withOpacity(0.8),
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMetricCard({
    required IconData icon,
    required String label,
    required String value,
    required Color color,
    required bool isCompact,
  }) {
    return Container(
      constraints: BoxConstraints(
        minWidth: isCompact ? 75 : 85,
      ),
      padding: EdgeInsets.all(isCompact ? 14 : 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
        border: Border.all(
          color: Colors.grey.withOpacity(0.1),
          width: 1,
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Icon container
          Container(
            padding: EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              icon,
              size: 20,
              color: color,
            ),
          ),
          SizedBox(height: isCompact ? 8 : 12),
          // Value with better styling
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              value,
              style: AppTextStyles.textFieldTitle.copyWith(
                fontSize: isCompact ? 18 : 20,
                fontWeight: FontWeight.w900,
                color: value == "0" || value == "\$0"
                    ? Colors.grey.shade500
                    : color,
                letterSpacing: -0.5,
              ),
              maxLines: 1,
            ),
          ),
          SizedBox(height: 6),
          // Label with better styling
          Text(
            label,
            style: AppTextStyles.caption.copyWith(
              fontSize: isCompact ? 11 : 12,
              color: AppColors.textSecondary.withOpacity(0.9),
              fontWeight: FontWeight.w600,
              letterSpacing: 0.2,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}