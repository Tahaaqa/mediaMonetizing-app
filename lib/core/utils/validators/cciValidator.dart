String? validateCci(String? value) {
  if (value == null || value.isEmpty) {
    return 'CCI is required';
  }

  // Remove all non-digit characters
  final cci = value.replaceAll(RegExp(r'[^0-9]'), '');

  // Check length (20 digits)
  if (cci.length != 20) {
    return 'CCI must be 20 digits long';
  }

  // Validate bank code (first 3 digits)
  final bankCode = cci.substring(0, 3);
  if (!_validatePeruvianBankCode(bankCode)) {
    return 'Invalid bank code';
  }

  // Validate verification digits using MOD11 algorithm
  if (!_validateCciDigits(cci)) {
    return 'Invalid CCI verification digits';
  }

  return null; // Valid CCI
}

bool _validatePeruvianBankCode(String bankCode) {
  // List of valid Peruvian bank codes (partial list)
  const validBankCodes = [
    '002', // BCR
    '003', // BBVA
    '009', // Scotiabank
    '011', // Interbank
    '014', // Pichincha
    '015', // Crediscotia
    '016', // Mi Banco
    '019', // Banco de la Nación
    '023', // Banco del Trabajo
    '034', // Falabella
  ];
  return validBankCodes.contains(bankCode);
}

bool _validateCciDigits(String cci) {
  // MOD11 algorithm for verification
  final weights = [3, 7, 1, 3, 7, 1, 3, 7, 1, 3, 7, 1, 3, 7, 1, 3, 7, 1, 3];
  var sum = 0;

  for (var i = 0; i < weights.length; i++) {
    final digit = int.parse(cci[i]);
    sum += digit * weights[i];
  }

  final verificationDigit = int.parse(cci[cci.length - 1]);
  final calculatedDigit = 11 - (sum % 11);

  // Handle special cases for MOD11
  if (calculatedDigit == 10) return verificationDigit == 0;
  if (calculatedDigit == 11) return verificationDigit == 0;

  return verificationDigit == calculatedDigit;
}