import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../core/utils/colors/appColors.dart';
import '../../../../core/utils/currency/Cur_Decimals.dart';
import '../../../../core/utils/textStyles/textStyles.dart';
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
    _isExpandable = _hasArrivalDate && ['pending', 'in transit'].contains(widget.payout.status.toLowerCase());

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
          'color': Color(0xFF10B981), // Emerald green
          'icon': Icons.verified_rounded,
          'text': 'Success',
          'bgColor': Color(0xFF10B981).withOpacity(0.1),
        };
      case 'failed':
        return {
          'color': Color(0xFFEF4444), // Red
          'icon': Icons.cancel_rounded,
          'text': 'Declined',
          'bgColor': Color(0xFFEF4444).withOpacity(0.1),
        };
      case 'pending':
        return {
          'color': Color(0xFFF59E0B), // Amber
          'icon': Icons.pending_actions_rounded,
          'text': 'Processing',
          'bgColor': Color(0xFFF59E0B).withOpacity(0.1),
        };
      case 'in transit':
        return {
          'color': Color(0xFF3B82F6), // Blue
          'icon': Icons.rocket_launch_rounded,
          'text': 'On the Way',
          'bgColor': Color(0xFF3B82F6).withOpacity(0.1),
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
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          Material(
            color: Colors.transparent,
            child: InkWell(
              borderRadius: BorderRadius.circular(16),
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
                                style: AppTextStyles.caption.copyWith(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.grey.shade500,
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
                                    style: TextStyle(
                                      fontSize: 14,
                                      color: Colors.grey.shade600,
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
                                borderRadius: BorderRadius.circular(20),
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
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.grey.shade500,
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
                          color: Colors.grey.shade400,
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
                  color: Colors.grey.shade50,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.schedule_rounded,
                      size: 16,
                      color: Colors.grey.shade600,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Expected Arrival',
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.grey.shade600,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            arrivalText,
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.grey.shade800,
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