/// Помошни функции за форматирање датуми и време на македонски јазик.
class DateFormatter {
  DateFormatter._();

  static const List<String> _months = [
    'јануари', 'февруари', 'март', 'април', 'мај', 'јуни',
    'јули', 'август', 'септември', 'октомври', 'ноември', 'декември',
  ];

  static const List<String> _monthsShort = [
    'ЈАН', 'ФЕВ', 'МАР', 'АПР', 'МАЈ', 'ЈУН',
    'ЈУЛ', 'АВГ', 'СЕП', 'ОКТ', 'НОЕ', 'ДЕК',
  ];

  // DateTime.weekday: 1 = понеделник ... 7 = недела
  static const List<String> _weekdays = [
    'Понеделник', 'Вторник', 'Среда', 'Четврток',
    'Петок', 'Сабота', 'Недела',
  ];

  /// Пример: 20 јануари 2027
  static String date(DateTime d) =>
      '${d.day} ${_months[d.month - 1]} ${d.year}';

  /// Пример: Среда, 20 јануари 2027
  static String fullDate(DateTime d) =>
      '${_weekdays[d.weekday - 1]}, ${date(d)}';

  /// Пример: 09:00 ч.
  static String time(DateTime d) => '${_twoDigits(d.hour)}:${_twoDigits(d.minute)} ч.';

  /// Пример: ЈАН
  static String monthShort(DateTime d) => _monthsShort[d.month - 1];

  /// Формат "X дена, Y часа" (знакот на Duration се игнорира).
  static String timeRemaining(Duration duration) {
    final d = duration.abs();
    final days = d.inDays;
    final hours = d.inHours.remainder(24);
    return '$days ${daysLabel(days)}, $hours ${hoursLabel(hours)}';
  }

  /// "ден" за 1, 21, 31...; инаку "дена".
  static String daysLabel(int n) => _isSingular(n) ? 'ден' : 'дена';

  /// "час" за 1, 21...; инаку "часа".
  static String hoursLabel(int n) => _isSingular(n) ? 'час' : 'часа';

  static bool _isSingular(int n) => n % 10 == 1 && n % 100 != 11;

  static String _twoDigits(int n) => n.toString().padLeft(2, '0');
}
