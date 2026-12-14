import 'dart:async';

import 'package:flutter/material.dart';

import '../models/exam.dart';
import '../utils/date_formatter.dart';

/// Детален преглед на еден испит.
class ExamDetailScreen extends StatefulWidget {
  const ExamDetailScreen({super.key, required this.exam});

  final Exam exam;

  @override
  State<ExamDetailScreen> createState() => _ExamDetailScreenState();
}

class _ExamDetailScreenState extends State<ExamDetailScreen> {
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    // Преостанатото време се освежува секоја минута.
    _timer = Timer.periodic(const Duration(minutes: 1), (_) {
      if (mounted) setState(() {});
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final exam = widget.exam;
    final bool isPast = exam.isPast;
    final colorScheme = Theme.of(context).colorScheme;
    final MaterialColor palette = isPast ? Colors.grey : Colors.indigo;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Детали за испит'),
        backgroundColor: colorScheme.primary,
        foregroundColor: colorScheme.onPrimary,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _HeaderCard(exam: exam),
          const SizedBox(height: 16),
          _CountdownCard(exam: exam),
          const SizedBox(height: 16),
          Card(
            elevation: 2,
            color: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              children: [
                ListTile(
                  leading: Icon(Icons.book, color: palette.shade600),
                  title: const Text('Предмет'),
                  subtitle: Text(exam.subjectName),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: Icon(Icons.calendar_today, color: palette.shade600),
                  title: const Text('Датум'),
                  subtitle: Text(DateFormatter.fullDate(exam.dateTime)),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: Icon(Icons.access_time, color: palette.shade600),
                  title: const Text('Време'),
                  subtitle: Text(DateFormatter.time(exam.dateTime)),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: Icon(Icons.meeting_room, color: palette.shade600),
                  title: Text('Простории (${exam.rooms.length})'),
                  subtitle: Padding(
                    padding: const EdgeInsets.only(top: 6),
                    child: Wrap(
                      spacing: 8,
                      runSpacing: 6,
                      children: exam.rooms
                          .map(
                            (room) => Chip(
                              avatar: Icon(
                                Icons.location_on,
                                size: 16,
                                color: palette.shade700,
                              ),
                              label: Text(room),
                              backgroundColor: palette.shade50,
                              visualDensity: VisualDensity.compact,
                            ),
                          )
                          .toList(),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Горен дел со името на предметот и статусот.
class _HeaderCard extends StatelessWidget {
  const _HeaderCard({required this.exam});

  final Exam exam;

  @override
  Widget build(BuildContext context) {
    final bool isPast = exam.isPast;

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: isPast
              ? [Colors.grey.shade500, Colors.grey.shade700]
              : [Colors.indigo.shade400, Colors.indigo.shade800],
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.school, color: Colors.white, size: 36),
          const SizedBox(height: 12),
          Text(
            exam.subjectName,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: Colors.white24,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              isPast ? 'Поминат испит' : 'Претстоен испит',
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Картичка со преостанатото време до испитот ("X дена, Y часа").
class _CountdownCard extends StatelessWidget {
  const _CountdownCard({required this.exam});

  final Exam exam;

  @override
  Widget build(BuildContext context) {
    final bool isPast = exam.isPast;
    final String remaining = DateFormatter.timeRemaining(exam.timeUntil);

    return Card(
      elevation: 2,
      color: isPast ? Colors.grey.shade100 : Colors.amber.shade50,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(
          color: isPast ? Colors.grey.shade300 : Colors.amber.shade200,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Row(
          children: [
            Icon(
              isPast ? Icons.event_available : Icons.hourglass_bottom,
              size: 42,
              color: isPast ? Colors.grey.shade600 : Colors.amber.shade800,
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    isPast
                        ? 'Испитот е поминат'
                        : 'Преостанато време до испитот',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey.shade700,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    isPast ? 'пред $remaining' : remaining,
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: isPast
                          ? Colors.grey.shade700
                          : Colors.indigo.shade900,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
