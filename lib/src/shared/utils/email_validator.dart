String? emailValidator(value) {
  final RegExp emailRegEx =
      RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$');

  if (!emailRegEx.hasMatch(value!)) {
    return 'Please enter a valid email';
  }

  return null;
}
