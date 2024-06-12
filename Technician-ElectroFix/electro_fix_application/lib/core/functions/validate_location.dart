String? validateLocation(String value) {
  if (value.isEmpty) {
    return 'Location cannot be empty.';
  }
  return null;
}