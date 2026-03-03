import 'dart:async';

import 'package:fintrack/src/utils/validators/input_validators.dart';

class FormValidators {
  // Combine multiple validators
  static String? Function(String?) combine(List<String? Function(String?)> validators) {
    return (String? value) {
      for (final validator in validators) {
        final error = validator(value);
        if (error != null) return error;
      }
      return null;
    };
  }

  // Validate required field
  static String? validateRequired(String? value, {String fieldName = 'This field'}) {
    if (value == null || value.trim().isEmpty) {
      return '$fieldName is required';
    }
    return null;
  }

  // Validate name field
  static String? validateName(String? value, {String fieldName = 'Name'}) {
    // First check if required
    final requiredError = validateRequired(value, fieldName: fieldName);
    if (requiredError != null) return requiredError;

    final name = value!.trim();

    // Check minimum length
    if (name.length < 2) {
      return '$fieldName must be at least 2 characters long';
    }

    // Check maximum length
    if (name.length > 50) {
      return '$fieldName must be less than 50 characters';
    }

    // Check for valid characters (letters, spaces, hyphens, apostrophes)
    final nameRegex = RegExp(r"^[a-zA-ZàáâäãåąčćęèéêëėįìíîïłńòóôöõøùúûüųūÿýżźñçčšžÀÁÂÄÃÅĄĆČĖĘÈÉÊËÌÍÎÏĮŁŃÒÓÔÖÕØÙÚÛÜŲŪŸÝŻŹÑßÇŒÆČŠŽ∂ð ,.'-]+$");
    if (!nameRegex.hasMatch(name)) {
      return '$fieldName can only contain letters, spaces, hyphens, and apostrophes';
    }

    // Check for consecutive special characters
    if (name.contains(RegExp(r"  |--|''|\.\.|,,|__"))) {
      return '$fieldName cannot contain consecutive special characters';
    }

    // Check for leading/trailing spaces or special characters
    if (name.startsWith(' ') || name.startsWith('-') || name.startsWith("'") || name.startsWith('.')) {
      return '$fieldName cannot start with a space or special character';
    }
    if (name.endsWith(' ') || name.endsWith('-') || name.endsWith("'") || name.endsWith('.')) {
      return '$fieldName cannot end with a space or special character';
    }

    return null;
  }

  // Validate amount field
  static String? validateAmount(String? value, {String fieldName = 'Amount'}) {
    // First check if required
    final requiredError = validateRequired(value, fieldName: fieldName);
    if (requiredError != null) return requiredError;

    final amount = value!.trim();

    // Check if it's a valid number
    final num? parsedAmount = double.tryParse(amount);
    if (parsedAmount == null) {
      return 'Please enter a valid amount';
    }

    // Check if amount is positive
    if (parsedAmount <= 0) {
      return '$fieldName must be greater than zero';
    }

    // Check for reasonable maximum value (optional - adjust as needed)
    const maxAmount = 1000000000; // 1 billion
    if (parsedAmount > maxAmount) {
      return '$fieldName is too large';
    }

    // Check decimal places (optional - limit to 2 decimal places for currency)
    if (amount.contains('.') && amount.split('.')[1].length > 2) {
      return '$fieldName can have up to 2 decimal places';
    }

    return null;
  }

  // Validate email field
  static String? validateEmail(String? value, {String fieldName = 'Email'}) {
    // First check if required
    final requiredError = validateRequired(value, fieldName: fieldName);
    if (requiredError != null) return requiredError;

    final email = value!.trim();

    // Basic email format validation
    final emailRegex = RegExp(
        r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$'
    );

    if (!emailRegex.hasMatch(email)) {
      return 'Please enter a valid email address';
    }

    return null;
  }

  // Validate password field
  static String? validatePassword(String? value, {String fieldName = 'Password'}) {
    // First check if required
    final requiredError = validateRequired(value, fieldName: fieldName);
    if (requiredError != null) return requiredError;

    final password = value!;

    // Check minimum length
    if (password.length < 8) {
      return '$fieldName must be at least 8 characters long';
    }

    // Check for at least one uppercase letter
    if (!password.contains(RegExp(r'[A-Z]'))) {
      return '$fieldName must contain at least one uppercase letter';
    }

    // Check for at least one lowercase letter
    if (!password.contains(RegExp(r'[a-z]'))) {
      return '$fieldName must contain at least one lowercase letter';
    }

    // Check for at least one number
    if (!password.contains(RegExp(r'[0-9]'))) {
      return '$fieldName must contain at least one number';
    }

    // Check for at least one special character
    if (!password.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'))) {
      return '$fieldName must contain at least one special character';
    }

    return null;
  }

  // Validate login form
  static Map<String, String?> validateLoginForm({
    required String email,
    required String password,
  }) {
    final errors = <String, String?>{};

    errors['email'] = validateEmail(email);
    errors['password'] = validatePassword(password);

    return errors;
  }

  // Validate registration form
  static Map<String, String?> validateRegistrationForm({
    required String firstName,
    required String lastName,
    required String email,
    required String password,
    required String confirmPassword,
  }) {
    final errors = <String, String?>{};

    errors['firstName'] = validateName(firstName, fieldName: 'First name');
    errors['lastName'] = validateName(lastName, fieldName: 'Last name');
    errors['email'] = validateEmail(email);
    errors['password'] = validatePassword(password);
    errors['confirmPassword'] = InputValidators.validateConfirmPassword(confirmPassword, password);

    return errors;
  }

  // Validate account form
  static Map<String, String?> validateAccountForm({
    required String name,
    required String? description,
    required String currency,
  }) {
    final errors = <String, String?>{};

    errors['name'] = InputValidators.validateRequired(name, fieldName: 'Account name');
    errors['description'] = InputValidators.validateDescription(description, fieldName: 'Description');
    errors['currency'] = InputValidators.validateCurrency(currency);

    return errors;
  }

  // Validate transaction form
  static Map<String, String?> validateTransactionForm({
    required String amount,
    required String description,
    required DateTime transactionDate,
    required String? notes,
  }) {
    final errors = <String, String?>{};

    errors['amount'] = validateAmount(amount);
    errors['description'] = InputValidators.validateRequired(description, fieldName: 'Description');
    errors['transactionDate'] = InputValidators.validateRequired(transactionDate.toString(), fieldName: 'Date');
    errors['notes'] = InputValidators.validateNotes(notes);

    return errors;
  }

  // Validate budget form
  static Map<String, String?> validateBudgetForm({
    required String name,
    required String amount,
    required DateTime startDate,
    required DateTime endDate,
    required String? description,
    required String alertThreshold,
  }) {
    final errors = <String, String?>{};

    errors['name'] = InputValidators.validateRequired(name, fieldName: 'Budget name');
    errors['amount'] = validateAmount(amount);
    errors['startDate'] = InputValidators.validateRequired(startDate.toString(), fieldName: 'Start date');
    errors['endDate'] = InputValidators.validateRequired(endDate.toString(), fieldName: 'End date');
    errors['description'] = InputValidators.validateDescription(description, fieldName: 'Description');
    errors['alertThreshold'] = InputValidators.validatePercentage(alertThreshold);
    errors['dateRange'] = InputValidators.validateDateRange(startDate, endDate);

    return errors;
  }

  // Validate goal form
  static Map<String, String?> validateGoalForm({
    required String name,
    required String targetAmount,
    required DateTime? targetDate,
    required String? description,
  }) {
    final errors = <String, String?>{};

    errors['name'] = InputValidators.validateRequired(name, fieldName: 'Goal name');
    errors['targetAmount'] = validateAmount(targetAmount, fieldName: 'Target amount');
    errors['targetDate'] = targetDate == null ? null : InputValidators.validateFutureDate(targetDate, fieldName: 'Target date');
    errors['description'] = InputValidators.validateDescription(description, fieldName: 'Description');

    return errors;
  }

  // Validate category form
  static Map<String, String?> validateCategoryForm({
    required String name,
    required String description,
  }) {
    final errors = <String, String?>{};

    errors['name'] = InputValidators.validateRequired(name, fieldName: 'Category name');
    errors['description'] = InputValidators.validateRequired(description, fieldName: 'Description');

    return errors;
  }

  // Validate profile form
  static Map<String, String?> validateProfileForm({
    required String firstName,
    required String lastName,
    required String email,
  }) {
    final errors = <String, String?>{};

    errors['firstName'] = validateName(firstName, fieldName: 'First name');
    errors['lastName'] = validateName(lastName, fieldName: 'Last name');
    errors['email'] = validateEmail(email);

    return errors;
  }

  // Validate password change form
  static Map<String, String?> validatePasswordChangeForm({
    required String currentPassword,
    required String newPassword,
    required String confirmPassword,
  }) {
    final errors = <String, String?>{};

    errors['currentPassword'] = InputValidators.validateRequired(currentPassword, fieldName: 'Current password');
    errors['newPassword'] = validatePassword(newPassword);
    errors['confirmPassword'] = InputValidators.validateConfirmPassword(confirmPassword, newPassword);

    return errors;
  }

  // Check if form has any errors
  static bool hasErrors(Map<String, String?> errors) {
    return errors.values.any((error) => error != null);
  }

  // Get first error message
  static String? getFirstError(Map<String, String?> errors) {
    for (final error in errors.values) {
      if (error != null) return error;
    }
    return null;
  }

  // Clear all errors
  static Map<String, String?> clearErrors(Map<String, String?> errors) {
    final clearedErrors = <String, String?>{};
    for (final key in errors.keys) {
      clearedErrors[key] = null;
    }
    return clearedErrors;
  }

  // Validate form field on change
  static String? validateOnChange(
      String value,
      String? Function(String?) validator, {
        bool validateEmpty = false,
      }) {
    if (!validateEmpty && value.isEmpty) {
      return null;
    }
    return validator(value);
  }

  // Debounced validation
  static Function(String) debouncedValidator({
    required String? Function(String?) validator,
    required void Function(String?) onValidation,
    Duration delay = const Duration(milliseconds: 500),
  }) {
    Timer? timer;

    return (String value) {
      timer?.cancel();
      timer = Timer(delay, () {
        final error = validator(value);
        onValidation(error);
      });
    };
  }
}