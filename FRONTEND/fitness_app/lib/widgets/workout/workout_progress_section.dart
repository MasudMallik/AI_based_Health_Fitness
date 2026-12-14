import 'package:flutter/material.dart';
import 'package:fitness_app/screens/models/workout_record_model.dart';
import 'workout_stat_card.dart';

class WorkoutProgressSection extends StatelessWidget {
  const WorkoutProgressSection({required this.records, super.key});

  final List<WorkoutRecordModel> records;

  @override
  Widget build(BuildContext context) {
    final completed = records.where((record) => record.completed).toList();
    final totalMinutes =
        completed.fold<int>(0, (sum, record) => sum + record.durationMinutes);
    final calories = (totalMinutes * 8).round();
    final week = List.generate(7, (index) {
      final now = DateTime.now();
      final day = now.subtract(Duration(days: 6 - index));
      return completed.where((record) {
        return record.date.year == day.year &&
            record.date.month == day.month &&
            record.date.day == day.day;
      }).fold<int>(0,
          (sum, record) => sum + record.durationMinutes);
    });
    final labels = ['সোম', 'মঙ্গল', 'বুধ', 'বৃহস্পতি', 'শুক্র', 'শনি', 'রবি'];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('আপনার ব্যায়ামের অগ্রগতি',
            style: TextStyle(
                color: Color(0xFF0F172A),
                fontSize: 18,
                fontWeight: FontWeight.w900)),
        const SizedBox(height: 10),
        GridView.count(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisCount: 2,
          mainAxisSpacing: 8,
          crossAxisSpacing: 8,
          childAspectRatio: 1.45,
          children: [
            WorkoutStatCard(
                label: 'সম্পন্ন ওয়ার্কআউট',
                value: '${completed.length}',
                icon: Icons.check_circle_rounded,
                color: const Color(0xFF00A896)),
            WorkoutStatCard(
                label: 'মোট ব্যায়ামের সময়',
                value: '$totalMinutes মিনিট',
                icon: Icons.timer_rounded,
                color: const Color(0xFF6BA9F7)),
            WorkoutStatCard(
                label: 'ক্যালোরি বার্ন',
                value: '$calories kcal',
                icon: Icons.local_fire_department_rounded,
                color: const Color(0xFFF47791)),
            WorkoutStatCard(
                label: 'সাপ্তাহিক লক্ষ্য',
                value: '${completed.isEmpty ? 0 : completed.length.clamp(0, 7)} / 7',
                icon: Icons.flag_rounded,
                color: const Color(0xFFA77BEA)),
          ],
        ),
        const SizedBox(height: 10),
        Container(
          height: 150,
          padding: const EdgeInsets.fromLTRB(12, 12, 12, 8),
          decoration: BoxDecoration(
              color: Colors.white, borderRadius: BorderRadius.circular(20)),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: List.generate(7, (index) {
              final maxValue =
                  week.fold<int>(0, (max, value) => value > max ? value : max);
              final height = maxValue == 0
                  ? 8.0
                  : 8 + (week[index] / maxValue) * 82;
              return Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    AnimatedContainer(
                      duration: Duration(milliseconds: 350 + index * 70),
                      height: height,
                      margin: const EdgeInsets.symmetric(horizontal: 5),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.bottomCenter,
                          end: Alignment.topCenter,
                          colors: [
                            const Color(0xFF00A896),
                            const Color(0xFF02C39A).withValues(alpha: 0.55),
                          ],
                        ),
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(labels[index],
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                            color: Color(0xFF64748B),
                            fontSize: 8,
                            fontWeight: FontWeight.w700)),
                  ],
                ),
              );
            }),
          ),
        ),
      ],
    );
  }
}