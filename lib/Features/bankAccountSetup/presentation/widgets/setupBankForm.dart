import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/utils/banking/BankingRequirements.dart';
import '../../../../core/utils/textStyles/textStyles.dart';
import '../../../../core/utils/theme/app_theme.dart';
import '../../../widgets/CustomButton.dart';
import '../../../widgets/CustomTextField.dart';
import '../bloc/bankingBloc.dart';
import '../bloc/events.dart';
import '../bloc/states.dart';
import '../../../../../../../../../core/utils/colors/appColors.dart';

class SetupBankForm extends StatefulWidget {
  final String country;

  const SetupBankForm({super.key, required this.country});

  @override
  State<SetupBankForm> createState() => _SetupBankFormState();
}

class _SetupBankFormState extends State<SetupBankForm> {
  final _formKey = GlobalKey<FormState>();
  late Map<String, TextEditingController> _controllers;
  late CountryBankingConfig? _countryConfig;

  @override
  void initState() {
    super.initState();
    _countryConfig = CountryBankingRequirements.getConfig(widget.country);
    _initializeControllers();
  }

  void _initializeControllers() {
    _controllers = {};
    if (_countryConfig != null) {
      for (var field in _countryConfig!.requiredFields) {
        _controllers[field.fieldType] = TextEditingController();
      }
    }
  }

  @override
  void dispose() {
    for (var controller in _controllers.values) {
      controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_countryConfig == null) {
      return Center(
        child: Text(
          'Banking configuration not found',
          style: AppTextStyles.blackRegularText.copyWith(
            color: Colors.grey.shade600,
          ),
        ),
      );
    }

    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(AppRadius.card),
        border: Border.all(color: AppColors.border, width: 2),
        boxShadow: AppShadows.card,
      ),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    borderRadius: BorderRadius.circular(AppRadius.sm),
                    border: Border.all(color: AppColors.border, width: 2),
                  ),
                  child: const Icon(
                    Icons.account_balance,
                    color: AppColors.foreground,
                    size: 22,
                  ),
                ),
                const SizedBox(width: 12),
                Text(
                  'Bank Account Setup',
                  style: AppTextStyles.header.copyWith(fontSize: 20),
                ),
              ],
            ),

            const SizedBox(height: 20),
            Divider(height: 1, color: AppColors.border, thickness: 1.5),
            const SizedBox(height: 20),

            // Form Fields
            ..._buildFormFields(),

            // Special note for Colombia
            if (widget.country == 'CO')
              Container(
                margin: const EdgeInsets.only(top: 8, bottom: 16),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppColors.orange.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(AppRadius.sm),
                  border: Border.all(color: AppColors.border, width: 2),
                  boxShadow: AppShadows.hardBlack(offset: 3),
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.info_outline,
                      size: 18,
                      color: AppColors.foreground,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        'Must be a savings account',
                        style: AppTextStyles.caption.copyWith(
                          fontSize: 13,
                          color: AppColors.foreground,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

            const SizedBox(height: 24),

            // Submit Button
            _buildSubmitButton(),
          ],
        ),
      ),
    );
  }

  List<Widget> _buildFormFields() {
    return _countryConfig!.requiredFields.map((field) {
      return Padding(
        padding: const EdgeInsets.only(bottom: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                _getFieldIcon(field.fieldType),
                const SizedBox(width: (8)),
                Text(
                  field.label,
                  style: AppTextStyles.textFieldTitle.copyWith(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: Colors.grey.shade700,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            CustomTextField(
              hintText: field.hint,
              controller: _controllers[field.fieldType]!,
              validator: field.validator,
            ),
            const SizedBox(height: 4),
            Text(
              _getFieldDescription(field.fieldType),
              style: AppTextStyles.caption.copyWith(
                fontSize: 12,
                color: Colors.grey.shade500,
              ),
            ),
          ],
        ),
      );
    }).toList();
  }

  Widget _getFieldIcon(String fieldType) {
    IconData icon;
    Color color;

    switch (fieldType) {
      case 'iban':
        icon = Icons.credit_card;
        color = AppColors.primary;
        break;
      case 'account_number':
        icon = Icons.numbers;
        color = AppColors.primary;
        break;
      case 'swift':
        icon = Icons.language;
        color = AppColors.primary;
        break;
      case 'sort_code':
        icon = Icons.code;
        color = AppColors.primary;
        break;
      case 'bank_code':
        icon = Icons.business;
        color = AppColors.primary;
        break;
      default:
        icon = Icons.edit;
        color = AppColors.primary;
    }

    return Icon(icon, size: 18, color: color);
  }

  String _getFieldDescription(String fieldType) {
    switch (fieldType) {
      case 'iban':
        return "Your International IBAN code";
      case 'account_number':
        return "Your bank account number";
      case 'swift':
        return "SWIFT/BIC code for international transfers";
      case 'sort_code':
        return "Your bank's sort code";
      case 'bank_code':
        return "Your bank's identification code";
      default:
        return "Required banking information";
    }
  }

  Widget _buildSubmitButton() {
    return BlocBuilder<BankingBloc, BankingState>(
      builder: (context, state) {
        if (state is BankingLoading) {
          return Container(
            height: 52,
            width: double.infinity,
            decoration: BoxDecoration(
              color: AppColors.primary.withOpacity(0.3),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Center(child: CircularProgressIndicator()),
          );
        }

        return Custombutton(
          color: AppColors.primary,
          onPressed: () {
            if (_formKey.currentState!.validate()) {
              // Get account number (prioritize IBAN if available, otherwise use account_number)
              final accountNumber =
                  (_controllers['iban']?.text.trim().isNotEmpty == true
                      ? _controllers['iban']!.text.trim()
                      : _controllers['account_number']?.text
                              .trim()
                              .isNotEmpty ==
                          true
                      ? _controllers['account_number']!.text.trim()
                      : _controllers['cbu']?.text.trim().isNotEmpty == true
                      ? _controllers['cbu']!.text.trim()
                      : _controllers['cci']?.text.trim().isNotEmpty == true
                      ? _controllers['cci']!.text.trim()
                      : _controllers['clabe']?.text.trim().isNotEmpty == true
                      ? _controllers['clabe']!.text.trim()
                      : '');

              // Get routing number - check for combined bank_code + branch_code first
              final String? routingNumber;
              if (_controllers['bank_code']?.text.trim().isNotEmpty == true &&
                  _controllers['branch_code']?.text.trim().isNotEmpty == true) {
                // Combine bank_code and branch_code with a separator
                routingNumber =
                    '${_controllers['bank_code']!.text.trim()}${_controllers['branch_code']!.text.trim()}';
              } else if (_controllers['trans_numb']?.text.trim().isNotEmpty ==
                      true &&
                  _controllers['inst_numb']?.text.trim().isNotEmpty == true) {
                routingNumber =
                    '${_controllers['trans_numb']!.text.trim()}${_controllers['inst_numb']!.text.trim()}';
              } else if (_controllers['clear_code']?.text.trim().isNotEmpty ==
                      true &&
                  _controllers['branch_code']?.text.trim().isNotEmpty == true) {
                // Combine clear_code and branch_code
                routingNumber =
                    '${_controllers['clear_code']!.text.trim()}${_controllers['branch_code']!.text.trim()}';
              } else {
                // Fall back to other routing number fields
                routingNumber =
                    _controllers['swift']?.text.trim().isNotEmpty == true
                        ? _controllers['swift']!.text.trim()
                        : _controllers['sort_code']?.text.trim().isNotEmpty ==
                            true
                        ? _controllers['sort_code']!.text.trim()
                        : _controllers['bank_code']?.text.trim().isNotEmpty ==
                            true
                        ? _controllers['bank_code']!.text.trim()
                        : _controllers['routing']?.text.trim().isNotEmpty ==
                            true
                        ? _controllers['routing']!.text.trim()
                        : _controllers['ifsc_code']?.text.trim().isNotEmpty ==
                            true
                        ? _controllers['ifsc_code']!.text.trim()
                        : null;
              }

              context.read<BankingBloc>().add(
                SendBankDetails(
                  accountNumber: accountNumber,
                  routingNumber: routingNumber,
                ),
              );
            }
          },
          height: 52,
          width: double.infinity,
          child: Text(
            'Save Bank Details',
            style: AppTextStyles.buttonText.copyWith(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
          ),
        );
      },
    );
  }
}
