class WorkoutRecordModel {
  const WorkoutRecordModel({
    required this.id,
    required this.workoutName,
    required this.date,
    required this.durationMinutes,
    required this.exerciseCount,
    this.completed = true,
  });

  final String id;
  final String workoutName;
  final DateTime date;
  final int durationMinutes;
  final int exerciseCount;
  final bool completed;

  Map<String, dynamic> toJson() => {
        'id': id,
        'workoutName': workoutName,
        'date': date.toIso8601String(),
        'durationMinutes': durationMinutes,
        'exerciseCount': exerciseCount,
        'completed': completed,
      };

  factory WorkoutRecordModel.fromJson(Map<String, dynamic> json) {
    return WorkoutRecordModel(
      id: json['id'] as String,
      workoutName: json['workoutName'] as String,
      date: DateTime.parse(json['date'] as String),
      durationMinutes: json['durationMinutes'] as int,
      exerciseCount: json['exerciseCount'] as int,
      completed: json['completed'] as bool? ?? true,
    );
  }
}