import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:fitness_app/screens/data/exercise_data.dart';
import 'package:fitness_app/screens/models/exercise_model.dart';

class CustomWorkoutBuilderScreen extends StatefulWidget {
  const CustomWorkoutBuilderScreen({this.initialExercise, super.key});

  final ExerciseModel? initialExercise;

  @override
  State<CustomWorkoutBuilderScreen> createState() =>
      _CustomWorkoutBuilderScreenState();
}

class _CustomWorkoutBuilderScreenState
    extends State<CustomWorkoutBuilderScreen> {
  static const _storageKey = 'custom_workouts';
  final _nameController = TextEditingController();
  final List<_CustomExercise> _selected = [];
  List<_SavedWorkout> _saved = [];

  @override
  void initState() {
    super.initState();
    if (widget.initialExercise != null) {
      _selected.add(_CustomExercise(widget.initialExercise!));
    }
    _loadSaved();
  }

  Future<void> _loadSaved() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getStringList(_storageKey) ?? [];
    if (!mounted) return;
    setState(() {
      _saved = raw.map((item) {
        final json = jsonDecode(item) as Map<String, dynamic>;
        final ids = (json['exerciseIds'] as List<dynamic>).cast<String>();
        return _SavedWorkout(
          name: json['name'] as String,
          exercises: ids
              .map((id) =>
                  exerciseLibrary.firstWhere((exercise) => exercise.id == id))
              .toList(),
        );
      }).toList();
    });
  }

  Future<void> _saveSaved() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(
      _storageKey,
      _saved
          .map((workout) => jsonEncode({
                'name': workout.name,
                'exerciseIds':
                    workout.exercises.map((exercise) => exercise.id).toList(),
              }))
          .toList(),
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2F6FB),
      appBar: AppBar(
        title: const Text('কাস্টম ওয়ার্কআউট',
            style: TextStyle(
                color: Color(0xFF0F172A), fontWeight: FontWeight.w800)),
        backgroundColor: const Color(0xFFF2F6FB),
        foregroundColor: const Color(0xFF0F172A),
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        children: [
          TextField(
            controller: _nameController,
            decoration: InputDecoration(
              labelText: 'ওয়ার্কআউটের নাম',
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide.none),
            ),
          ),
          const SizedBox(height: 12),
          const Text('ব্যায়াম লাইব্রারি',
              style: TextStyle(
                  color: Color(0xFF0F172A),
                  fontSize: 16,
                  fontWeight: FontWeight.w900)),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: exerciseLibrary.map((exercise) {
              final selected =
                  _selected.any((item) => item.exercise.id == exercise.id);
              return ChoiceChip(
                label: Text(exercise.name),
                selected: selected,
                selectedColor: const Color(0xFFDDF6EB),
                onSelected: (_) => setState(() {
                  if (selected) {
                    _selected.removeWhere(
                        (item) => item.exercise.id == exercise.id);
                  } else {
                    _selected.add(_CustomExercise(exercise));
                  }
                }),
              );
            }).toList(),
          ),
          const SizedBox(height: 14),
          const Text('নির্বাচিত ব্যায়াম',
              style: TextStyle(
                  color: Color(0xFF0F172A),
                  fontSize: 16,
                  fontWeight: FontWeight.w900)),
          const SizedBox(height: 8),
          if (_selected.isEmpty)
            const Padding(
              padding: EdgeInsets.all(12),
              child: Text('এখনও কোনো ব্যায়াম নির্বাচন করা হয়নি।',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Color(0xFF64748B), fontSize: 12)),
            )
          else
            ReorderableListView(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              onReorderItem: (oldIndex, newIndex) {
                setState(() {
                  if (newIndex > oldIndex) newIndex--;
                  final item = _selected.removeAt(oldIndex);
                  _selected.insert(newIndex, item);
                });
              },
              children: [
                for (var i = 0; i < _selected.length; i++)
                  _selectedExerciseTile(i),
              ],
            ),
          const SizedBox(height: 12),
          FilledButton.icon(
            onPressed: _selected.isEmpty
                ? null
                : () async {
                    final name = _nameController.text.trim();
                    if (name.isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                            content: Text('ওয়ার্কআউটের নাম লিখুন')),
                      );
                      return;
                    }
                    setState(() {
                      _saved.insert(
                        0,
                        _SavedWorkout(
                          name: name,
                          exercises: _selected
                              .map((item) => item.exercise)
                              .toList(),
                        ),
                      );
                      _selected.clear();
                      _nameController.clear();
                    });
                    await _saveSaved();
                  },
            style: FilledButton.styleFrom(
              backgroundColor: const Color(0xFF00A896),
              padding: const EdgeInsets.symmetric(vertical: 13),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14)),
            ),
            icon: const Icon(Icons.save_rounded),
            label: const Text('ওয়ার্কআউট সংরক্ষণ করুন',
                style: TextStyle(fontWeight: FontWeight.w800)),
          ),
          const SizedBox(height: 18),
          const Text('সংরক্ষিত ওয়ার্কআউট',
              style: TextStyle(
                  color: Color(0xFF0F172A),
                  fontSize: 16,
                  fontWeight: FontWeight.w900)),
          const SizedBox(height: 8),
          if (_saved.isEmpty)
            const Text('এখনও কোনো কাস্টম ওয়ার্কআউট সংরক্ষণ করা হয়নি।',
                style: TextStyle(color: Color(0xFF64748B), fontSize: 12))
          else
            ..._saved.asMap().entries.map((entry) {
              final index = entry.key;
              final workout = entry.value;
              return Container(
                key: ValueKey('saved-$index-${workout.name}'),
                margin: const EdgeInsets.only(bottom: 8),
                decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16)),
                child: ListTile(
                  title: Text(workout.name,
                      style: const TextStyle(
                          color: Color(0xFF0F172A),
                          fontWeight: FontWeight.w800)),
                  subtitle: Text('${workout.exercises.length} টি ব্যায়াম',
                      style: const TextStyle(
                          color: Color(0xFF64748B), fontSize: 10)),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        tooltip: 'সম্পাদনা',
                        onPressed: () {
                          setState(() {
                            _nameController.text = workout.name;
                            _selected
                              ..clear()
                              ..addAll(workout.exercises
                                  .map((exercise) =>
                                      _CustomExercise(exercise)));
                          });
                        },
                        icon: const Icon(Icons.edit_outlined,
                            color: Color(0xFF6BA9F7)),
                      ),
                      IconButton(
                        tooltip: 'মুছে ফেলুন',
                        onPressed: () async {
                          setState(() => _saved.removeAt(index));
                          await _saveSaved();
                        },
                        icon: const Icon(Icons.delete_outline_rounded,
                            color: Color(0xFFF47791)),
                      ),
                    ],
                  ),
                ),
              );
            }),
        ],
      ),
    );
  }

  Widget _selectedExerciseTile(int index) {
    final item = _selected[index];
    return Container(
      key: ValueKey(item.exercise.id),
      margin: const EdgeInsets.only(bottom: 7),
      padding: const EdgeInsets.fromLTRB(8, 8, 8, 8),
      decoration: BoxDecoration(
          color: Colors.white, borderRadius: BorderRadius.circular(14)),
      child: Column(
        children: [
          Row(
            children: [
              const Icon(Icons.drag_handle_rounded,
                  color: Color(0xFF94A3B8)),
              const SizedBox(width: 4),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(item.exercise.name,
                        style: const TextStyle(
                            color: Color(0xFF0F172A),
                            fontSize: 12,
                            fontWeight: FontWeight.w800)),
                    Text(
                        item.exercise.durationMinutes != null
                            ? '${item.exercise.durationMinutes} মিনিট'
                            : '${item.sets} সেট × ${item.reps} বার',
                        style: const TextStyle(
                            color: Color(0xFF64748B), fontSize: 10)),
                  ],
                ),
              ),
              IconButton(
                tooltip: 'মুছে ফেলুন',
                onPressed: () =>
                    setState(() => _selected.removeAt(index)),
                icon: const Icon(Icons.close_rounded,
                    color: Color(0xFFF47791), size: 20),
              ),
            ],
          ),
          Row(
            children: [
              if (item.exercise.durationMinutes == null) ...[
                const Text('সেট',
                    style: TextStyle(
                        color: Color(0xFF64748B),
                        fontSize: 10,
                        fontWeight: FontWeight.w700)),
                IconButton(
                  onPressed: item.sets > 1
                      ? () => setState(() => item.sets--)
                      : null,
                  icon: const Icon(Icons.remove_circle_outline, size: 18),
                ),
                Text('${item.sets}',
                    style: const TextStyle(
                        color: Color(0xFF0F172A),
                        fontSize: 11,
                        fontWeight: FontWeight.w800)),
                IconButton(
                  onPressed: () => setState(() => item.sets++),
                  icon: const Icon(Icons.add_circle_outline, size: 18),
                ),
                const SizedBox(width: 4),
                const Text('বার',
                    style: TextStyle(
                        color: Color(0xFF64748B),
                        fontSize: 10,
                        fontWeight: FontWeight.w700)),
                IconButton(
                  onPressed: item.reps > 1
                      ? () => setState(() => item.reps--)
                      : null,
                  icon: const Icon(Icons.remove_circle_outline, size: 18),
                ),
                Text('${item.reps}',
                    style: const TextStyle(
                        color: Color(0xFF0F172A),
                        fontSize: 11,
                        fontWeight: FontWeight.w800)),
                IconButton(
                  onPressed: () => setState(() => item.reps++),
                  icon: const Icon(Icons.add_circle_outline, size: 18),
                ),
              ] else
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text('সময়',
                        style: TextStyle(
                            color: Color(0xFF64748B),
                            fontSize: 10,
                            fontWeight: FontWeight.w700)),
                    IconButton(
                      onPressed: item.durationMinutes > 1
                          ? () => setState(() => item.durationMinutes--)
                          : null,
                      icon: const Icon(Icons.remove_circle_outline, size: 18),
                    ),
                    Text('${item.durationMinutes}মি',
                        style: const TextStyle(
                            color: Color(0xFF0F172A),
                            fontSize: 11,
                            fontWeight: FontWeight.w800)),
                    IconButton(
                      onPressed: () => setState(() => item.durationMinutes++),
                      icon: const Icon(Icons.add_circle_outline, size: 18),
                    ),
                  ],
                ),
              const Spacer(),
              const Text('বিশ্রাম',
                  style: TextStyle(
                      color: Color(0xFF64748B),
                      fontSize: 10,
                      fontWeight: FontWeight.w700)),
              IconButton(
                onPressed: item.restSeconds > 15
                    ? () => setState(() => item.restSeconds -= 15)
                    : null,
                icon: const Icon(Icons.remove_circle_outline, size: 18),
              ),
              Text('${item.restSeconds}স',
                  style: const TextStyle(
                      color: Color(0xFF0F172A),
                      fontSize: 11,
                      fontWeight: FontWeight.w800)),
              IconButton(
                onPressed: () => setState(() => item.restSeconds += 15),
                icon: const Icon(Icons.add_circle_outline, size: 18),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _CustomExercise {
  _CustomExercise(this.exercise)
      : sets = exercise.sets ?? 3,
        reps = exercise.reps ?? 12,
        restSeconds = exercise.restSeconds,
        durationMinutes = exercise.durationMinutes ?? 1;
  final ExerciseModel exercise;
  int sets = 3;
  int reps = 12;
  int restSeconds = 45;
  int durationMinutes = 1;
}

class _SavedWorkout {
  const _SavedWorkout({required this.name, required this.exercises});
  final String name;
  final List<ExerciseModel> exercises;
}