import 'package:intl/intl.dart';
import 'package:fintrack/src/constants/app_constants.dart';

class DateFormatter {
  static final DateFormat _dateFormat = DateFormat(AppConstants.displayDateFormat);
  static final DateFormat _dateTimeFormat = DateFormat(AppConstants.dateTimeFormat);
  static final DateFormat _timeFormat = DateFormat(AppConstants.displayTimeFormat);
  static final DateFormat _apiDateFormat = DateFormat(AppConstants.dateFormat);

  // Format date for display (e.g., "Jan 15, 2024")
  static String formatDate(DateTime date) {
    return _dateFormat.format(date);
  }

  // Format date and time for display
  static String formatDateTime(DateTime date) {
    return _dateTimeFormat.format(date);
  }

  // Format time for display
  static String formatTime(DateTime date) {
    return _timeFormat.format(date);
  }

  // Format date for API (e.g., "2024-01-15")
  static String formatDateForApi(DateTime date) {
    return _apiDateFormat.format(date);
  }

  // Format relative time (e.g., "2 hours ago", "yesterday")
  static String formatRelativeTime(DateTime date) {
    final now = DateTime.now();
    final difference = now.difference(date);

    if (difference.inSeconds < 60) {
      return 'Just now';
    } else if (difference.inMinutes < 60) {
      return '${difference.inMinutes} ${difference.inMinutes == 1 ? 'minute' : 'minutes'} ago';
    } else if (difference.inHours < 24) {
      return '${difference.inHours} ${difference.inHours == 1 ? 'hour' : 'hours'} ago';
    } else if (difference.inDays == 1) {
      return 'Yesterday';
    } else if (difference.inDays < 7) {
      return '${difference.inDays} days ago';
    } else if (difference.inDays < 30) {
      final weeks = (difference.inDays / 7).floor();
      return '$weeks ${weeks == 1 ? 'week' : 'weeks'} ago';
    } else {
      return formatDate(date);
    }
  }

  // Format for transaction lists (smart formatting)
  static String formatForTransactionList(DateTime date) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final transactionDay = DateTime(date.year, date.month, date.day);

    if (transactionDay == today) {
      return 'Today';
    } else if (transactionDay == today.subtract(const Duration(days: 1))) {
      return 'Yesterday';
    } else if (transactionDay.isAfter(today.subtract(const Duration(days: 7)))) {
      return DateFormat('EEEE').format(date); // Monday, Tuesday, etc.
    } else {
      return formatDate(date);
    }
  }

  // Format month and year (e.g., "January 2024")
  static String formatMonthYear(DateTime date) {
    return DateFormat('MMMM yyyy').format(date);
  }

  // Format short month and year (e.g., "Jan 2024")
  static String formatShortMonthYear(DateTime date) {
    return DateFormat('MMM yyyy').format(date);
  }

  // Format for file names (e.g., "20240115_143022")
  static String formatForFileName(DateTime date) {
    return DateFormat('yyyyMMdd_HHmmss').format(date);
  }

  // Format duration (e.g., "2 days", "3 months")
  static String formatDuration(Duration duration) {
    if (duration.inDays > 365) {
      final years = (duration.inDays / 365).floor();
      return '$years ${years == 1 ? 'year' : 'years'}';
    } else if (duration.inDays > 30) {
      final months = (duration.inDays / 30).floor();
      return '$months ${months == 1 ? 'month' : 'months'}';
    } else if (duration.inDays > 0) {
      return '${duration.inDays} ${duration.inDays == 1 ? 'day' : 'days'}';
    } else if (duration.inHours > 0) {
      return '${duration.inHours} ${duration.inHours == 1 ? 'hour' : 'hours'}';
    } else {
      return '${duration.inMinutes} ${duration.inMinutes == 1 ? 'minute' : 'minutes'}';
    }
  }

  // Format date range (e.g., "Jan 15 - Jan 20, 2024")
  static String formatDateRange(DateTime start, DateTime end) {
    if (start.year == end.year && start.month == end.month) {
      return '${DateFormat('MMM dd').format(start)} - ${DateFormat('dd, yyyy').format(end)}';
    } else if (start.year == end.year) {
      return '${DateFormat('MMM dd').format(start)} - ${DateFormat('MMM dd, yyyy').format(end)}';
    } else {
      return '${formatDate(start)} - ${formatDate(end)}';
    }
  }

  // Parse date from string
  static DateTime? parseDate(String dateString) {
    try {
      return DateTime.parse(dateString);
    } catch (e) {
      return null;
    }
  }

  // Parse date from various formats
  static DateTime? parseDateFromAnyFormat(String dateString) {
    final formats = [
      AppConstants.dateFormat,
      AppConstants.dateTimeFormat,
      AppConstants.displayDateFormat,
      'yyyy-MM-dd',
      'MM/dd/yyyy',
      'dd/MM/yyyy',
    ];

    for (final format in formats) {
      try {
        final dateFormat = DateFormat(format);
        return dateFormat.parse(dateString);
      } catch (e) {
        continue;
      }
    }

    return null;
  }

  // Check if date is today
  static bool isToday(DateTime date) {
    final now = DateTime.now();
    return date.year == now.year && date.month == now.month && date.day == now.day;
  }

  // Check if date is yesterday
  static bool isYesterday(DateTime date) {
    final yesterday = DateTime.now().subtract(const Duration(days: 1));
    return date.year == yesterday.year &&
        date.month == yesterday.month &&
        date.day == yesterday.day;
  }

  // Check if date is in current week
  static bool isThisWeek(DateTime date) {
    final now = DateTime.now();
    final startOfWeek = now.subtract(Duration(days: now.weekday - 1));
    final endOfWeek = startOfWeek.add(const Duration(days: 6));

    return date.isAfter(startOfWeek.subtract(const Duration(days: 1))) &&
        date.isBefore(endOfWeek.add(const Duration(days: 1)));
  }

  // Check if date is in current month
  static bool isThisMonth(DateTime date) {
    final now = DateTime.now();
    return date.year == now.year && date.month == now.month;
  }

  // Get start of month
  static DateTime startOfMonth(DateTime date) {
    return DateTime(date.year, date.month, 1);
  }

  // Get end of month
  static DateTime endOfMonth(DateTime date) {
    return DateTime(date.year, date.month + 1, 0);
  }

  // Get start of week
  static DateTime startOfWeek(DateTime date) {
    return date.subtract(Duration(days: date.weekday - 1));
  }

  // Get end of week
  static DateTime endOfWeek(DateTime date) {
    return date.add(Duration(days: DateTime.daysPerWeek - date.weekday));
  }
}