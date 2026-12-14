import 'package:flutter_test/flutter_test.dart';

import 'package:exam_schedule/data/exams_data.dart';
import 'package:exam_schedule/main.dart';
import 'package:exam_schedule/utils/date_formatter.dart';

void main() {
  testWidgets('Почетниот екран го прикажува насловот и беџот',
      (WidgetTester tester) async {
    await tester.pumpWidget(const ExamScheduleApp());

    expect(find.textContaining('Распоред за испити - '), findsOneWidget);
    expect(find.text('Вкупно испити'), findsOneWidget);
    expect(find.text('${examsData.length}'), findsOneWidget);
  });

  test('Има минимум 10 испити', () {
    expect(examsData.length, greaterThanOrEqualTo(10));
  });

  test('Форматот на преостанато време е "X дена, Y часа"', () {
    expect(
      DateFormatter.timeRemaining(const Duration(days: 5, hours: 3)),
      '5 дена, 3 часа',
    );
    expect(
      DateFormatter.timeRemaining(const Duration(days: 1, hours: 1)),
      '1 ден, 1 час',
    );
  });
}
