String? validateIdentityNumber(String value) {
  if (value.isEmpty) {
    return 'Identification number cannot be empty.';
  }
  return null;
}