import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../core/utils/colors/appColors.dart';
import '../../../../core/utils/currency/Cur_Decimals.dart';
import '../../../../core/utils/textStyles/textStyles.dart';
import '../../../../core/utils/theme/app_theme.dart';
import '../../domain/Entity/payoutEntity.dart';

class PayoutCard extends StatefulWidget {
  final Payout payout;
  final String curr;

  const PayoutCard({
    super.key,
    required this.payout,
    required this.curr,
  });

  @override
  State<PayoutCard> createState() => _PayoutCardState();
}

class _PayoutCardState extends State<PayoutCard> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _heightAnimation;
  bool _isExpanded = false;
  bool _isExpandable = false;
  bool _hasArrivalDate = false;

  @override
  void initState() {
    super.initState();
    _hasArrivalDate = widget.payout.arriveBy != null && widget.payout.arriveBy!.isNotEmpty;
    _isExpandable = _hasArrivalDate && ['pending', 'processing'].contains(widget.payout.status.toLowerCase());

    _controller = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    _heightAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _toggleExpand() {
    if (!_isExpandable) return;

    setState(() {
      _isExpanded = !_isExpanded;
      if (_isExpanded) {
        _controller.forward();
      } else {
        _controller.reverse();
      }
    });
  }

  String _formatDateTitle(BuildContext context, String dateString) {
    try {
      final date = DateTime.parse(dateString).toLocal();
      return DateFormat('MMM d', Localizations.localeOf(context).toString())
          .format(date);
    } catch (e) {
      return dateString.split('T')[0].replaceAll("-", "/");
    }
  }

  String _formatFullDateTime(BuildContext context, String dateString) {
    try {
      final date = DateTime.parse(dateString).toLocal();
      final locale = Localizations.localeOf(context).toString();
      return DateFormat.yMMMd(locale).add_jm().format(date);
    } catch (e) {
      return dateString;
    }
  }

  String _formatArrivalDate(BuildContext context, String dateString) {
    try {
      final date = DateTime.parse(dateString).toLocal();
      final locale = Localizations.localeOf(context).toString();
      return DateFormat('MMM d, y', locale).format(date);
    } catch (e) {
      return dateString.split('T')[0].replaceAll("-", "/");
    }
  }

  Map<String, dynamic> _getStatusStyle(String status) {
    final lowerStatus = status.toLowerCase();
    switch (lowerStatus) {
      case 'paid':
        return {
          'color': AppColors.success, // Emerald green
          'icon': Icons.verified_rounded,
          'text': 'Succeeded',
          'bgColor': AppColors.success.withOpacity(0.1),
        };
      case 'processing':
        return {
          'color': AppColors.warning, // Gold/Amber
          'icon': Icons.sync_rounded,
          'text': 'Processing',
          'bgColor': AppColors.warning.withOpacity(0.1),
        };
      case 'pending':
        return {
          'color': Colors.grey.shade600, // Gray
          'icon': Icons.pending_actions_rounded,
          'text': 'Pending',
          'bgColor': Colors.grey.shade100,
        };
      case 'failed':
        return {
          'color': AppColors.error, // Red
          'icon': Icons.cancel_rounded,
          'text': 'Failed',
          'bgColor': AppColors.error.withOpacity(0.1),
        };
      case 'canceled':
        return {
          'color': Colors.grey.shade600, // Gray
          'icon': Icons.block_rounded,
          'text': 'Canceled',
          'bgColor': Colors.grey.shade100,
        };
      default:
        return {
          'color': Colors.grey.shade600,
          'icon': Icons.help_outline_rounded,
          'text': 'Unknown',
          'bgColor': Colors.grey.shade100,
        };
    }
  }

  @override
  Widget build(BuildContext context) {
    final statusStyle = _getStatusStyle(widget.payout.status);
    final formattedAmount = CurrencyFormatter.formatAmount(widget.payout.amount, widget.curr);
    final amountParts = formattedAmount.split(" ");
    final amountValue = amountParts.length > 1 ? amountParts[0] : (widget.payout.amount / 100).toStringAsFixed(2);
    final currencySymbol = amountParts.length > 1 ? amountParts[1] : widget.curr.toUpperCase();
    final formattedDate = _formatDateTitle(context, widget.payout.date);
    final arrivalText = _hasArrivalDate ? _formatArrivalDate(context, widget.payout.arriveBy!) : '';

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: AppColors.card,
        border: Border.all(color: AppColors.border, width: 2),
        borderRadius: BorderRadius.circular(AppRadius.card),
        boxShadow: AppShadows.hardBlack(offset: 3),
      ),
      child: Column(
        children: [
          Material(
            color: Colors.transparent,
            child: InkWell(
              borderRadius: BorderRadius.circular(AppRadius.card),
              onTap: _toggleExpand,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        // Left side - Amount and Type
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Bank Transfer',
                                style: AppTextStyles.labelSmall.copyWith(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  Text(
                                    amountValue,
                                    style: AppTextStyles.header.copyWith(
                                      fontSize: 18,
                                      fontWeight: FontWeight.w700,
                                      color: AppColors.darkBlue,
                                      letterSpacing: -0.5,
                                    ),
                                  ),
                                  const SizedBox(width: 4),
                                  Text(
                                    currencySymbol.toUpperCase(),
                                    style: AppTextStyles.bodySmall.copyWith(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),

                        // Right side - Status and Date
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                              decoration: BoxDecoration(
                                color: statusStyle['bgColor'],
                                border: Border.all(color: statusStyle['color'], width: 2),
                                borderRadius: BorderRadius.circular(AppRadius.sm),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(
                                    statusStyle['icon'],
                                    size: 14,
                                    color: statusStyle['color'],
                                  ),
                                  const SizedBox(width: 4),
                                  Text(
                                    statusStyle['text'],
                                    style: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w600,
                                      color: statusStyle['color'],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              formattedDate,
                              style: AppTextStyles.labelSmall.copyWith(
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),

                    // Expand indicator
                    if (_isExpandable)
                      Padding(
                        padding: const EdgeInsets.only(top: 8),
                        child: Icon(
                          _isExpanded
                              ? Icons.keyboard_arrow_up_rounded
                              : Icons.keyboard_arrow_down_rounded,
                          color: AppColors.textMuted,
                          size: 20,
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),

          // Expanded content
          if (_isExpandable && _isExpanded)
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppColors.muted,
                  border: Border.all(color: AppColors.border, width: 2),
                  borderRadius: BorderRadius.circular(AppRadius.md),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.schedule_rounded,
                      size: 16,
                      color: AppColors.foreground,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Expected Arrival',
                            style: AppTextStyles.labelSmall.copyWith(
                              fontSize: 12,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            arrivalText,
                            style: AppTextStyles.labelMedium.copyWith(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}