import 'package:intl/intl.dart';

class DateTimeUtils {
  DateTimeUtils._();

  static final DateFormat _dateFormat = DateFormat('MMM dd, yyyy');
  static final DateFormat _dateTimeFormat = DateFormat('MMM dd, yyyy - HH:mm');
  static final DateFormat _timeFormat = DateFormat('HH:mm');
  static final DateFormat _shortDateFormat = DateFormat('MM/dd/yy');
  static final DateFormat _dayFormat = DateFormat('EEEE');
  static final DateFormat _monthDayFormat = DateFormat('MMM dd');

  static String formatDate(DateTime date) => _dateFormat.format(date);

  static String formatDateTime(DateTime date) => _dateTimeFormat.format(date);

  static String formatTime(DateTime date) => _timeFormat.format(date);

  static String formatShortDate(DateTime date) => _shortDateFormat.format(date);

  static String formatDay(DateTime date) => _dayFormat.format(date);

  static String formatMonthDay(DateTime date) => _monthDayFormat.format(date);

  static String getRelativeDate(DateTime date) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final yesterday = today.subtract(const Duration(days: 1));
    final dateToCompare = DateTime(date.year, date.month, date.day);

    if (dateToCompare == today) {
      return 'Today';
    } else if (dateToCompare == yesterday) {
      return 'Yesterday';
    } else {
      return formatDate(date);
    }
  }

  static bool isSameDay(DateTime a, DateTime b) {
    return a.year == b.year && a.month == b.month && a.day == b.day;
  }

  static bool isToday(DateTime date) {
    final now = DateTime.now();
    return isSameDay(date, now);
  }

  static DateTime getStartOfWeek(DateTime date) {
    final daysSinceMonday = date.weekday - 1;
    return DateTime(date.year, date.month, date.day - daysSinceMonday);
  }

  static DateTime getEndOfWeek(DateTime date) {
    final daysUntilSunday = 7 - date.weekday;
    return DateTime(date.year, date.month, date.day + daysUntilSunday);
  }

  static List<DateTime> getDaysInRange(DateTime start, DateTime end) {
    final days = <DateTime>[];
    var current = start;
    while (current.isBefore(end) || isSameDay(current, end)) {
      days.add(current);
      current = current.add(const Duration(days: 1));
    }
    return days;
  }
}
