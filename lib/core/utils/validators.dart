String? strongPasswordValidator(String? v) {
  if (v == null || v.isEmpty) return 'Password is required';
  if (v.length < 8) return 'Minimum 8 characters';
  if (!RegExp(r'[A-Z]').hasMatch(v)) return 'Add at least one uppercase letter';
  if (!RegExp(r'[0-9]').hasMatch(v)) return 'Add at least one number';
  return null;
}

String? emailValidator(String? v) {
  if (v == null || v.trim().isEmpty) return 'Email is required';
  final regex = RegExp(r'^[\w\-.]+@([\w\-]+\.)+[\w\-]{2,4}$');
  if (!regex.hasMatch(v.trim())) return 'Enter a valid email address';
  return null;
}

String? requiredFieldValidator(String? v, [String label = 'This field']) {
  if (v == null || v.trim().isEmpty) return '$label is required';
  return null;
}

String? positiveNumberValidator(String? v, [String label = 'Amount']) {
  if (v == null || v.trim().isEmpty) return '$label is required';
  final num? parsed = double.tryParse(v.trim());
  if (parsed == null || parsed <= 0) return 'Enter a valid positive number';
  return null;
}
