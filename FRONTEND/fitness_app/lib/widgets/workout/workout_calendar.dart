import 'package:flutter/material.dart';
import 'package:fitness_app/screens/models/workout_record_model.dart';

class WorkoutCalendar extends StatefulWidget {
  const WorkoutCalendar({
    required this.records,
    required this.onDateSelected,
    super.key,
  });

  final List<WorkoutRecordModel> records;
  final ValueChanged<DateTime> onDateSelected;

  @override
  State<WorkoutCalendar> createState() => _WorkoutCalendarState();
}

class _WorkoutCalendarState extends State<WorkoutCalendar> {
  late DateTime _month;
  DateTime? _selected;

  @override
  void initState() {
    super.initState();
    _month = DateTime(DateTime.now().year, DateTime.now().month);
  }

  @override
  Widget build(BuildContext context) {
    final first = DateTime(_month.year, _month.month);
    final leading = first.weekday % 7;
    final days =
        DateTime(_month.year, _month.month + 1, 0).day;
    final months = [
      'জানুয়ারি','ফেব্রুয়ারি','মার্চ','এপ্রিল','মে','জুন',
      'জুলাই','আগস্ট','সেপ্টেম্বর','অক্টোবর','নভেম্বর','ডিসেম্বর'
    ];
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [
          BoxShadow(color: Color(0x100F172A), blurRadius: 12, offset: Offset(0, 4))
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              IconButton(
                tooltip: 'আগের মাস',
                onPressed: () => setState(() =>
                    _month = DateTime(_month.year, _month.month - 1)),
                icon: const Icon(Icons.chevron_left_rounded),
              ),
              Expanded(
                child: Text('${months[_month.month - 1]} ${_month.year}',
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                        color: Color(0xFF0F172A),
                        fontWeight: FontWeight.w900)),
              ),
              IconButton(
                tooltip: 'পরের মাস',
                onPressed: () => setState(() =>
                    _month = DateTime(_month.year, _month.month + 1)),
                icon: const Icon(Icons.chevron_right_rounded),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Row(
            children: ['রবি','সোম','মঙ্গল','বুধ','বৃহস্পতি','শুক্র','শনি']
                .map((label) => Expanded(
                      child: Text(label,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                              color: Color(0xFF64748B),
                              fontSize: 9,
                              fontWeight: FontWeight.w700)),
                    ))
                .toList(),
          ),
          const SizedBox(height: 6),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: leading + days,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 7, mainAxisSpacing: 3, crossAxisSpacing: 3),
            itemBuilder: (_, index) {
              if (index < leading) return const SizedBox();
              final day = index - leading + 1;
              final date = DateTime(_month.year, _month.month, day);
              final selected = _selected != null &&
                  _sameDay(_selected!, date);
              final completed = widget.records.any((record) =>
                  record.completed && _sameDay(record.date, date));
              return InkWell(
                onTap: () {
                  setState(() => _selected = date);
                  widget.onDateSelected(date);
                },
                borderRadius: BorderRadius.circular(10),
                child: Container(
                  decoration: BoxDecoration(
                    color: selected
                        ? const Color(0xFF00A896)
                        : completed
                            ? const Color(0xFFDDF6EB)
                            : Colors.transparent,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text('$day',
                          style: TextStyle(
                              color: selected
                                  ? Colors.white
                                  : const Color(0xFF334155),
                              fontSize: 11,
                              fontWeight: FontWeight.w800)),
                      if (completed)
                        Container(
                          margin: const EdgeInsets.only(top: 2),
                          width: 4,
                          height: 4,
                          decoration: BoxDecoration(
                            color: selected
                                ? Colors.white
                                : const Color(0xFF02C39A),
                            shape: BoxShape.circle,
                          ),
                        ),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  bool _sameDay(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;
}