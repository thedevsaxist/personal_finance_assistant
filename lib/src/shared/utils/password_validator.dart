String? passwordValidator(value) {
  if (value!.length < 8) {
    return 'Password must be at least 8 characters';
  }
  if (!RegExp(r'[A-Z]').hasMatch(value)) {
    return 'At least one uppercase letter required';
  }
  if (!RegExp(r'[a-z]').hasMatch(value)) {
    return 'At least one lowercase letter requuired';
  }
  if (!RegExp(r'[0-9]').hasMatch(value)) {
    return 'At least one number requuired';
  }
  if (!RegExp(r'[!@#$%^&*(),.?":{}|<>]').hasMatch(value)) {
    return 'At least one special character requuired';
  }

  return null;
}
