String? validateRoutingNumber(String? input) {
  if (input == null || input.isEmpty) {
    return 'Routing number is required';
  }

  // Remove any non-digit characters
  final cleanedInput = input.replaceAll(RegExp(r'[^\d]'), '');

  // Check length (must be 9 digits)
  if (cleanedInput.length != 9) {
    return 'Routing number must be 9 digits';
  }

  // Validate using the ABA check digit algorithm
  if (!_isValidRoutingNumber(cleanedInput)) {
    return 'Invalid routing number';
  }

  return null; // Return null if valid
}

bool _isValidRoutingNumber(String routingNumber) {
  // The routing number must pass the MOD 10 check
  final digits = routingNumber.split('').map(int.parse).toList();

  // Weights for the check digit algorithm (3, 7, 1 repeated)
  const weights = [3, 7, 1, 3, 7, 1, 3, 7, 1];

  int sum = 0;

  for (int i = 0; i < digits.length; i++) {
    sum += digits[i] * weights[i];
  }

  // The sum must be a multiple of 10
  return sum % 10 == 0;
}

String? validateIfsc(String? value) {
  if (value == null || value.isEmpty) {
    return 'IFSC code is required';
  }

  // Remove spaces and convert to uppercase
  final ifscCode = value.replaceAll(' ', '').toUpperCase();

  // Basic pattern check (11 characters: 4 letters + 0 + 6 alphanumeric)
  if (!RegExp(r'^[A-Z]{4}0[A-Z0-9]{6}$').hasMatch(ifscCode)) {
    return 'Invalid IFSC format (e.g. SBIN0001234)';
  }

  // First 4 characters must be letters (bank code)
  final bankCode = ifscCode.substring(0, 4);
  if (!RegExp(r'^[A-Z]{4}$').hasMatch(bankCode)) {
    return 'First 4 characters must be letters';
  }

  // Fifth character must be zero
  if (ifscCode[4] != '0') {
    return '5th character must be zero (0)';
  }

  // Last 6 characters can be alphanumeric (branch code)
  final branchCode = ifscCode.substring(5);
  if (!RegExp(r'^[A-Z0-9]{6}$').hasMatch(branchCode)) {
    return 'Invalid branch code format';
  }

  return null; // Valid IFSC
}