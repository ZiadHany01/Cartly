abstract final class AuthValidators {
  static final _emailRegExp = RegExp(
    r'^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$',
  );
  static final _uppercaseRegExp = RegExp(r'[A-Z]');
  static final _digitRegExp = RegExp(r'[0-9]');
  static final _specialCharRegExp = RegExp(
    r'[!@#$%^&*(),.?":{}|<>_\-+=/\\\[\]`~;]',
  );

  static String? validateFullName(String? value) {
    final trimmed = (value ?? '').trim();
    if (trimmed.isEmpty) {
      return 'Please enter your full name.';
    }
    if (trimmed.length < 2) {
      return 'Full name must be at least 2 characters.';
    }
    return null;
  }

  static String? validateEmail(String? value) {
    final trimmed = (value ?? '').trim();
    if (trimmed.isEmpty) {
      return 'Please enter your email address.';
    }
    if (!_emailRegExp.hasMatch(trimmed)) {
      return 'Please enter a valid email address.';
    }
    return null;
  }

  static String? validateLoginPassword(String? value) {
    final raw = value ?? '';
    if (raw.isEmpty) {
      return 'Please enter your password.';
    }
    return null;
  }

  static String? validateSignUpPassword(String? value) {
    final raw = value ?? '';
    if (raw.isEmpty) {
      return 'Please create a password.';
    }
    if (raw.length < 8) {
      return 'Password must be at least 8 characters.';
    }
    if (!_uppercaseRegExp.hasMatch(raw)) {
      return 'Include at least one uppercase letter.';
    }
    if (!_digitRegExp.hasMatch(raw)) {
      return 'Include at least one number.';
    }
    if (!_specialCharRegExp.hasMatch(raw)) {
      return 'Include at least one special character.';
    }
    return null;
  }
}
