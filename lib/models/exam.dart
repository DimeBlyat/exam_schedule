/// Модел за еден испит.
class Exam {
  /// Име на предмет.
  final String subjectName;

  /// Датум и време на испитот.
  final DateTime dateTime;

  /// Простории во кои се одржува испитот.
  final List<String> rooms;

  const Exam({
    required this.subjectName,
    required this.dateTime,
    required this.rooms,
  });

  /// Дали испитот е веќе поминат (во однос на моменталното време).
  bool get isPast => dateTime.isBefore(DateTime.now());

  /// Разлика помеѓу датумот на испитот и сега.
  /// Позитивна за идни испити, негативна за поминати.
  Duration get timeUntil => dateTime.difference(DateTime.now());
}
