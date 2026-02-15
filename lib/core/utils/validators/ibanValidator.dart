
import 'package:iban/iban.dart';

String? validateIban (String? value) {
  if (value == null || value.isEmpty){
    return "Iban cannot be empty";
  }
  if(!isValid(value.trim())){
    return "Enter a valid Iban";
  }
  return null;
}
