class ExerciseModel {
  const ExerciseModel({
    required this.id,
    required this.name,
    required this.bodyPart,
    required this.difficulty,
    required this.restSeconds,
    required this.targetMuscles,
    required this.instructions,
    required this.formTips,
    this.sets,
    this.reps,
    this.durationMinutes,
    this.assetPath,
  });

  final String id;
  final String name;
  final String bodyPart;
  final String difficulty;
  final int? sets;
  final int? reps;
  final int? durationMinutes;
  final int restSeconds;
  final List<String> targetMuscles;
  final List<String> instructions;
  final List<String> formTips;
  final String? assetPath;

  String get prescription {
    if (durationMinutes != null) return '$durationMinutes মিনিট';
    if (sets != null && reps != null) return '$sets × $reps';
    return 'নিজের সুবিধামতো';
  }
}