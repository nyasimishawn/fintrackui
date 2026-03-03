import 'package:intl/intl.dart';
import 'package:fintrack/src/constants/app_constants.dart';

class CurrencyFormatter {
  static final NumberFormat _currencyFormat = NumberFormat.currency(
    symbol: AppConstants.defaultCurrencySymbol,
    decimalDigits: AppConstants.decimalPlaces,
  );

  static final NumberFormat _compactCurrencyFormat = NumberFormat.compactCurrency(
    symbol: AppConstants.defaultCurrencySymbol,
    decimalDigits: AppConstants.decimalPlaces,
  );

  // Main format method with optional parameters
  static String format(double amount, {String? currency, int? decimalDigits}) {
    if (currency != null || decimalDigits != null) {
      final symbol = currency != null ? _getCurrencySymbol(currency) : AppConstants.defaultCurrencySymbol;
      final digits = decimalDigits ?? AppConstants.decimalPlaces;

      final format = NumberFormat.currency(
        symbol: symbol,
        decimalDigits: digits,
      );
      return format.format(amount);
    }
    return _currencyFormat.format(amount);
  }

  // Format amount without currency symbol
  static String formatWithoutSymbol(double amount, {int? decimalDigits}) {
    final format = NumberFormat.decimalPattern();
    format.minimumFractionDigits = decimalDigits ?? AppConstants.decimalPlaces;
    format.maximumFractionDigits = decimalDigits ?? AppConstants.decimalPlaces;
    return format.format(amount);
  }

  // Format amount with compact notation (e.g., 1.5K, 2.3M)
  static String formatCompact(double amount, {String? currency}) {
    if (currency != null) {
      final symbol = _getCurrencySymbol(currency);
      final format = NumberFormat.compactCurrency(
        symbol: symbol,
        decimalDigits: AppConstants.decimalPlaces,
      );
      return format.format(amount);
    }
    return _compactCurrencyFormat.format(amount);
  }

  // Parse currency string to double
  static double? parse(String value) {
    try {
      // Remove currency symbol and any non-numeric characters except decimal point
      final cleanValue = value.replaceAll(RegExp(r'[^\d.-]'), '');
      return double.tryParse(cleanValue);
    } catch (e) {
      return null;
    }
  }

  // Format amount for input field (without symbol, with proper decimal places)
  static String formatForInput(double amount, {int? decimalDigits}) {
    final format = NumberFormat.decimalPattern();
    format.minimumFractionDigits = 0;
    format.maximumFractionDigits = decimalDigits ?? AppConstants.maxDecimalPlaces;
    return format.format(amount);
  }

  // Format percentage
  static String formatPercentage(double percentage, {int decimalDigits = 1}) {
    final format = NumberFormat.decimalPattern();
    format.minimumFractionDigits = decimalDigits;
    format.maximumFractionDigits = decimalDigits;
    return '${format.format(percentage)}%';
  }

  // Format amount with custom locale
  static String formatWithLocale(double amount, String locale, {String? currency}) {
    final symbol = currency != null ? _getCurrencySymbol(currency) : AppConstants.defaultCurrencySymbol;
    final format = NumberFormat.currency(
      locale: locale,
      symbol: symbol,
      decimalDigits: AppConstants.decimalPlaces,
    );
    return format.format(amount);
  }

  // Get currency symbol for currency code
  static String _getCurrencySymbol(String currencyCode) {
    final symbols = {
      'USD': '\$',
      'EUR': '€',
      'GBP': '£',
      'JPY': '¥',
      'CAD': 'CA\$',
      'AUD': 'A\$',
      'CHF': 'CHF',
      'CNY': '¥',
      'INR': '₹',
      'KES': 'KSh',
    };
    return symbols[currencyCode] ?? currencyCode;
  }

  // Format amount with positive/negative styling
  static String formatWithSign(double amount, {String? currency}) {
    final formatted = format(amount.abs(), currency: currency);
    if (amount < 0) {
      return '-$formatted';
    } else if (amount > 0) {
      return '+$formatted';
    }
    return formatted;
  }

  // Format range (e.g., $100 - $200)
  static String formatRange(double min, double max, {String? currency}) {
    return '${format(min, currency: currency)} - ${format(max, currency: currency)}';
  }

  // Format amount with abbreviation for large numbers
  static String formatAbbreviated(double amount, {String? currency}) {
    if (amount.abs() >= 1000000) {
      return '${format(amount / 1000000, currency: currency, decimalDigits: 1)}M';
    } else if (amount.abs() >= 1000) {
      return '${format(amount / 1000, currency: currency, decimalDigits: 1)}K';
    }
    return format(amount, currency: currency);
  }

  // Format amount for display in lists (compact but readable)
  static String formatForDisplay(double amount, {String? currency}) {
    if (amount.abs() >= 10000) {
      return formatCompact(amount, currency: currency);
    }
    return format(amount, currency: currency);
  }

  // Validate currency input
  static bool isValidCurrencyInput(String input) {
    if (input.isEmpty) return true;

    // Allow numbers, decimal point, and optionally a minus sign at start
    final regex = RegExp(r'^-?\d*\.?\d*$');
    return regex.hasMatch(input);
  }

  // Sanitize currency input
  static String sanitizeCurrencyInput(String input) {
    // Remove any characters that aren't digits, decimal points, or minus signs
    return input.replaceAll(RegExp(r'[^\d.-]'), '');
  }
}