import 'package:intl/intl.dart';
import 'package:fintrack/src/constants/app_constants.dart';

class NumberFormatter {
  static final NumberFormat _decimalFormat = NumberFormat.decimalPattern();
  static final NumberFormat _percentFormat = NumberFormat.percentPattern();

  // Format number with commas (e.g., 1,000,000)
  static String formatNumber(num number, {int? decimalDigits}) {
    final format = NumberFormat.decimalPattern();
    if (decimalDigits != null) {
      format.minimumFractionDigits = decimalDigits;
      format.maximumFractionDigits = decimalDigits;
    }
    return format.format(number);
  }

  // Format large numbers with compact notation (e.g., 1.5K, 2.3M)
  static String formatCompact(num number) {
    return NumberFormat.compact().format(number);
  }

  // Format percentage (e.g., 25.5%)
  static String formatPercentage(double percentage, {int decimalDigits = 1}) {
    _percentFormat.minimumFractionDigits = decimalDigits;
    _percentFormat.maximumFractionDigits = decimalDigits;
    return _percentFormat.format(percentage / 100);
  }

  // Format percentage without symbol (e.g., 25.5)
  static String formatPercentageValue(double percentage, {int decimalDigits = 1}) {
    final format = NumberFormat.decimalPattern();
    format.minimumFractionDigits = decimalDigits;
    format.maximumFractionDigits = decimalDigits;
    return format.format(percentage);
  }

  // Format file size (e.g., 1.5 MB, 2.3 GB)
  static String formatFileSize(int bytes) {
    if (bytes < 1024) {
      return '$bytes B';
    } else if (bytes < 1048576) {
      return '${(bytes / 1024).toStringAsFixed(1)} KB';
    } else if (bytes < 1073741824) {
      return '${(bytes / 1048576).toStringAsFixed(1)} MB';
    } else {
      return '${(bytes / 1073741824).toStringAsFixed(1)} GB';
    }
  }

  // Format duration in seconds to readable time
  static String formatDuration(int seconds) {
    if (seconds < 60) {
      return '$seconds seconds';
    } else if (seconds < 3600) {
      final minutes = seconds ~/ 60;
      final remainingSeconds = seconds % 60;
      return '$minutes:${remainingSeconds.toString().padLeft(2, '0')}';
    } else {
      final hours = seconds ~/ 3600;
      final minutes = (seconds % 3600) ~/ 60;
      return '$hours:${minutes.toString().padLeft(2, '0')}';
    }
  }

  // Format count with appropriate pluralization
  static String formatCount(int count, String singular, [String? plural]) {
    final actualPlural = plural ?? '${singular}s';
    return count == 1 ? '$count $singular' : '$count $actualPlural';
  }

  // Format ordinal numbers (e.g., 1st, 2nd, 3rd)
  static String formatOrdinal(int number) {
    if (number % 100 >= 11 && number % 100 <= 13) {
      return '${number}th';
    }

    switch (number % 10) {
      case 1:
        return '${number}st';
      case 2:
        return '${number}nd';
      case 3:
        return '${number}rd';
      default:
        return '${number}th';
    }
  }

  // Format progress (e.g., "5/10 completed")
  static String formatProgress(int current, int total) {
    return '$current/$total';
  }

  // Format progress percentage with text
  static String formatProgressWithText(int current, int total) {
    final percentage = (current / total * 100).toStringAsFixed(1);
    return '$current of $total ($percentage%)';
  }

  // Format difference with sign (e.g., +5, -3)
  static String formatDifference(num difference) {
    final sign = difference >= 0 ? '+' : '';
    return '$sign${formatNumber(difference)}';
  }

  // Format range (e.g., "1-10", "100-200")
  static String formatRange(num start, num end) {
    return '${formatNumber(start)}-${formatNumber(end)}';
  }

  // Format average
  static String formatAverage(double average, {int decimalDigits = 2}) {
    return formatNumber(average, decimalDigits: decimalDigits);
  }

  // Format ratio (e.g., "1:2", "3:4")
  static String formatRatio(int numerator, int denominator) {
    return '$numerator:$denominator';
  }

  // Format probability (e.g., "0.25", "0.75")
  static String formatProbability(double probability, {int decimalDigits = 3}) {
    return formatNumber(probability, decimalDigits: decimalDigits);
  }

  // Parse number from string with localization support
  static double? parseNumber(String value) {
    if (value.isEmpty) return null;

    try {
      // Try to parse as is first
      var result = double.tryParse(value);
      if (result != null) return result;

      // Remove grouping separators and try again
      final withoutSeparators = value.replaceAll(RegExp(r'[^\d.-]'), '');
      result = double.tryParse(withoutSeparators);
      return result;
    } catch (e) {
      return null;
    }
  }

  // Format for display in charts (short format)
  static String formatForChart(num number) {
    if (number.abs() >= 1000000) {
      return '${(number / 1000000).toStringAsFixed(1)}M';
    } else if (number.abs() >= 1000) {
      return '${(number / 1000).toStringAsFixed(1)}K';
    } else if (number == number.toInt()) {
      return number.toInt().toString();
    } else {
      return number.toStringAsFixed(1);
    }
  }

  // Format with custom pattern
  static String formatWithPattern(num number, String pattern) {
    final format = NumberFormat(pattern);
    return format.format(number);
  }
}