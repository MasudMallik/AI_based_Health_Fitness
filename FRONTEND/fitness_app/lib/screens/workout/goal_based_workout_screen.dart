import 'package:flutter/material.dart';
import 'package:fitness_app/screens/data/workout_data.dart';
import 'package:fitness_app/screens/models/workout_model.dart';
import 'workout_session_screen.dart';

class GoalBasedWorkoutScreen extends StatelessWidget {
  const GoalBasedWorkoutScreen({required this.selectedGoal, super.key});

  final String selectedGoal;

  @override
  Widget build(BuildContext context) {
    final plans = workoutPlans
        .where((workout) => workout.goal == selectedGoal)
        .toList();
    return Scaffold(
      backgroundColor: const Color(0xFFF2F6FB),
      appBar: AppBar(
        title: Text(selectedGoal,
            style: const TextStyle(
                color: Color(0xFF0F172A), fontWeight: FontWeight.w800)),
        backgroundColor: const Color(0xFFF2F6FB),
        foregroundColor: const Color(0xFF0F172A),
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        children: [
          ...plans.map((workout) => _WorkoutCard(
                workout: workout,
                onStart: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => WorkoutSessionScreen(workout: workout),
                  ),
                ),
              )),
          if (plans.isEmpty)
            const Center(
              child: Padding(
                padding: EdgeInsets.all(24),
                child: Text('এই লক্ষ্য অনুযায়ী এখন কোনো পরিকল্পনা নেই।',
                    style: TextStyle(color: Color(0xFF64748B))),
              ),
            ),
        ],
      ),
    );
  }
}

class _WorkoutCard extends StatelessWidget {
  const _WorkoutCard({required this.workout, required this.onStart});
  final WorkoutModel workout;
  final VoidCallback onStart;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 52,
                height: 52,
                decoration: const BoxDecoration(
                    color: Color(0xFFDDF6EB), shape: BoxShape.circle),
                child: const Icon(Icons.fitness_center_rounded,
                    color: Color(0xFF00A896)),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(workout.name,
                    style: const TextStyle(
                        color: Color(0xFF0F172A),
                        fontSize: 15,
                        fontWeight: FontWeight.w900)),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(workout.description,
              style: const TextStyle(
                  color: Color(0xFF475569), fontSize: 11, height: 1.4)),
          const SizedBox(height: 8),
          Wrap(spacing: 8, runSpacing: 6, children: [
            Text('${workout.difficulty} • ${workout.durationMinutes} মিনিট',
                style: const TextStyle(
                    color: Color(0xFF64748B),
                    fontSize: 10,
                    fontWeight: FontWeight.w700)),
            Text('${workout.exercises.length} টি ব্যায়াম',
                style: const TextStyle(
                    color: Color(0xFF64748B),
                    fontSize: 10,
                    fontWeight: FontWeight.w700)),
            Text(workout.fitnessLevel,
                style: const TextStyle(
                    color: Color(0xFF00A896),
                    fontSize: 10,
                    fontWeight: FontWeight.w800)),
          ]),
          const SizedBox(height: 8),
          Align(
            alignment: Alignment.centerRight,
            child: TextButton.icon(
              onPressed: onStart,
              icon: const Icon(Icons.play_arrow_rounded),
              label: const Text('ওয়ার্কআউট শুরু'),
            ),
          ),
        ],
      ),
    );
  }
}