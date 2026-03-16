import 'package:flutter/material.dart';
import '../../../../core/utils/banking/BankingRequirements.dart';
import '../../../../core/utils/textStyles/textStyles.dart';
import '../../../widgets/CustomButton.dart';
import '../../domain/entity/BankEntity.dart';
import '../screens/ScreenForUpdate.dart';
import '../../../../../../../../../core/utils/colors/appColors.dart';

class BankExistView extends StatelessWidget {
  final BankEntity bank;

  const BankExistView({super.key, required this.bank});

  @override
  Widget build(BuildContext context) {
    final countryConfig = CountryBankingRequirements.getConfig(bank.country);

    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 15,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header with icon
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppColors.primary.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.account_balance,
                  color: AppColors.primary,
                  size: 28,
                ),
              ),
              const SizedBox(width: 12),
              Text(
                "Bank Account Details",
                style: AppTextStyles.textFieldTitle.copyWith(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: Colors.grey.shade800,
                ),
              ),
            ],
          ),

          const SizedBox(height: 24),
          const Divider(height: 1, color: Colors.grey),
          const SizedBox(height: 24),

          // Country Information
          _buildInfoRow(
            icon: Icons.public,
            label: "COUNTRY",
            value: countryConfig?.countryName ?? "Unknown",
          ),

          const SizedBox(height: 20),

          // Bank Name
          _buildInfoRow(
            icon: Icons.account_balance,
            label: "BANK NAME",
            value: bank.bankName,
          ),

          const SizedBox(height: 20),

          // Account Number (Last 4)
          _buildInfoRow(
            icon: Icons.credit_card,
            label: "ACCOUNT ENDING WITH",
            value: "•••• ${bank.last4.toString()}",
          ),

          const SizedBox(height: 32),
          const Divider(height: 1, color: Colors.grey),
          const SizedBox(height: 24),

          // Update Button
          Custombutton(
            color: AppColors.primary,
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) => ScreenUpdatebank(country: bank.country),
                ),
              );
            },
            height: 52,
            width: MediaQuery.sizeOf(context).width,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.edit, size: 20, color: Colors.white),
                const SizedBox(width: 8),
                Text(
                  'Update Bank Details',
                  style: AppTextStyles.buttonText.copyWith(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoRow({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: AppColors.primary.withOpacity(0.08),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, size: 20, color: AppColors.primary),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: Colors.grey.shade600,
                  letterSpacing: 0.5,
                ),
              ),
              const SizedBox(height: 4),
              Container(
                padding: const EdgeInsets.symmetric(
                  vertical: 12,
                  horizontal: 0,
                ),
                child: Text(
                  value,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: Colors.grey.shade800,
                    letterSpacing: 0.2,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
