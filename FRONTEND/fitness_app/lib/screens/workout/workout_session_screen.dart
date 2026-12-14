import 'package:flutter/material.dart';
import 'package:fitness_app/screens/models/workout_model.dart';
import 'package:fitness_app/screens/models/workout_record_model.dart';

class WorkoutSessionScreen extends StatefulWidget {
  const WorkoutSessionScreen({required this.workout, super.key});

  final WorkoutModel workout;

  @override
  State<WorkoutSessionScreen> createState() => _WorkoutSessionScreenState();
}

class _WorkoutSessionScreenState extends State<WorkoutSessionScreen> {
  int _exerciseIndex = 0;
  bool _finished = false;

  @override
  Widget build(BuildContext context) {
    final exercise = widget.workout.exercises[_exerciseIndex];
    return Scaffold(
      backgroundColor: const Color(0xFFF2F6FB),
      appBar: AppBar(
        title: Text(widget.workout.name,
            style: const TextStyle(
                color: Color(0xFF0F172A), fontWeight: FontWeight.w800)),
        backgroundColor: const Color(0xFFF2F6FB),
        foregroundColor: const Color(0xFF0F172A),
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            LinearProgressIndicator(
              value: (_exerciseIndex + 1) /
                  widget.workout.exercises.length,
              minHeight: 8,
              borderRadius: BorderRadius.circular(8),
              color: const Color(0xFF00A896),
              backgroundColor: const Color(0xFFE2E8F0),
            ),
            const SizedBox(height: 14),
            Container(
              height: 230,
              clipBehavior: Clip.antiAlias,
              decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(22)),
              child: exercise.assetPath == null
                  ? const Center(
                      child: Icon(Icons.fitness_center_rounded,
                          color: Color(0xFF00A896), size: 72))
                  : Image.asset(exercise.assetPath!,
                      fit: BoxFit.contain,
                      errorBuilder: (_, _, _) => const Center(
                          child: Icon(Icons.fitness_center_rounded,
                              color: Color(0xFF00A896), size: 72))),
            ),
            const SizedBox(height: 12),
            Text(exercise.name,
                textAlign: TextAlign.center,
                style: const TextStyle(
                    color: Color(0xFF0F172A),
                    fontSize: 20,
                    fontWeight: FontWeight.w900)),
            const SizedBox(height: 6),
            Text(exercise.prescription,
                textAlign: TextAlign.center,
                style: const TextStyle(
                    color: Color(0xFF00A896),
                    fontSize: 13,
                    fontWeight: FontWeight.w800)),
            const SizedBox(height: 10),
            Text(exercise.instructions.join('\n'),
                textAlign: TextAlign.center,
                style: const TextStyle(
                    color: Color(0xFF475569),
                    fontSize: 12,
                    height: 1.5)),
            const Spacer(),
            FilledButton(
              onPressed: _finished
                  ? null
                  : () {
                      if (_exerciseIndex <
                          widget.workout.exercises.length - 1) {
                        setState(() => _exerciseIndex++);
                      } else {
                        setState(() => _finished = true);
                        final record = WorkoutRecordModel(
                          id: DateTime.now().millisecondsSinceEpoch.toString(),
                          workoutName: widget.workout.name,
                          date: DateTime.now(),
                          durationMinutes: widget.workout.durationMinutes,
                          exerciseCount: widget.workout.exercises.length,
                        );
                        Navigator.of(context).pop(record);
                      }
                    },
              style: FilledButton.styleFrom(
                backgroundColor: const Color(0xFF00A896),
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14)),
              ),
              child: Text(
                  _exerciseIndex == widget.workout.exercises.length - 1
                      ? 'ওয়ার্কআউট সম্পন্ন করুন'
                      : 'পরের ব্যায়াম',
                  style: const TextStyle(fontWeight: FontWeight.w800)),
            ),
          ],
        ),
      ),
    );
  }
}