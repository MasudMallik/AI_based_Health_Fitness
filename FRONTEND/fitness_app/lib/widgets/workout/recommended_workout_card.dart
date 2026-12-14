import 'package:flutter/material.dart';
import 'package:fitness_app/screens/models/workout_model.dart';

class RecommendedWorkoutCard extends StatelessWidget {
  const RecommendedWorkoutCard({
    required this.workout,
    required this.onStart,
    super.key,
  });

  final WorkoutModel workout;
  final VoidCallback onStart;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFFDCF6EE), Color(0xFFE7F1FF)],
        ),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: const Color(0xFFBDE6D9)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('আজকের জন্য আপনার ওয়ার্কআউট',
                        style: TextStyle(
                            color: Color(0xFF0F172A),
                            fontSize: 18,
                            fontWeight: FontWeight.w900)),
                    const SizedBox(height: 8),
                    Text(workout.name,
                        style: const TextStyle(
                            color: Color(0xFF0F172A),
                            fontSize: 17,
                            fontWeight: FontWeight.w900)),
                  ],
                ),
              ),
              Container(
                width: 74,
                height: 74,
                decoration: const BoxDecoration(
                    color: Colors.white, shape: BoxShape.circle),
                child: const Icon(Icons.fitness_center_rounded,
                    color: Color(0xFF00A896), size: 38),
              ),
            ],
          ),
          const SizedBox(height: 7),
          Text(workout.description,
              style: const TextStyle(
                  color: Color(0xFF475569), fontSize: 12, height: 1.4)),
          const SizedBox(height: 10),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: [
              _chip('${workout.fitnessLevel} লেভেল'),
              _chip('${workout.durationMinutes} মিনিট'),
              _chip('${workout.exercises.length} টি ব্যায়াম'),
              _chip('≈ ${workout.calories} kcal'),
            ],
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: FilledButton.icon(
              onPressed: onStart,
              style: FilledButton.styleFrom(
                backgroundColor: const Color(0xFF00A896),
                padding: const EdgeInsets.symmetric(vertical: 13),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14)),
              ),
              icon: const Icon(Icons.play_arrow_rounded),
              label: const Text('ওয়ার্কআউট শুরু করুন',
                  style: TextStyle(fontWeight: FontWeight.w800)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _chip(String text) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Text(text,
            style: const TextStyle(
                color: Color(0xFF475569),
                fontSize: 9,
                fontWeight: FontWeight.w700)),
      );
}