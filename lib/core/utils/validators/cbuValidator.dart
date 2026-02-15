String? validateCbu(String? value) {
  if (value == null || value.isEmpty) {
    return 'CBU is required';
  }

  // Remove all non-digit characters
  final cbu = value.replaceAll(RegExp(r'[^0-9]'), '');

  // Check length (22 digits)
  if (cbu.length != 22) {
    return 'CBU must be 22 digits long';
  }

  // Split into blocks (8-14)
  final block1 = cbu.substring(0, 8);  // Bank + Branch info
  final block2 = cbu.substring(8);     // Account number

  // Validate verification digits
  if (!_validateCbuBlock(block1) || !_validateCbuBlock(block2)) {
    return 'Invalid CBU verification digits';
  }

  return null; // Valid CBU
}

bool _validateCbuBlock(String block) {
  final weights = [3, 1, 7, 9];
  var sum = 0;

  for (var i = 0; i < block.length - 1; i++) {
    final digit = int.parse(block[i]);
    sum += digit * weights[i % 4];
  }

  final verificationDigit = int.parse(block[block.length - 1]);
  final calculatedDigit = (10 - (sum % 10)) % 10;

  return verificationDigit == calculatedDigit;
}