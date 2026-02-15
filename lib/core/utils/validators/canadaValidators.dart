
String? validateCanadianAccountNumber(String? value) {
  if (value == null || value.isEmpty) {
    return 'Account number is required';
  }

  // Remove any spaces, dashes, or special characters
  String cleanedValue = value.replaceAll(RegExp(r'[\s\-\.]'), '');

  // Check if it contains only digits
  if (!RegExp(r'^\d+$').hasMatch(cleanedValue)) {
    return 'Account number must contain only numbers';
  }

  // Check length (Canadian account numbers are typically 7-12 digits)
  if (cleanedValue.length < 7 || cleanedValue.length > 12) {
    return 'Account number must be between 7 and 12 digits';
  }

  return null; // Valid
}

// Validator for Canadian transit number (5 digits)
String? validateTransitNumber(String? value) {
  if (value == null || value.isEmpty) {
    return 'Transit number is required';
  }

  // Remove any spaces or dashes
  String cleanedValue = value.replaceAll(RegExp(r'[\s\-]'), '');

  // Check if it's exactly 5 digits
  if (!RegExp(r'^\d{5}$').hasMatch(cleanedValue)) {
    return 'Transit number must be 5 digits';
  }

  return null; // Valid
}

// Validator for Canadian institution number (3 digits)
String? validateInstitutionNumber(String? value) {
  if (value == null || value.isEmpty) {
    return 'Institution number is required';
  }

  // Remove any spaces or dashes
  String cleanedValue = value.replaceAll(RegExp(r'[\s\-]'), '');

  // Check if it's exactly 3 digits
  if (!RegExp(r'^\d{3}$').hasMatch(cleanedValue)) {
    return 'Institution number must be 3 digits';
  }

  return null; // Valid
}