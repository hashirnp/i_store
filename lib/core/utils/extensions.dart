extension EmailValidation on String {
  bool isValidEmail() {
    final emailRegex = RegExp(
      r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
    );
    return emailRegex.hasMatch(this);
  }
}

extension CapFirst on String {
  String capitalizeFirst() {
    if (isEmpty) return this;
    return this[0].toUpperCase() + substring(1);
  }
}

extension PasswordValidation on String {
  bool get hasUpperCase => RegExp(r'[A-Z]').hasMatch(this);
  bool get hasLowerCase => RegExp(r'[a-z]').hasMatch(this);
  bool get hasDigit => RegExp(r'\d').hasMatch(this);
  bool get hasMinLength => length >= 8;

  bool get isValidPassword =>
      hasUpperCase && hasLowerCase && hasDigit && hasMinLength;
}
