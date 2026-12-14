import 'package:flutter/material.dart';
import 'package:fitness_app/screens/models/exercise_model.dart';
import 'custom_workout_builder_screen.dart';

class ExerciseDetailsScreen extends StatelessWidget {
  const ExerciseDetailsScreen({required this.exercise, super.key});

  final ExerciseModel exercise;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2F6FB),
      appBar: AppBar(
        title: Text(exercise.name,
            style: const TextStyle(
                color: Color(0xFF0F172A), fontWeight: FontWeight.w800)),
        backgroundColor: const Color(0xFFF2F6FB),
        foregroundColor: const Color(0xFF0F172A),
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        children: [
          Container(
            height: 210,
            clipBehavior: Clip.antiAlias,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(22),
            ),
            child: exercise.assetPath == null
                ? const Center(
                    child: Icon(Icons.fitness_center_rounded,
                        color: Color(0xFF00A896), size: 64))
                : Image.asset(exercise.assetPath!,
                    fit: BoxFit.contain,
                    errorBuilder: (_, _, _) => const Center(
                        child: Icon(Icons.fitness_center_rounded,
                            color: Color(0xFF00A896), size: 64))),
          ),
          const SizedBox(height: 12),
          _section('লক্ষ্য পেশি', exercise.targetMuscles.join(', ')),
          _section('সেট / পুনরাবৃত্তি / সময়', exercise.prescription),
          _section('বিশ্রামের সময়', '${exercise.restSeconds} সেকেন্ড'),
          _section('ধাপে ধাপে নির্দেশনা',
              exercise.instructions.asMap().entries.map((entry) =>
                  '${entry.key + 1}. ${entry.value}').join('\n')),
          _section('ফর্ম ও নিরাপত্তা',
              exercise.formTips.map((tip) => '• $tip').join('\n')),
          const SizedBox(height: 8),
          FilledButton.icon(
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) =>
                    CustomWorkoutBuilderScreen(initialExercise: exercise),
              ),
            ),
            style: FilledButton.styleFrom(
              backgroundColor: const Color(0xFF00A896),
              padding: const EdgeInsets.symmetric(vertical: 13),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14)),
            ),
            icon: const Icon(Icons.add_rounded),
            label: const Text('কাস্টম ওয়ার্কআউটে যোগ করুন',
                style: TextStyle(fontWeight: FontWeight.w800)),
          ),
        ],
      ),
    );
  }

  Widget _section(String title, String value) => Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title,
                style: const TextStyle(
                    color: Color(0xFF64748B),
                    fontSize: 10,
                    fontWeight: FontWeight.w700)),
            const SizedBox(height: 5),
            Text(value,
                style: const TextStyle(
                    color: Color(0xFF0F172A),
                    fontSize: 12,
                    height: 1.45,
                    fontWeight: FontWeight.w600)),
          ],
        ),
      );
}