import 'package:flutter/material.dart';
import 'package:fitness_app/screens/models/workout_record_model.dart';

class WorkoutSummaryScreen extends StatelessWidget {
  const WorkoutSummaryScreen({required this.record, super.key});

  final WorkoutRecordModel record;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2F6FB),
      appBar: AppBar(
        title: const Text('ওয়ার্কআউট সংক্ষিপ্ত',
            style: TextStyle(
                color: Color(0xFF0F172A), fontWeight: FontWeight.w800)),
        backgroundColor: const Color(0xFFF2F6FB),
        foregroundColor: const Color(0xFF0F172A),
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                  colors: [Color(0xFFDDF6EB), Color(0xFFE5F1FF)]),
              borderRadius: BorderRadius.circular(22),
            ),
            child: Column(
              children: [
                const CircleAvatar(
                  radius: 30,
                  backgroundColor: Color(0xFF00A896),
                  child: Icon(Icons.check_rounded,
                      color: Colors.white, size: 36),
                ),
                const SizedBox(height: 10),
                Text(record.workoutName,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                        color: Color(0xFF0F172A),
                        fontSize: 20,
                        fontWeight: FontWeight.w900)),
                const SizedBox(height: 5),
                Text(
                  record.completed ? 'সম্পন্ন হয়েছে' : 'অসম্পূর্ণ',
                  style: const TextStyle(
                      color: Color(0xFF00A896),
                      fontWeight: FontWeight.w800),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          _detail('তারিখ',
              '${record.date.day}/${record.date.month}/${record.date.year}'),
          _detail('মোট সময়', '${record.durationMinutes} মিনিট'),
          _detail('ব্যায়ামের সংখ্যা', '${record.exerciseCount} টি'),
        ],
      ),
    );
  }

  Widget _detail(String label, String value) => Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16)),
        child: Row(
          children: [
            Text(label,
                style: const TextStyle(
                    color: Color(0xFF64748B),
                    fontSize: 11,
                    fontWeight: FontWeight.w700)),
            const Spacer(),
            Text(value,
                style: const TextStyle(
                    color: Color(0xFF0F172A),
                    fontSize: 12,
                    fontWeight: FontWeight.w900)),
          ],
        ),
      );
}