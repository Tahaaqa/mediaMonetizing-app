import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/utils/CustomSnackBar.dart';
import '../../../../core/utils/colors/appColors.dart';
import '../../../../core/utils/textStyles/textStyles.dart';
import '../../../../serviceLocator.dart';
import '../bloc/bankingBloc.dart';
import '../bloc/states.dart';
import '../widgets/setupBankForm.dart';

class ScreenUpdatebank extends StatefulWidget {
  final String country;
  const ScreenUpdatebank({super.key, required this.country});

  @override
  State<ScreenUpdatebank> createState() => _ScreenUpdatebankState();
}

class _ScreenUpdatebankState extends State<ScreenUpdatebank> {
  @override
  Widget build(BuildContext context) {
    return BlocProvider<BankingBloc>(
      create: (_) => getIt<BankingBloc>(),
      child: BlocListener<BankingBloc, BankingState>(
        listener: (context, state) {
          if (state is BankingFailed) {
            showCustomSnackBar(context, state.message);
          }
          if (state is BankingSuccess) {
            Navigator.of(context).pop();
            Navigator.of(context).pop();
          }
        },
        child: Scaffold(
          backgroundColor: Colors.white,
          body: SafeArea(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header with gradient background
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.fromLTRB(24, 24, 24, 32),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          AppColors.mainBlue.withOpacity(0.9),
                          AppColors.mainBlue.withOpacity(0.7),
                        ],
                      ),
                      borderRadius: const BorderRadius.only(
                        bottomLeft: Radius.circular(24),
                        bottomRight: Radius.circular(24),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Back button with improved styling
                        Container(
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.2),
                            shape: BoxShape.circle,
                          ),
                          child: IconButton(
                            onPressed: () => Navigator.of(context).pop(),
                            icon: const Icon(
                              Icons.arrow_back,
                              color: Colors.white,
                            ),
                          ),
                        ),
                        const SizedBox(height: 20),
                        Text(
                          "Secure Banking Setup",
                          style: AppTextStyles.header.copyWith(
                            color: Colors.white,
                            fontSize: 28,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          "Your financial security is our top priority. Let's get your earnings transferred securely to your account.",
                          style: AppTextStyles.caption.copyWith(
                            fontSize: 14,
                            color: Colors.white.withOpacity(0.9),
                            height: 1.5,
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Form section
                  Padding(
                    padding: const EdgeInsets.fromLTRB(24, 32, 24, 40),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Security badge
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                color: AppColors.accentBlue.withOpacity(0.1),
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(
                                Icons.lock_outline,
                                color: AppColors.accentBlue,
                                size: 20,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Text(
                              "256-bit SSL encryption • Fully secure",
                              style: AppTextStyles.caption.copyWith(
                                fontSize: 12,
                                color: Colors.grey.shade600,
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 28),

                        // Form title
                        Text(
                          "Bank Account Details",
                          style: AppTextStyles.textFieldTitle.copyWith(
                            fontSize: 20,
                            fontWeight: FontWeight.w700,
                            color: AppColors.mainBlue,
                          ),
                        ),

                        const SizedBox(height: 8),

                        Text(
                          "Please provide your banking information to receive payments",
                          style: AppTextStyles.caption.copyWith(
                            fontSize: 13,
                            color: Colors.grey.shade600,
                          ),
                        ),

                        const SizedBox(height: 24),

                        // Bank form
                        SetupBankForm(country: widget.country),

                        const SizedBox(height: 20),

                        // Additional info
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: Colors.blue.shade50,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Icon(
                                Icons.info_outline,
                                color: AppColors.mainBlue,
                                size: 20,
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Text(
                                  "Your bank details are encrypted and stored securely. We never share your financial information with third parties.",
                                  style: AppTextStyles.caption.copyWith(
                                    fontSize: 12,
                                    color: Colors.blue.shade800,
                                  ),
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
            ),
          ),
        ),
      ),
    );
  }
}
