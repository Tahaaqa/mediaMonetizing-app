import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_charts/charts.dart';
import '../../../../core/utils/colors/appColors.dart';
import '../../../../core/utils/textStyles/textStyles.dart';
import '../../../../core/utils/theme/app_theme.dart';
import '_chartModels.dart';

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
    final maxY = (views > sales ? views : sales).toDouble();
    final double yInterval =
        (maxY <= 4) ? 1.0 : (maxY / 4).ceilToDouble().clamp(1.0, maxY);

    if (views == 0) {
      return Container(
        margin: EdgeInsets.symmetric(
          horizontal: isCompact ? 16 : 24,
          vertical: 8,
        ),
        decoration: BoxDecoration(
          color: AppColors.card,
          borderRadius: BorderRadius.circular(AppRadius.card),
          border: Border.all(color: AppColors.border, width: 2),
          boxShadow: AppShadows.card,
        ),
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Performance",
              style: AppTextStyles.header.copyWith(
                fontSize: isCompact ? 18 : 20,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              "You’ll see charts here once this link starts getting clicks.",
              style: AppTextStyles.caption,
            ),
          ],
        ),
      );
    }

    return Container(
      margin: EdgeInsets.symmetric(
        horizontal: isCompact ? 16 : 24,
        vertical: 8,
      ),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(AppRadius.card),
        border: Border.all(color: AppColors.border, width: 2),
        boxShadow: AppShadows.card,
      ),
      child: Column(
        children: [
          Padding(
            padding: EdgeInsets.fromLTRB(
              isCompact ? 18 : 22,
              18,
              isCompact ? 18 : 22,
              12,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Flexible(
                  child: Text(
                    "Performance",
                    style: AppTextStyles.header.copyWith(
                      fontSize: isCompact ? 18 : 20,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                if (conversionRate > 0)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.secondary,
                      borderRadius: BorderRadius.circular(AppRadius.sm),
                      border: Border.all(color: AppColors.border, width: 2),
                    ),
                    child: Text(
                      "${conversionRate.toStringAsFixed(1)}% CVR",
                      style: AppTextStyles.labelSmall.copyWith(
                        color: AppColors.foreground,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
              ],
            ),
          ),

          Padding(
            padding: EdgeInsets.fromLTRB(
              isCompact ? 18 : 22,
              8,
              isCompact ? 18 : 22,
              4,
            ),
            child: Row(
              children: [
                Expanded(
                  child: _buildKpiCard(
                    icon: Icons.attach_money_outlined,
                    label: "Earned",
                    value: totalEarnings == 0
                        ? "\$0"
                        : _formatCurrency(totalEarnings),
                    iconBg: AppColors.primary,
                    iconColor: AppColors.foreground,
                    accentBorderColor: AppColors.primary,
                    emphasize: true,
                    isCompact: isCompact,
                  ),
                ),
                SizedBox(width: isCompact ? 8 : 10),
                Expanded(
                  child: _buildKpiCard(
                    icon: Icons.visibility_outlined,
                    label: "Clicks",
                    value: _formatNumber(views),
                    iconBg: AppColors.accentBlue.withOpacity(0.18),
                    iconColor: AppColors.accentBlue,
                    accentBorderColor: null,
                    emphasize: false,
                    isCompact: isCompact,
                  ),
                ),
                SizedBox(width: isCompact ? 8 : 10),
                Expanded(
                  child: _buildKpiCard(
                    icon: Icons.shopping_cart_outlined,
                    label: "Sales",
                    value: _formatNumber(sales),
                    iconBg: AppColors.secondary.withOpacity(0.18),
                    iconColor: AppColors.foreground,
                    accentBorderColor: null,
                    emphasize: false,
                    isCompact: isCompact,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 8),

          Container(
            margin: EdgeInsets.fromLTRB(
              isCompact ? 18 : 22,
              0,
              isCompact ? 18 : 22,
              isCompact ? 16 : 20,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Conversion breakdown",
                  style: AppTextStyles.caption.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: isCompact ? 10 : 12),
                SizedBox(
                  height: 170,
                  child: SfCartesianChart(
                    plotAreaBorderWidth: 0,
                    primaryXAxis: CategoryAxis(
                      majorGridLines: const MajorGridLines(width: 0),
                      axisLine: const AxisLine(width: 0),
                      labelStyle: AppTextStyles.labelSmall,
                    ),
                    primaryYAxis: NumericAxis(
                      majorGridLines: MajorGridLines(
                        width: 1,
                        color: AppColors.muted,
                      ),
                      axisLine: const AxisLine(width: 0),
                      majorTickLines: const MajorTickLines(size: 0),
                      labelStyle: AppTextStyles.labelSmall.copyWith(
                        color: AppColors.textSecondary,
                      ),
                      minimum: 0,
                      maximum: maxY == 0 ? 1 : maxY,
                      interval: yInterval,
                      isVisible: true,
                    ),
                    tooltipBehavior: TooltipBehavior(enable: true),
                    series: <ColumnSeries<BarPoint, String>>[
                      ColumnSeries<BarPoint, String>(
                        dataSource: [
                          BarPoint(
                            'Clicks',
                            views.toDouble(),
                            color: AppColors.accentBlue,
                          ),
                          BarPoint(
                            'Sales',
                            sales.toDouble(),
                            color: AppColors.primary,
                          ),
                        ],
                        xValueMapper: (p, _) => p.label,
                        yValueMapper: (p, _) => p.value,
                        pointColorMapper: (p, _) => p.color,
                        borderRadius: BorderRadius.circular(10),
                        width: 0.42,
                        spacing: 0.35,
                        borderColor: AppColors.border,
                        borderWidth: 2,
                        dataLabelSettings: DataLabelSettings(
                          isVisible: true,
                          labelAlignment: ChartDataLabelAlignment.outer,
                          textStyle: AppTextStyles.labelSmall.copyWith(
                            color: AppColors.foreground,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 8),
                SizedBox(
                  height: 120,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SizedBox(
                        height: 80,
                        child: SfCircularChart(
                          series: <DoughnutSeries<PiePoint, String>>[
                            DoughnutSeries<PiePoint, String>(
                              dataSource: _buildDonutData(views, sales),
                              xValueMapper: (p, _) => p.label,
                              yValueMapper: (p, _) => p.displayValue,
                              dataLabelSettings:
                                  const DataLabelSettings(isVisible: false),
                              innerRadius: '72%',
                              strokeColor: AppColors.border,
                              strokeWidth: 2,
                              pointColorMapper: (p, _) => p.color,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 0),
                      Center(
                        child: ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 340),
                          child: _buildDonutLegend(views: views, sales: sales),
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

  List<PiePoint> _buildDonutData(int views, int sales) {
    final converted = sales.clamp(0, views).toDouble();
    final notConverted = (views - sales).clamp(0, views).toDouble();
    // Ensure we always render 2 segments visually, even at 0%/100%.
    final epsilon = (views <= 0) ? 0.0 : (views * 0.01).clamp(0.2, 1.0);
    final convertedDisplay = converted == 0 ? epsilon : converted;
    final notConvertedDisplay = notConverted == 0 ? epsilon : notConverted;

    return [
      PiePoint(
        'Converted',
        converted,
        displayValue: convertedDisplay,
        color: AppColors.teal,
      ),
      PiePoint(
        'Not converted',
        notConverted,
        displayValue: notConvertedDisplay,
        color: AppColors.muted,
      ),
    ];
  }

  Widget _buildDonutLegend({required int views, required int sales}) {
    final converted = sales.clamp(0, views);
    final notConverted = (views - sales).clamp(0, views);

    Widget item({required Color color, required String label, required int v}) {
      return Expanded(
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 0),
          decoration: BoxDecoration(
            color: AppColors.background,
            borderRadius: BorderRadius.circular(AppRadius.sm),
            border: Border.all(color: AppColors.border, width: 2),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 10,
                height: 10,
                decoration: BoxDecoration(
                  color: color,
                  border: Border.all(color: AppColors.border, width: 1.5),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(width: 6),
              Flexible(
                child: Text(
                  '$label: ${_formatNumber(v)}',
                  style: AppTextStyles.labelSmall.copyWith(
                    fontSize: 10,
                    color: AppColors.foreground,
                    fontWeight: FontWeight.w700,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ),
      );
    }

    return Row(
      children: [
        item(color: AppColors.teal, label: 'Converted', v: converted),
        const SizedBox(width: 10),
        item(color: AppColors.muted, label: 'Not', v: notConverted),
      ],
    );
  }

  Widget _buildKpiCard({
    required IconData icon,
    required String label,
    required String value,
    required Color iconBg,
    required Color iconColor,
    required Color? accentBorderColor,
    required bool emphasize,
    required bool isCompact,
  }) {
    return Container(
      padding: EdgeInsets.all(isCompact ? 10 : 12),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.border, width: 2),
        boxShadow: emphasize
            ? AppShadows.hardBlack(offset: 4)
            : AppShadows.hardBlack(offset: 3),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              color: iconBg,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: AppColors.border, width: 1.5),
            ),
            child: Icon(icon, size: 12, color: iconColor),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: FittedBox(
              fit: BoxFit.scaleDown,
              alignment: Alignment.centerLeft,
              child: Text(
                value,
                maxLines: 1,
                overflow: TextOverflow.visible,
                style: AppTextStyles.header.copyWith(
                  fontSize:
                      emphasize ? (isCompact ? 17 : 18) : (isCompact ? 16 : 18),
                  color: AppColors.foreground,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // (Old KPI tile helpers removed; replaced by _buildKpiCard)
}