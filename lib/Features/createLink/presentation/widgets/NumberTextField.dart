import 'package:flutter/material.dart';
import 'package:flutter_multi_formatter/formatters/currency_input_formatter.dart';
import '../../../../core/utils/textStyles/textStyles.dart';

class NumberTextField extends StatelessWidget {
  final TextEditingController controller;
  final String? Function(String?)? validator;

  const NumberTextField({super.key, required this.controller, this.validator});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isSmallScreen = screenWidth < 400;

    return Container(
      clipBehavior: Clip.none,
      constraints: BoxConstraints(maxWidth: 160, minWidth: 80),
      height: 50,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: Colors.grey.withOpacity(.1),
      ),
      child: Center(
        child: TextFormField(
          style: AppTextStyles.blackBoldTxtLink.copyWith(fontSize: 20),
          controller: controller,
          decoration: InputDecoration(
            hintText: '\$5.00',
            hintStyle: AppTextStyles.blackBoldTxtLink.copyWith(
              fontSize: 18,
              color: Colors.grey[700],
              fontWeight: FontWeight.w800,
            ),
            border: InputBorder.none,
            enabledBorder: InputBorder.none,
            focusedBorder: InputBorder.none,
            errorBorder: InputBorder.none,
            focusedErrorBorder: InputBorder.none,
            contentPadding: const EdgeInsets.symmetric(horizontal: 12),
            counterText: "",
            filled: false,
            errorStyle: const TextStyle(
              fontSize: 12,
              height: 0.5, // Reduce error text height
            ),
          ),
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          validator: validator,
          inputFormatters: [
            CurrencyInputFormatter(mantissaLength: 2, leadingSymbol: "\$"),
          ],
          textAlign: TextAlign.center,
          showCursor: true,
          maxLength: 7,
        ),
      ),
    );
  }
}
