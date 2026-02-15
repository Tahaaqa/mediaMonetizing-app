String? validateHongKongClearingCode(String? value) {
  if (value == null || value.isEmpty) {
    return 'Clearing code is required';
  }

  // Remove any spaces or dashes
  String cleanedValue = value.replaceAll(RegExp(r'[\s\-]'), '');

  // Hong Kong clearing codes are exactly 6 digits (bank code + branch code)
  if (!RegExp(r'^\d{6}$').hasMatch(cleanedValue)) {
    return 'Clearing code must be 6 digits';
  }

  return null; // Valid
}