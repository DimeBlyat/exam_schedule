import '../models/exam.dart';

/// Статички (hardcoded) податоци за испитите.
/// Листата намерно НЕ е подредена – подредувањето по датум
/// се прави во ExamListScreen.
final List<Exam> examsData = [
  Exam(
    subjectName: 'Мобилни информациски системи',
    dateTime: DateTime(2027, 1, 20, 9, 0),
    rooms: ['Лаб 2', 'Лаб 3'],
  ),
  Exam(
    subjectName: 'Веб програмирање',
    dateTime: DateTime(2026, 11, 18, 9, 0),
    rooms: ['Лаб 215', 'Лаб 200АБ'],
  ),
  Exam(
    subjectName: 'Вештачка интелигенција',
    dateTime: DateTime(2026, 12, 16, 12, 0),
    rooms: ['Б3.2'],
  ),
  Exam(
    subjectName: 'Оперативни системи',
    dateTime: DateTime(2026, 11, 25, 12, 30),
    rooms: ['Б1', 'Б2.2'],
  ),
  Exam(
    subjectName: 'Софтверско инженерство',
    dateTime: DateTime(2027, 1, 15, 14, 0),
    rooms: ['АМФ ФИНКИ'],
  ),
  Exam(
    subjectName: 'Бази на податоци',
    dateTime: DateTime(2026, 12, 2, 10, 0),
    rooms: ['Лаб 138', 'Лаб 117'],
  ),
  Exam(
    subjectName: 'Машинско учење',
    dateTime: DateTime(2027, 1, 27, 10, 0),
    rooms: ['Лаб 12', 'Лаб 13'],
  ),
  Exam(
    subjectName: 'Компјутерски мрежи и безбедност',
    dateTime: DateTime(2026, 12, 9, 14, 0),
    rooms: ['АМФ МФ'],
  ),
  Exam(
    subjectName: 'Електронска и мобилна трговија',
    dateTime: DateTime(2027, 2, 2, 8, 30),
    rooms: ['Б3.2', 'Б2.2'],
  ),
  Exam(
    subjectName: 'Дизајн на интеракцијата човек-компјутер',
    dateTime: DateTime(2026, 12, 23, 9, 0),
    rooms: ['Лаб 215'],
  ),
  Exam(
    subjectName: 'Интернет програмирање на клиентска страна',
    dateTime: DateTime(2027, 1, 23, 13, 0),
    rooms: ['Лаб 200АБ', 'Лаб 200В'],
  ),
  Exam(
    subjectName: 'Програмирање на видео игри',
    dateTime: DateTime(2027, 2, 5, 11, 0),
    rooms: ['Лаб 2'],
  ),
];
