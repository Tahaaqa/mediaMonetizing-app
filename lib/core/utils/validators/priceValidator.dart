


String? validateAmount (String? value) {
  if (value == null || value.isEmpty) {
    return '';
  }
  final number = double.tryParse(value.substring(1).replaceAll(',', ''));
  if (number == null || number < 5.00 || number > 500.00) {
    return '';
  }
  return null;
}
