

String? validateEmail(String? value) {
    if (value == null || value.isEmpty){
      return "Please enter your email";
    }
    if(!RegExp(r"^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$").hasMatch(value.trim())){
      return "Enter a valid email";
    }
    return null;
  }



String? validatePassword(String? value) {
  if (value == null || value.isEmpty) {
    return 'Please create a password';
  }

  // Check requirements one by one and return at first failure
  if (value.length < 6) {
    return 'Password must be at least 6 characters';
  }



  return null; // Valid password
}
