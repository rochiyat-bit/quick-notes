import 'string_utils.dart';

/// Input validation utilities
class Validators {
  Validators._();

  /// Validate note title
  static String? validateNoteTitle(String? value) {
    if (StringUtils.isBlank(value)) {
      return 'Title cannot be empty';
    }
    if (value!.length > 200) {
      return 'Title is too long (max 200 characters)';
    }
    return null;
  }

  /// Validate note content
  static String? validateNoteContent(String? value) {
    if (StringUtils.isBlank(value)) {
      return 'Content cannot be empty';
    }
    if (value!.length > 50000) {
      return 'Content is too long (max 50,000 characters)';
    }
    return null;
  }

  /// Validate category name
  static String? validateCategoryName(String? value) {
    if (StringUtils.isBlank(value)) {
      return 'Category name cannot be empty';
    }
    if (value!.length > 50) {
      return 'Category name is too long (max 50 characters)';
    }
    return null;
  }

  /// Validate tag name
  static String? validateTagName(String? value) {
    if (StringUtils.isBlank(value)) {
      return 'Tag name cannot be empty';
    }
    if (value!.length > 30) {
      return 'Tag name is too long (max 30 characters)';
    }
    if (!RegExp(r'^[a-zA-Z0-9_-]+$').hasMatch(value)) {
      return 'Tag can only contain letters, numbers, _ and -';
    }
    return null;
  }

  /// Validate email
  static String? validateEmail(String? value) {
    if (StringUtils.isBlank(value)) {
      return 'Email cannot be empty';
    }
    if (!StringUtils.isEmail(value)) {
      return 'Please enter a valid email';
    }
    return null;
  }

  /// Validate required field
  static String? validateRequired(String? value, String fieldName) {
    if (StringUtils.isBlank(value)) {
      return '$fieldName is required';
    }
    return null;
  }

  /// Validate min length
  static String? validateMinLength(String? value, int minLength, String fieldName) {
    if (value == null || value.length < minLength) {
      return '$fieldName must be at least $minLength characters';
    }
    return null;
  }

  /// Validate max length
  static String? validateMaxLength(String? value, int maxLength, String fieldName) {
    if (value != null && value.length > maxLength) {
      return '$fieldName must be at most $maxLength characters';
    }
    return null;
  }

  /// Validate URL
  static String? validateUrl(String? value) {
    if (StringUtils.isBlank(value)) {
      return null; // Optional field
    }
    if (!StringUtils.isUrl(value)) {
      return 'Please enter a valid URL';
    }
    return null;
  }

  /// Validate hex color code
  static String? validateHexColor(String? value) {
    if (StringUtils.isBlank(value)) {
      return 'Color cannot be empty';
    }
    if (!RegExp(r'^#?[0-9A-Fa-f]{6}$').hasMatch(value!)) {
      return 'Invalid color format (use #RRGGBB)';
    }
    return null;
  }

  /// Validate positive number
  static String? validatePositiveNumber(String? value, String fieldName) {
    if (StringUtils.isBlank(value)) {
      return '$fieldName cannot be empty';
    }
    final number = int.tryParse(value!);
    if (number == null || number <= 0) {
      return '$fieldName must be a positive number';
    }
    return null;
  }

  /// Validate number in range
  static String? validateNumberInRange(
    String? value,
    int min,
    int max,
    String fieldName,
  ) {
    if (StringUtils.isBlank(value)) {
      return '$fieldName cannot be empty';
    }
    final number = int.tryParse(value!);
    if (number == null) {
      return '$fieldName must be a number';
    }
    if (number < min || number > max) {
      return '$fieldName must be between $min and $max';
    }
    return null;
  }
}
