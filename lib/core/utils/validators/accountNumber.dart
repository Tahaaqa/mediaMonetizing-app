import 'package:is_valid/is_valid.dart';

String? validateAccNumber (String? value) {
  if (value == null || value.isEmpty){
    return "account number cannot be empty";
  }
  if (!IsValid.validateBankAccountNumber(value.trim())) {
    return "Enter a valid account number";
  }
  return null;
}


String? validateBankCode(String? value) {
  if (value == null || value.isEmpty) {
    return 'Bank code is required';
  }

  // Remove any spaces or special characters
  final bankCode = value.replaceAll(RegExp(r'[^A-Za-z0-9]'), '');

  // Generic validation rules (adjust per country requirements)
  if (bankCode.length < 2 || bankCode.length > 15) {
    return 'Bank code must be 2-15 characters';
  }

  // Country-specific validations could be added here
  // Example: For US routing numbers (could be extended for other countries)
  if (bankCode.length == 9 && RegExp(r'^[0-9]{9}$').hasMatch(bankCode)) {
    // US routing number validation (checksum)
    final digits = bankCode.split('').map(int.parse).toList();
    final checksum = (3 * (digits[0] + digits[3] + digits[6]) +
        7 * (digits[1] + digits[4] + digits[7]) +
        (digits[2] + digits[5] + digits[8])) % 10;
    if (checksum != 0) {
      return 'Invalid US routing number checksum';
    }
  }

  return null;
}

String? validateSortCode(String? value) {
  if (value == null || value.isEmpty) {
    return 'Sort code is required';
  }

  // Accept formats like 12-34-56 or 123456
  final sortCode = value.replaceAll('-', '');

  // Basic validation
  if (sortCode.length != 6) {
    return 'Sort code must be 6 digits (e.g., 12-34-56)';
  }

  if (!RegExp(r'^[0-9]{6}$').hasMatch(sortCode)) {
    return 'Sort code must contain only numbers';
  }

  // Additional validation checks could be added here
  // For example, validating specific bank ranges

  return null;
}

