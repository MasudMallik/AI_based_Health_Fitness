import 'exercise_model.dart';

class WorkoutModel {
  const WorkoutModel({
    required this.id,
    required this.name,
    required this.description,
    required this.goal,
    required this.bodyPart,
    required this.difficulty,
    required this.fitnessLevel,
    required this.durationMinutes,
    required this.calories,
    required this.exercises,
  });

  final String id;
  final String name;
  final String description;
  final String goal;
  final String bodyPart;
  final String difficulty;
  final String fitnessLevel;
  final int durationMinutes;
  final int calories;
  final List<ExerciseModel> exercises;
}