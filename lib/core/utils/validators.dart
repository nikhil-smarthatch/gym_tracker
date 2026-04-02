class Validators {
  Validators._();

  static String? validateRequired(String? value, String fieldName) {
    if (value == null || value.trim().isEmpty) {
      return '$fieldName is required';
    }
    return null;
  }

  static String? validateNumber(String? value, String fieldName,
      {double? min, double? max}) {
    if (value == null || value.trim().isEmpty) {
      return '$fieldName is required';
    }

    final number = double.tryParse(value);
    if (number == null) {
      return '$fieldName must be a valid number';
    }

    if (min != null && number < min) {
      return '$fieldName must be at least $min';
    }

    if (max != null && number > max) {
      return '$fieldName must be at most $max';
    }

    return null;
  }

  static String? validatePositiveInt(String? value, String fieldName) {
    if (value == null || value.trim().isEmpty) {
      return '$fieldName is required';
    }

    final number = int.tryParse(value);
    if (number == null) {
      return '$fieldName must be a valid number';
    }

    if (number <= 0) {
      return '$fieldName must be greater than 0';
    }

    return null;
  }

  static String? validateWeight(String? value) {
    return validateNumber(value, 'Weight', min: 0.1, max: 1000);
  }

  static String? validateReps(String? value) {
    return validatePositiveInt(value, 'Reps');
  }

  static String? validateSets(String? value) {
    return validatePositiveInt(value, 'Sets');
  }

  static String? validateAge(String? value) {
    return validateNumber(value, 'Age', min: 10, max: 120);
  }

  static String? validateHeight(String? value) {
    return validateNumber(value, 'Height', min: 50, max: 300);
  }
}
