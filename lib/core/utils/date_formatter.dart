import 'package:intl/intl.dart';

/// Shared date and time formatting utilities.
abstract final class DateFormatter {
  static final DateFormat _shortDate = DateFormat('MMM d, yyyy');
  static final DateFormat _shortDateTime = DateFormat('MMM d, h:mm a');
  static final DateFormat _timeOnly = DateFormat('h:mm a');

  static String formatShortDate(DateTime dateTime) =>
      _shortDate.format(dateTime.toLocal());

  static String formatShortDateTime(DateTime dateTime) =>
      _shortDateTime.format(dateTime.toLocal());

  static String formatTime(DateTime dateTime) =>
      _timeOnly.format(dateTime.toLocal());

  static String formatRelativeDay(DateTime dateTime) {
    final now = DateTime.now();
    final local = dateTime.toLocal();
    final today = DateTime(now.year, now.month, now.day);
    final target = DateTime(local.year, local.month, local.day);
    final diff = target.difference(today).inDays;

    if (diff == 0) return 'Today, ${_timeOnly.format(local)}';
    if (diff == 1) return 'Tomorrow, ${_timeOnly.format(local)}';
    if (diff == -1) return 'Yesterday, ${_timeOnly.format(local)}';
    return _shortDateTime.format(local);
  }
}
