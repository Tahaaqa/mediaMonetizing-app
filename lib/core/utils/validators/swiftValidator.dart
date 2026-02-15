

String? validateSwift(String? value) {
  if (value == null || value.isEmpty) {
    return 'SWIFT/BIC code is required';
  }

  // Remove spaces and convert to uppercase
  final swiftCode = value.replaceAll(' ', '').toUpperCase();

  // Basic pattern check (8 or 11 alphanumeric characters)
  if (!RegExp(r'^[A-Z]{6}[A-Z0-9]{2}([A-Z0-9]{3})?$').hasMatch(swiftCode)) {
    return 'Invalid SWIFT/BIC format (e.g., AAAABBCC or AAAABBCCDDD)';
  }

  // Country code validation (positions 5-6)
  final countryCode = swiftCode.substring(4, 6);
  if (!RegExp(r'^[A-Z]{2}$').hasMatch(countryCode)) {
    return 'Invalid country code in SWIFT/BIC';
  }

  // Location code validation (positions 7-8)
  final locationCode = swiftCode.substring(6, 8);
  if (!RegExp(r'^[A-Z0-9]{2}$').hasMatch(locationCode)) {
    return 'Invalid location code in SWIFT/BIC';
  }

  return null;
}