import 'package:flutter/material.dart';
import 'package:fitness_app/screens/data/exercise_data.dart';
import 'exercise_details_screen.dart';

class BodyPartWorkoutScreen extends StatefulWidget {
  const BodyPartWorkoutScreen({required this.selectedBodyPart, super.key});

  final String selectedBodyPart;

  @override
  State<BodyPartWorkoutScreen> createState() => _BodyPartWorkoutScreenState();
}

class _BodyPartWorkoutScreenState extends State<BodyPartWorkoutScreen> {
  String _difficulty = 'সব';

  @override
  Widget build(BuildContext context) {
    var exercises = exerciseLibrary
        .where((exercise) =>
            widget.selectedBodyPart == 'Full Body' ||
            exercise.bodyPart == widget.selectedBodyPart)
        .toList();
    if (_difficulty != 'সব') {
      exercises = exercises
          .where((exercise) => exercise.difficulty == _difficulty)
          .toList();
    }
    return Scaffold(
      backgroundColor: const Color(0xFFF2F6FB),
      appBar: AppBar(
        title: Text('${widget.selectedBodyPart} ব্যায়াম',
            style: const TextStyle(
                color: Color(0xFF0F172A), fontWeight: FontWeight.w800)),
        backgroundColor: const Color(0xFFF2F6FB),
        foregroundColor: const Color(0xFF0F172A),
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        children: [
          Wrap(
            spacing: 8,
            children: ['সব', 'সহজ', 'মধ্যম'].map((difficulty) {
              final selected = _difficulty == difficulty;
              return ChoiceChip(
                label: Text(difficulty),
                selected: selected,
                onSelected: (_) => setState(() => _difficulty = difficulty),
                selectedColor: const Color(0xFFDDF6EB),
              );
            }).toList(),
          ),
          const SizedBox(height: 10),
          ...exercises.map((exercise) => Container(
                margin: const EdgeInsets.only(bottom: 8),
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
                  leading: const CircleAvatar(
                    backgroundColor: Color(0xFFEAF3FF),
                    child: Icon(Icons.fitness_center_rounded,
                        color: Color(0xFF6BA9F7), size: 20),
                  ),
                  title: Text(exercise.name,
                      style: const TextStyle(
                          color: Color(0xFF0F172A),
                          fontSize: 13,
                          fontWeight: FontWeight.w800)),
                  subtitle: Text(
                      '${exercise.difficulty} • ${exercise.prescription}',
                      style: const TextStyle(
                          color: Color(0xFF64748B), fontSize: 10)),
                  trailing: const Icon(Icons.chevron_right_rounded),
                ),
              )),
          if (exercises.isEmpty)
            const Center(
              child: Padding(
                padding: EdgeInsets.all(24),
                child: Text('এই ফিল্টারে কোনো ব্যায়াম পাওয়া যায়নি।',
                    style: TextStyle(color: Color(0xFF64748B))),
              ),
            ),
        ],
      ),
    );
  }
}