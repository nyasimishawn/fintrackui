import 'package:fintrack/src/utils/validators/input_validators.dart';

extension StringExtensions on String {
  // Capitalize first letter of each word
  String get capitalizeWords {
    if (isEmpty) return this;
    return split(' ').map((word) {
      if (word.isEmpty) return word;
      return word[0].toUpperCase() + word.substring(1).toLowerCase();
    }).join(' ');
  }

  // Capitalize first letter only
  String get capitalizeFirst {
    if (isEmpty) return this;
    return this[0].toUpperCase() + substring(1).toLowerCase();
  }

  // Convert to camel case
  String get toCamelCase {
    if (isEmpty) return this;
    final words = split(RegExp(r'[_\s]+'));
    final firstWord = words.first.toLowerCase();
    final otherWords = words.sublist(1).map((word) => word.capitalizeFirst);
    return firstWord + otherWords.join();
  }

  // Convert to snake case
  String get toSnakeCase {
    if (isEmpty) return this;
    return replaceAll(RegExp(r'[\s-]'), '_').toLowerCase();
  }

  // Convert to kebab case
  String get toKebabCase {
    if (isEmpty) return this;
    return replaceAll(RegExp(r'[\s_]'), '-').toLowerCase();
  }

  // Remove all whitespace
  String get removeWhitespace {
    return replaceAll(RegExp(r'\s+'), '');
  }

  // Truncate with ellipsis
  String truncate(int maxLength, {String ellipsis = '...'}) {
    if (length <= maxLength) return this;
    return substring(0, maxLength - ellipsis.length) + ellipsis;
  }

  // Check if string is a valid email
  bool get isEmail {
    return InputValidators.validateEmail(this) == null;
  }

  // Check if string is a valid URL
  bool get isUrl {
    final urlRegex = RegExp(
      r'^(https?://)?([\w-]+\.)+[\w-]+(/[\w-./?%&=]*)?$',
      caseSensitive: false,
    );
    return urlRegex.hasMatch(this);
  }

  // Check if string is numeric
  bool get isNumeric {
    return double.tryParse(this) != null;
  }

  // Check if string is integer
  bool get isInteger {
    return int.tryParse(this) != null;
  }

  // Check if string is a valid phone number (basic)
  bool get isPhoneNumber {
    final phoneRegex = RegExp(r'^[+]*[(]{0,1}[0-9]{1,4}[)]{0,1}[-\s\./0-9]*$');
    return phoneRegex.hasMatch(this);
  }

  // Extract numbers from string
  String get extractNumbers {
    return replaceAll(RegExp(r'[^\d]'), '');
  }

  // Extract letters from string
  String get extractLetters {
    return replaceAll(RegExp(r'[^a-zA-Z]'), '');
  }

  // Mask string (for sensitive data)
  String mask({int visibleStart = 0, int visibleEnd = 0, String maskChar = '*'}) {
    if (length <= visibleStart + visibleEnd) return this;

    final start = substring(0, visibleStart);
    final end = visibleEnd > 0 ? substring(length - visibleEnd) : '';
    final masked = maskChar * (length - visibleStart - visibleEnd);

    return start + masked + end;
  }

  // Convert to initials (e.g., "John Doe" -> "JD")
  String get toInitials {
    if (isEmpty) return '';
    final words = split(' ').where((word) => word.isNotEmpty).toList();
    if (words.isEmpty) return '';

    if (words.length == 1) {
      return words.first[0].toUpperCase();
    }

    return '${words.first[0]}${words.last[0]}'.toUpperCase();
  }

  // Check if string contains only alphabetic characters
  bool get isAlphabetic {
    return RegExp(r'^[a-zA-Z]+$').hasMatch(this);
  }

  // Check if string contains only alphanumeric characters
  bool get isAlphanumeric {
    return RegExp(r'^[a-zA-Z0-9]+$').hasMatch(this);
  }

  // Count words in string
  int get wordCount {
    if (isEmpty) return 0;
    return split(RegExp(r'\s+')).where((word) => word.isNotEmpty).length;
  }

  // Reverse string
  String get reversed {
    return split('').reversed.join();
  }

  // Check if string is palindrome
  bool get isPalindrome {
    if (isEmpty) return true;
    final cleaned = toLowerCase().replaceAll(RegExp(r'[^a-z0-9]'), '');
    return cleaned == cleaned.reversed;
  }

  // Convert to slug (URL-friendly)
  String get toSlug {
    return toLowerCase()
        .replaceAll(RegExp(r'[^a-z0-9\s-]'), '')
        .replaceAll(RegExp(r'\s+'), '-')
        .replaceAll(RegExp(r'-+'), '-')
        .trim();
  }

  // Parse to double with fallback
  double toDouble({double fallback = 0.0}) {
    return double.tryParse(this) ?? fallback;
  }

  // Parse to int with fallback
  int toInt({int fallback = 0}) {
    return int.tryParse(this) ?? fallback;
  }

  // Check if string is blank (null, empty, or only whitespace)
  bool get isBlank {
    return trim().isEmpty;
  }

  // Check if string is not blank
  bool get isNotBlank {
    return !isBlank;
  }

  // Remove diacritics (accents)
  String get removeDiacritics {
    const withDia = 'ÀÁÂÃÄÅàáâãäåÒÓÔÕÕÖØòóôõöøÈÉÊËèéêëðÇçÐÌÍÎÏìíîïÙÚÛÜùúûüÑñŠšŸÿýŽž';
    const withoutDia = 'AAAAAAaaaaaaOOOOOOOooooooEEEEeeeeeCcDIIIIiiiiUUUUuuuuNnSsYyyZz';

    String result = this;
    for (int i = 0; i < withDia.length; i++) {
      result = result.replaceAll(withDia[i], withoutDia[i]);
    }

    return result;
  }

  // Wrap string with prefix and suffix
  String wrap({String prefix = '', String suffix = ''}) {
    return '$prefix$this$suffix';
  }

  // Repeat string n times
  String repeat(int n) {
    if (n <= 0) return '';
    return List.filled(n, this).join();
  }
}