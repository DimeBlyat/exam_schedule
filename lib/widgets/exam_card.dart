import 'package:flutter/material.dart';

import '../models/exam.dart';
import '../utils/date_formatter.dart';

/// Картичка за еден испит во листата.
/// Идните испити се во сино (индиго), а поминатите во сиво.
class ExamCard extends StatelessWidget {
  const ExamCard({
    super.key,
    required this.exam,
    required this.onTap,
  });

  final Exam exam;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final bool isPast = exam.isPast;
    final MaterialColor palette = isPast ? Colors.grey : Colors.indigo;

    return Card(
      margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 2),
      color: isPast ? Colors.grey.shade200 : Colors.white,
      elevation: isPast ? 0 : 3,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(
          color: isPast ? Colors.grey.shade300 : Colors.indigo.shade100,
        ),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            children: [
              _DateBox(date: exam.dateTime, isPast: isPast),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Text(
                            exam.subjectName,
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: isPast
                                  ? Colors.grey.shade700
                                  : Colors.indigo.shade900,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        _StatusChip(exam: exam),
                      ],
                    ),
                    const SizedBox(height: 8),
                    _InfoRow(
                      icon: Icons.calendar_today,
                      text: DateFormatter.date(exam.dateTime),
                      color: palette.shade600,
                    ),
                    _InfoRow(
                      icon: Icons.access_time,
                      text: DateFormatter.time(exam.dateTime),
                      color: palette.shade600,
                    ),
                    _InfoRow(
                      icon: Icons.meeting_room,
                      text: exam.rooms.join(', '),
                      color: palette.shade600,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 4),
              Icon(Icons.chevron_right, color: palette.shade400),
            ],
          ),
        ),
      ),
    );
  }
}

/// Квадратче со ден и месец лево на картичката.
class _DateBox extends StatelessWidget {
  const _DateBox({required this.date, required this.isPast});

  final DateTime date;
  final bool isPast;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 58,
      padding: const EdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(
        color: isPast ? Colors.grey.shade400 : Colors.indigo,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            '${date.day}',
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          Text(
            DateFormatter.monthShort(date),
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
          ),
          Text(
            '${date.year}',
            style: const TextStyle(fontSize: 10, color: Colors.white70),
          ),
        ],
      ),
    );
  }
}

/// Мала ознака: "Поминат" или "за X дена".
class _StatusChip extends StatelessWidget {
  const _StatusChip({required this.exam});

  final Exam exam;

  @override
  Widget build(BuildContext context) {
    final String label;
    final Color background;
    final Color foreground;

    if (exam.isPast) {
      label = 'Поминат';
      background = Colors.grey.shade300;
      foreground = Colors.grey.shade700;
    } else {
      final int days = exam.timeUntil.inDays;
      label = days == 0 ? 'Наскоро' : 'за $days ${DateFormatter.daysLabel(days)}';
      // Испитите во наредните 7 дена се означени портокалово.
      final bool soon = days <= 7;
      background = soon ? Colors.orange.shade100 : Colors.green.shade100;
      foreground = soon ? Colors.orange.shade900 : Colors.green.shade800;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w600,
          color: foreground,
        ),
      ),
    );
  }
}

/// Ред со икона и текст (датум, време, простории).
class _InfoRow extends StatelessWidget {
  const _InfoRow({
    required this.icon,
    required this.text,
    required this.color,
  });

  final IconData icon;
  final String text;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 4),
      child: Row(
        children: [
          Icon(icon, size: 16, color: color),
          const SizedBox(width: 6),
          Expanded(
            child: Text(
              text,
              style: TextStyle(fontSize: 13.5, color: Colors.grey.shade800),
            ),
          ),
        ],
      ),
    );
  }
}
