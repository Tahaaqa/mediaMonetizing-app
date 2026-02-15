String? validateClabe(String? value) {
  if (value == null || value.isEmpty) {
    return 'CLABE is required';
  }

  // Remove all non-digit characters
  final clabe = value.replaceAll(RegExp(r'[^0-9]'), '');

  // Check length (18 digits)
  if (clabe.length != 18) {
    return 'CLABE must be 18 digits long';
  }

  // Validate bank code (first 3 digits)
  final bankCode = clabe.substring(0, 3);
  if (!_validateMexicanBankCode(bankCode)) {
    return 'Invalid Mexican bank code';
  }

  // Validate verification digit (last digit)
  if (!_validateClabeCheckDigit(clabe)) {
    return 'Invalid CLABE verification digit';
  }

  return null; // Valid CLABE
}

bool _validateMexicanBankCode(String bankCode) {
  // List of valid Mexican bank codes (partial list)
  const validBankCodes = [
    '002', // Banamex
    '012', // BBVA
    '014', // Santander
    '021', // HSBC
    '030', // Scotiabank
    '036', // Inbursa
    '037', // Intercam Banco
    '042', // Mifel
    '044', // Banorte
    '058', // Banregio
    '062', // Afirme
    '072', // BanBajío
    '127', // Azteca
    '137', // BanCoppel
  ];
  return validBankCodes.contains(bankCode);
}

bool _validateClabeCheckDigit(String clabe) {
  // Weights for MOD10 algorithm
  const weights = [3, 7, 1, 3, 7, 1, 3, 7, 1, 3, 7, 1, 3, 7, 1, 3, 7];
  var sum = 0;

  for (var i = 0; i < weights.length; i++) {
    final digit = int.parse(clabe[i]);
    final product = digit * weights[i];
    // Sum the digits of the product (e.g., 14 becomes 1 + 4)
    sum += product ~/ 10 + product % 10;
  }

  final verificationDigit = int.parse(clabe[17]);
  final calculatedDigit = (10 - (sum % 10)) % 10;

  return verificationDigit == calculatedDigit;
}