import 'package:flutter/material.dart';
import '../../../../core/utils/colors/appColors.dart';
import '../../../../core/utils/textStyles/textStyles.dart';
import '../../../widgets/CustomButton.dart';

class ExpireLinkWidget extends StatelessWidget {
  final VoidCallback expireMethod;
  final bool isLoading;

  const ExpireLinkWidget({
    super.key,
    required this.expireMethod,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: SizedBox(
        width: double.infinity,
        height: 50,
        child: Custombutton(
          onPressed: isLoading ? () {} : expireMethod,
          color: isLoading
              ? AppColors.primary.withOpacity(0.5)
              : Colors.red.withOpacity(.15),
          child: isLoading
              ? const SizedBox(
            width: 20,
            height: 20,
            child: CircularProgressIndicator(
              strokeWidth: 2,
              color: Colors.white,
            ),
          )
              : Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.lock,
                size: 18,
                color: Colors.red,
              ),
              const SizedBox(width: 8),
              Text(
                "Expire Link",
                style: AppTextStyles.blackRegularTitle.copyWith(
                  color: Colors.red,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}