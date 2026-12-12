abstract class AppDateUtils {
  /// Returns true when both dates fall on the same calendar day (local time).
  static bool isSameDay(DateTime a, DateTime b) {
    final first = a.toLocal();
    final second = b.toLocal();
    return first.year == second.year &&
        first.month == second.month &&
        first.day == second.day;
  }

  /// Returns true when [date] is the day before [now].
  static bool isYesterday(DateTime date, DateTime now) {
    final today = DateTime(now.year, now.month, now.day);
    return isSameDay(date, today.subtract(const Duration(days: 1)));
  }
}
