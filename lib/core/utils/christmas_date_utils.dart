class ChristmasDateUtils {
  ChristmasDateUtils._();

  static DateTime dateOnly(DateTime date) {
    return DateTime(date.year, date.month, date.day);
  }

  static DateTime christmasEve(int year) {
    return DateTime(year, 12, 24);
  }

  static DateTime firstAdvent(int year) {
    final christmas = DateTime(year, 12, 25);

    final daysSinceSunday = christmas.weekday % 7;

    final fourthAdvent = DateTime(
      year,
      12,
      25 - (daysSinceSunday == 0 ? 7 : daysSinceSunday),
    );

    return DateTime(
      fourthAdvent.year,
      fourthAdvent.month,
      fourthAdvent.day - 21,
    );
  }

  static List<DateTime> adventSundays(int year) {
    final first = firstAdvent(year);

    return List.generate(
      4,
      (index) => DateTime(first.year, first.month, first.day + index * 7),
    );
  }

  static int daysUntilChristmas(DateTime now) {
    final today = DateTime.utc(now.year, now.month, now.day);

    final christmas = DateTime.utc(now.year, 12, 24);

    final days = christmas.difference(today).inDays;

    return days < 0 ? 0 : days;
  }

  static bool canOpenDoor(int day, int year, DateTime now) {
    if (day < 1 || day > 24) {
      return false;
    }

    return !dateOnly(now).isBefore(DateTime(year, 12, day));
  }

  static String rewardId(int year, int day) {
    return '$year-12-${day.toString().padLeft(2, '0')}';
  }
}
