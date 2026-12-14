import 'package:flutter/material.dart';

import '../data/exams_data.dart';
import '../models/exam.dart';
import '../widgets/exam_card.dart';
import '../widgets/exam_count_badge.dart';
import '../widgets/exam_legend.dart';
import 'exam_detail_screen.dart';

/// Почетен екран – листа на сите испити, подредени хронолошки.
class ExamListScreen extends StatelessWidget {
  const ExamListScreen({super.key, required this.indexNumber});

  final String indexNumber;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    // Хронолошко подредување по датум (од најстар кон најнов).
    final List<Exam> exams = List<Exam>.of(examsData)
      ..sort((a, b) => a.dateTime.compareTo(b.dateTime));

    final int pastCount = exams.where((e) => e.isPast).length;
    final int upcomingCount = exams.length - pastCount;

    return Scaffold(
      appBar: AppBar(
        title: FittedBox(
          fit: BoxFit.scaleDown,
          child: Text('Распоред за испити - $indexNumber'),
        ),
        centerTitle: true,
        backgroundColor: colorScheme.primary,
        foregroundColor: colorScheme.onPrimary,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.fromLTRB(12, 8, 12, 16),
        // +1 за легендата на врвот на листата
        itemCount: exams.length + 1,
        itemBuilder: (context, index) {
          if (index == 0) {
            return const ExamLegend();
          }
          final exam = exams[index - 1];
          return ExamCard(
            exam: exam,
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => ExamDetailScreen(exam: exam),
                ),
              );
            },
          );
        },
      ),
      bottomNavigationBar: ExamCountBadge(
        totalCount: exams.length,
        upcomingCount: upcomingCount,
        pastCount: pastCount,
      ),
    );
  }
}
