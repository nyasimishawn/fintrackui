import 'package:fintrack/src/utils/formatters/date_formatter.dart';

extension DateTimeExtensions on DateTime {
  // Check if date is today
  bool get isToday {
    return DateFormatter.isToday(this);
  }

  // Check if date is yesterday
  bool get isYesterday {
    return DateFormatter.isYesterday(this);
  }

  // Check if date is tomorrow
  bool get isTomorrow {
    final tomorrow = DateTime.now().add(const Duration(days: 1));
    return year == tomorrow.year && month == tomorrow.month && day == tomorrow.day;
  }

  // Check if date is in the past
  bool get isPast {
    return isBefore(DateTime.now());
  }

  // Check if date is in the future
  bool get isFuture {
    return isAfter(DateTime.now());
  }

  // Check if date is in current week
  bool get isThisWeek {
    return DateFormatter.isThisWeek(this);
  }

  // Check if date is in current month
  bool get isThisMonth {
    return DateFormatter.isThisMonth(this);
  }

  // Check if date is in current year
  bool get isThisYear {
    return year == DateTime.now().year;
  }

  // Get start of day (00:00:00)
  DateTime get startOfDay {
    return DateTime(year, month, day);
  }

  // Get end of day (23:59:59.999)
  DateTime get endOfDay {
    return DateTime(year, month, day, 23, 59, 59, 999);
  }

  // Get start of week (Monday)
  DateTime get startOfWeek {
    return DateFormatter.startOfWeek(this);
  }

  // Get end of week (Sunday)
  DateTime get endOfWeek {
    return DateFormatter.endOfWeek(this);
  }

  // Get start of month
  DateTime get startOfMonth {
    return DateFormatter.startOfMonth(this);
  }

  // Get end of month
  DateTime get endOfMonth {
    return DateFormatter.endOfMonth(this);
  }

  // Get start of year
  DateTime get startOfYear {
    return DateTime(year);
  }

  // Get end of year
  DateTime get endOfYear {
    return DateTime(year, 12, 31, 23, 59, 59, 999);
  }

  // Add days
  DateTime addDays(int days) {
    return add(Duration(days: days));
  }

  // Subtract days
  DateTime subtractDays(int days) {
    return subtract(Duration(days: days));
  }

  // Add months
  DateTime addMonths(int months) {
    return DateTime(year, month + months, day);
  }

  // Subtract months
  DateTime subtractMonths(int months) {
    return DateTime(year, month - months, day);
  }

  // Add years
  DateTime addYears(int years) {
    return DateTime(year + years, month, day);
  }

  // Subtract years
  DateTime subtractYears(int years) {
    return DateTime(year - years, month, day);
  }

  // Get difference in days from another date
  int differenceInDays(DateTime other) {
    return difference(other).inDays;
  }

  // Get difference in months from another date
  int differenceInMonths(DateTime other) {
    return (year - other.year) * 12 + (month - other.month);
  }

  // Get difference in years from another date
  int differenceInYears(DateTime other) {
    return year - other.year;
  }

  // Get age in years
  int get age {
    final now = DateTime.now();
    var age = now.year - year;
    if (now.month < month || (now.month == month && now.day < day)) {
      age--;
    }
    return age;
  }

  // Check if date is between two dates (inclusive)
  bool isBetween(DateTime start, DateTime end) {
    return isAfter(start.subtract(const Duration(seconds: 1))) &&
        isBefore(end.add(const Duration(seconds: 1)));
  }

  // Get quarter of the year (1-4)
  int get quarter {
    return ((month - 1) / 3).floor() + 1;
  }

  // Get week of the year (1-53)
  int get weekOfYear {
    final woy = ((difference(DateTime(year, 1, 1)).inDays / 7).floor() + 1);
    return woy > 52 ? 1 : woy;
  }

  // Check if date is weekend
  bool get isWeekend {
    return weekday == DateTime.saturday || weekday == DateTime.sunday;
  }

  // Check if date is weekday
  bool get isWeekday {
    return !isWeekend;
  }

  // Get next weekday
  DateTime get nextWeekday {
    var next = add(const Duration(days: 1));
    while (next.isWeekend) {
      next = next.add(const Duration(days: 1));
    }
    return next;
  }

  // Get previous weekday
  DateTime get previousWeekday {
    var previous = subtract(const Duration(days: 1));
    while (previous.isWeekend) {
      previous = previous.subtract(const Duration(days: 1));
    }
    return previous;
  }

  // Format as relative time (e.g., "2 hours ago")
  String get relativeTime {
    return DateFormatter.formatRelativeTime(this);
  }

  // Format for display
  String get formattedDate {
    return DateFormatter.formatDate(this);
  }

  // Format for API
  String get formattedForApi {
    return DateFormatter.formatDateForApi(this);
  }

  // Format as month and year
  String get formattedMonthYear {
    return DateFormatter.formatMonthYear(this);
  }

  // Get days in month
  int get daysInMonth {
    return DateTime(year, month + 1, 0).day;
  }

  // Check if year is leap year
  bool get isLeapYear {
    return (year % 4 == 0) && ((year % 100 != 0) || (year % 400 == 0));
  }

  // Get first day of week (Monday)
  DateTime get firstDayOfWeek {
    return subtract(Duration(days: weekday - 1));
  }

  // Get last day of week (Sunday)
  DateTime get lastDayOfWeek {
    return add(Duration(days: DateTime.daysPerWeek - weekday));
  }

  // Check if two dates are the same day
  bool isSameDay(DateTime other) {
    return year == other.year && month == other.month && day == other.day;
  }

  // Check if two dates are the same month
  bool isSameMonth(DateTime other) {
    return year == other.year && month == other.month;
  }

  // Check if two dates are the same year
  bool isSameYear(DateTime other) {
    return year == other.year;
  }

  // Get time ago string
  String get timeAgo {
    final now = DateTime.now();
    final difference = now.difference(this);

    if (difference.inSeconds < 60) {
      return 'Just now';
    } else if (difference.inMinutes < 60) {
      return '${difference.inMinutes}m ago';
    } else if (difference.inHours < 24) {
      return '${difference.inHours}h ago';
    } else if (difference.inDays < 7) {
      return '${difference.inDays}d ago';
    } else if (difference.inDays < 30) {
      return '${(difference.inDays / 7).floor()}w ago';
    } else if (difference.inDays < 365) {
      return '${(difference.inDays / 30).floor()}mo ago';
    } else {
      return '${(difference.inDays / 365).floor()}y ago';
    }
  }
}