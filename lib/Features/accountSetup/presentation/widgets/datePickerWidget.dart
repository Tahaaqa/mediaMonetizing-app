import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../../../core/utils/colors/appColors.dart';

class CustomDatePicker extends StatelessWidget {
  final String? date;
  const CustomDatePicker({super.key, this.date});

  String _formatDate(String? dateString) {
    if (dateString == null) return "Choose date";

    try {
      final parsedDate = DateFormat('yyyy-MM-dd').parse(dateString);
      return DateFormat('MMM dd, yyyy').format(parsedDate);
    } catch (e) {
      return dateString;
    }
  }

  @override
  Widget build(BuildContext context) {
    final hasValue = date != null;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color:
              hasValue ? Color(0xFF4CAF50).withOpacity(0.3) : Colors.grey[300]!,
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color:
                  hasValue
                      ? AppColors.primary.withOpacity(0.1)
                      : Colors.grey[100],
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.cake_rounded,
              color: hasValue ? AppColors.primary : Colors.grey[600],
              size: 20,
            ),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Date of Birth',
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey[600],
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  _formatDate(date),
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: hasValue ? FontWeight.w600 : FontWeight.w500,
                    color: hasValue ? Colors.grey[800] : Colors.grey[500],
                  ),
                ),
              ],
            ),
          ),
          Icon(
            hasValue
                ? Icons.event_available_rounded
                : Icons.calendar_month_rounded,
            color: hasValue ? AppColors.primary : Colors.grey[400],
            size: 22,
          ),
        ],
      ),
    );
  }
}
