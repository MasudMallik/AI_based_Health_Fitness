import 'package:flutter/material.dart';
import 'package:fitness_app/screens/models/workout_record_model.dart';
import 'workout_calendar.dart';

class WorkoutHistorySection extends StatefulWidget {
  const WorkoutHistorySection({
    required this.records,
    required this.onRecordTap,
    super.key,
  });

  final List<WorkoutRecordModel> records;
  final ValueChanged<WorkoutRecordModel> onRecordTap;

  @override
  State<WorkoutHistorySection> createState() => _WorkoutHistorySectionState();
}

class _WorkoutHistorySectionState extends State<WorkoutHistorySection> {
  DateTime? _selectedDate;

  @override
  Widget build(BuildContext context) {
    final visible = _selectedDate == null
        ? widget.records
        : widget.records.where((record) => _sameDay(record.date, _selectedDate!)).toList();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('আপনার ওয়ার্কআউট ইতিহাস',
            style: TextStyle(
                color: Color(0xFF0F172A),
                fontSize: 18,
                fontWeight: FontWeight.w900)),
        const SizedBox(height: 10),
        WorkoutCalendar(
          records: widget.records,
          onDateSelected: (date) => setState(() => _selectedDate = date),
        ),
        const SizedBox(height: 10),
        if (visible.isEmpty)
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(18),
            ),
            child: const Center(
              child: Text('এই দিনে কোনো সম্পন্ন ওয়ার্কআউট নেই।',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Color(0xFF64748B), fontSize: 12)),
            ),
          )
        else
          ...visible.map((record) => Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: InkWell(
                  onTap: () => widget.onRecordTap(record),
                  borderRadius: BorderRadius.circular(16),
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 44,
                          height: 44,
                          decoration: const BoxDecoration(
                              color: Color(0xFFDDF6EB), shape: BoxShape.circle),
                          child: const Icon(Icons.check_rounded,
                              color: Color(0xFF00A896)),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(record.workoutName,
                                  style: const TextStyle(
                                      color: Color(0xFF0F172A),
                                      fontWeight: FontWeight.w800)),
                              const SizedBox(height: 3),
                              Text(
                                  '${record.date.day}/${record.date.month}/${record.date.year} • ${record.durationMinutes} মিনিট • ${record.exerciseCount} টি ব্যায়াম',
                                  style: const TextStyle(
                                      color: Color(0xFF64748B),
                                      fontSize: 10)),
                            ],
                          ),
                        ),
                        const Icon(Icons.chevron_right_rounded,
                            color: Color(0xFF94A3B8)),
                      ],
                    ),
                  ),
                ),
              )),
      ],
    );
  }

  bool _sameDay(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;
}