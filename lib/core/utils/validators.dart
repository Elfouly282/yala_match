import 'package:easy_localization/easy_localization.dart';

import 'app_texts.dart';

class Validators {
  static String? required(String? value) =>
      value == null || value.isEmpty ? 'required' : null;

  static String? displayNamevalidator(String? displayName) {
    if (displayName == null || displayName.isEmpty) {
      return 'Display name cannot be empty';
    }
    if (displayName.length < 3 || displayName.length > 20) {
      return 'Display name must be between 3 and 20 characters';
    }
    return null;
  }

  static String? emailValidator(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter an email';
    }
    if (!RegExp(
      r'\b[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Z|a-z]{2,}\b',
    ).hasMatch(value)) {
      return 'Please enter a valid email';
    }
    return null;
  }

  static String? phoneValidator(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter a phone';
    }

    var digits = value.replaceAll(RegExp(r'\D'), '');
    if (digits.startsWith('966') && digits.length > 9) {
      digits = digits.substring(3);
    }
    if (digits.startsWith('0')) {
      digits = digits.substring(1);
    }
    if (digits.length < 9 || digits.length > 15) {
      return 'Please enter a valid phone';
    }

    return null;
  }

  static String? credentialValidator(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter phone or email';
    }

    if (value.contains('@')) {
      return emailValidator(value);
    }

    return phoneValidator(value);
  }

  static String? passwordValidator(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter a password';
    }
    if (value.length < 8) {
      return 'Password must be at least 8 characters long';
    }
    return null;
  }

  static String? nationalIdValidator(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter a national ID';
    }
    if (value.length != 14) {
      return 'National ID must be at least 14 characters long';
    }
    return null;
  }

  static String? repeatPasswordValidator({String? value, String? password}) {
    if (value != password) {
      return 'Passwords do not match';
    }
    return null;
  }

  static String? genderValidator({String? value}) {
    if (value == null || value.isEmpty) {
      return 'Please enter gender';
    }
    return null;
  }

  static String? imageValidator(String? image) {
    if (image == null || image.isEmpty) {
      return 'Image cannot be empty';
    }
    return null;
  }

  static String? tokenValidator(String? val) {
    if (val == null || val.isEmpty) {
      return 'Token cannot be empty';
    }
    return null;
  }

  static String? ibanValidator(String? value) {
    if (value == null || value.isEmpty) {
      return 'required';
    }
    final normalized = value.replaceAll(' ', '').toUpperCase();
    if (!RegExp(r'^SA\d{15,22}$').hasMatch(normalized)) {
      return tr(AppTexts.ibanInvalid);
    }
    return null;
  }

  static String? taxNumberValidator(String? value) {
    if (value == null || value.isEmpty) {
      return 'required';
    }
    if (!RegExp(r'^\d{15}$').hasMatch(value.trim())) {
      return tr(AppTexts.taxNumberInvalid);
    }
    return null;
  }
}
