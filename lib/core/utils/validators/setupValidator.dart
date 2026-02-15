
String? validatePostCode(String? value) {
  if (value == null || value.isEmpty) {
    return "Postal code is required";
  }

  final trimmedValue = value.trim();

  // Basic sanity checks
  if (trimmedValue.length < 2) {
    return "Too short for postal code";
  }

  if (trimmedValue.length > 12) {
    return "Too long for postal code";
  }

  // Allow alphanumeric with common postal code characters
  // (letters, numbers, space, hyphen)
  if (!RegExp(r'^[a-z0-9\- ]+$', caseSensitive: false).hasMatch(trimmedValue)) {
    return "Invalid characters in postal code";
  }


  return null; // Valid
}

String? validateCity(String? value) {
  if (value == null || value.isEmpty) {
    return "City name is required";
  }

  final trimmedValue = value.trim();

  if (trimmedValue.length < 2) {
    return "City name is too short";
  }

  // Allow basic Latin and accented characters (À-ÿ), spaces, hyphens, apostrophes
  if (!RegExp(r"^[a-zA-ZÀ-ÿ\s\-']+$").hasMatch(trimmedValue)) {
    return "Only letters, spaces, hyphens, and apostrophes allowed";
  }

  return null;
}


String? validateStreet(String? value) {
  if (value == null || value.isEmpty) {
    return "Street address is required";
  }

  final trimmedValue = value.trim();

  if (trimmedValue.length < 4) {
    return "Please enter a complete address";
  }


  // Character validation
  final pattern = RegExp(r"^[a-zA-Z0-9\s\-',./\\]+$");
  if (!pattern.hasMatch(trimmedValue)) {
    return "Contains invalid characters";
  }

  return null;
}



String? validateFirstName(String? value) {
  if (value == null || value.isEmpty) {
    return "Name is required";
  }

  final trimmedValue = value.trim();



  // Allow: A-Z, a-z, space, hyphen, apostrophe
  if (!RegExp(r"^[a-zA-Z\s\-']+$").hasMatch(trimmedValue)) {
    return "Please use letters only";
  }

  return null;
}

String? validateLastName(String? value) {
  if (value == null || value.isEmpty) {
    return "Last name is required";
  }

  final trimmedValue = value.trim();



  // Allow: A-Z, a-z, space, hyphen, apostrophe
  if (!RegExp(r"^[a-zA-Z\s\-']+$").hasMatch(trimmedValue)) {
    return "Please use letters only";
  }

  return null;
}
