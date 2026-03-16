import 'package:flutter/material.dart';
import 'package:flutter_multi_formatter/formatters/currency_input_formatter.dart';
import '../../../../core/utils/colors/appColors.dart';
import '../../../../core/utils/theme/app_theme.dart';
import '../../../../core/utils/textStyles/textStyles.dart';

class NumberTextField extends StatelessWidget {
  final TextEditingController controller;
  final String? Function(String?)? validator;

  const NumberTextField({super.key, required this.controller, this.validator});

  @override
  Widget build(BuildContext context) {
    return Container(
      clipBehavior: Clip.none,
      constraints: const BoxConstraints(maxWidth: 160, minWidth: 80),
      height: 50,
      decoration: BoxDecoration(
        color: AppColors.card,
        border: Border.all(color: AppColors.border, width: 2),
        borderRadius: BorderRadius.circular(AppRadius.input),
      ),
      child: Center(
        child: TextFormField(
          style: AppTextStyles.blackBoldTxtLink.copyWith(fontSize: 20),
          controller: controller,
          decoration: InputDecoration(
            hintText: '\$5.00',
            hintStyle: AppTextStyles.blackBoldTxtLink.copyWith(
              fontSize: 18,
              color: AppColors.textMuted,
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
              height: 0.5,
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
