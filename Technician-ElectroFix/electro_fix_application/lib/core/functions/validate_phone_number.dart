String? validatePhoneNumber(String value) {
  if (value.isEmpty) {
    return 'Phone number cannot be empty.';
  } else if (!RegExp(r'^[0-9]+$').hasMatch(value)) {
    return 'Phone number must contain only digits.';
  }
  // Add additional validation rules if needed
  return null;
}