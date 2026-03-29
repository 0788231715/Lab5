class DateHelper {
  /// Format current date into a cleaner student-friendly format.
  static String nowFormatted() {
    final now = DateTime.now();
    final day = now.day.toString().padLeft(2, '0');
    final month = now.month.toString().padLeft(2, '0');
    final year = now.year.toString();
    final hour = now.hour.toString().padLeft(2, '0');
    final minute = now.minute.toString().padLeft(2, '0');

    return '$day/$month/$year  $hour:$minute';
  }
}
