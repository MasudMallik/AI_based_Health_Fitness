import 'package:flutter/material.dart';
import 'package:fitness_app/screens/data/exercise_data.dart';
import 'exercise_details_screen.dart';

class ExerciseTableScreen extends StatelessWidget {
  const ExerciseTableScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2F6FB),
      appBar: AppBar(
        title: const Text('সম্পূর্ণ ব্যায়ামের তালিকা',
            style: TextStyle(
                color: Color(0xFF0F172A), fontWeight: FontWeight.w800)),
        backgroundColor: const Color(0xFFF2F6FB),
        foregroundColor: const Color(0xFF0F172A),
        elevation: 0,
      ),
      body: ListView.separated(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        itemCount: exerciseLibrary.length,
        separatorBuilder: (_, _) => const SizedBox(height: 8),
        itemBuilder: (_, index) {
          final exercise = exerciseLibrary[index];
          return Container(
            decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16)),
            child: ListTile(
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) =>
                      ExerciseDetailsScreen(exercise: exercise),
                ),
              ),
              leading: CircleAvatar(
                backgroundColor: const Color(0xFFEAF3FF),
                child: Text('${index + 1}',
                    style: const TextStyle(
                        color: Color(0xFF0F172A),
                        fontWeight: FontWeight.w900)),
              ),
              title: Text(exercise.name,
                  style: const TextStyle(
                      color: Color(0xFF0F172A),
                      fontSize: 13,
                      fontWeight: FontWeight.w800)),
              subtitle: Text(
                  '${exercise.prescription} • বিশ্রাম ${exercise.restSeconds} সেকেন্ড',
                  style: const TextStyle(
                      color: Color(0xFF64748B), fontSize: 10)),
              trailing: const Icon(Icons.chevron_right_rounded),
            ),
          );
        },
      ),
    );
  }
}