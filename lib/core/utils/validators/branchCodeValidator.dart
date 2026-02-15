String? validateBranchCode(String? value, {bool lettersAllowed = true}) {
  if (value == null || value.isEmpty) {
    return 'Branch code is required';
  }

  // Remove all whitespace
  final branchCode = value.replaceAll(RegExp(r'\s+'), '');

  // Length validation (most branch codes are 3-12 characters)
  if (branchCode.length < 3 || branchCode.length > 12) {
    return 'Must be 3-12 characters long';
  }

  // Character validation
  if (lettersAllowed) {
    if (!RegExp(r'^[A-Za-z0-9]+$').hasMatch(branchCode)) {
      return 'Only letters and numbers allowed';
    }
  } else {
    if (!RegExp(r'^[0-9]+$').hasMatch(branchCode)) {
      return 'Only numbers allowed';
    }
  }

  return null; // Valid branch code
}