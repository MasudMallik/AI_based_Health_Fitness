import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:fitness_app/models/user_profile.dart';
import 'package:fitness_app/screens/data/exercise_data.dart';
import 'package:fitness_app/screens/data/workout_data.dart';
import 'package:fitness_app/screens/models/workout_record_model.dart';
import 'package:fitness_app/screens/profile_screen.dart';
import 'package:fitness_app/widgets/dashboard/bottom_navigation.dart';
import 'package:fitness_app/widgets/workout/body_part_category_section.dart';
import 'package:fitness_app/widgets/workout/custom_workout_card.dart';
import 'package:fitness_app/widgets/workout/exercise_table_preview.dart';
import 'package:fitness_app/widgets/workout/goal_category_section.dart';
import 'package:fitness_app/widgets/workout/recommended_workout_card.dart';
import 'package:fitness_app/widgets/workout/workout_header.dart';
import 'package:fitness_app/widgets/workout/workout_history_section.dart';
import 'package:fitness_app/widgets/workout/workout_progress_section.dart';
import 'goal_based_workout_screen.dart';
import 'body_part_workout_screen.dart';
import 'exercise_table_screen.dart';
import 'exercise_details_screen.dart';
import 'custom_workout_builder_screen.dart';
import 'workout_session_screen.dart';
import 'workout_summary_screen.dart';

class WorkoutHomeScreen extends StatefulWidget {
  const WorkoutHomeScreen({this.userProfile, super.key});

  final UserProfile? userProfile;

  @override
  State<WorkoutHomeScreen> createState() => _WorkoutHomeScreenState();
}

class _WorkoutHomeScreenState extends State<WorkoutHomeScreen> {
  static const _recordsKey = 'workout_records';
  List<WorkoutRecordModel> _records = [];

  @override
  void initState() {
    super.initState();
    _loadRecords();
  }

  Future<void> _loadRecords() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getStringList(_recordsKey) ?? [];
    if (!mounted) return;
    setState(() {
      _records = raw
          .map((item) => WorkoutRecordModel.fromJson(
              jsonDecode(item) as Map<String, dynamic>))
          .toList();
    });
  }

  Future<void> _saveRecords() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(
      _recordsKey,
      _records.map((record) => jsonEncode(record.toJson())).toList(),
    );
  }

  int get _streakDays {
    final days = _records.where((r) => r.completed).map((r) =>
        DateTime(r.date.year, r.date.month, r.date.day)).toSet().toList()
      ..sort((a, b) => b.compareTo(a));
    if (days.isEmpty) return 0;
    var streak = 1;
    for (var i = 1; i < days.length; i++) {
      if (days[i - 1].difference(days[i]).inDays == 1) {
        streak++;
      } else {
        break;
      }
    }
    return streak;
  }

  @override
  Widget build(BuildContext context) {
    final recommendation = workoutPlans.first;
    return Scaffold(
      backgroundColor: const Color(0xFFF2F6FB),
      body: SafeArea(
        child: Column(
          children: [
            WorkoutHeader(
              streakDays: _streakDays,
              userProfile: widget.userProfile,
              onMenuTap: () => _showMessage('মেনু শীঘ্রই আসছে।'),
              onProfileTap: () {
                Navigator.of(context).push(MaterialPageRoute<void>(
                  builder: (_) =>
                      ProfileScreen(userProfile: widget.userProfile),
                ));
              },
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(16, 14, 16, 20),
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 1120),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        WorkoutProgressSection(records: _records),
                        const SizedBox(height: 18),
                        WorkoutHistorySection(
                          records: _records,
                          onRecordTap: (record) {
                            Navigator.of(context).push(
                                MaterialPageRoute<void>(
                                    builder: (_) =>
                                        WorkoutSummaryScreen(record: record)));
                          },
                        ),
                        const SizedBox(height: 18),
                        RecommendedWorkoutCard(
                          workout: recommendation,
                          onStart: () async {
                            final record =
                                await Navigator.of(context).push<WorkoutRecordModel>(
                              MaterialPageRoute(
                                builder: (_) =>
                                    WorkoutSessionScreen(workout: recommendation),
                              ),
                            );
                            if (record != null) {
                              setState(() => _records.insert(0, record));
                              await _saveRecords();
                            }
                          },
                        ),
                        const SizedBox(height: 18),
                        GoalCategorySection(
                          onSelect: (goal) {
                            Navigator.of(context).push(MaterialPageRoute<void>(
                              builder: (_) =>
                                  GoalBasedWorkoutScreen(selectedGoal: goal),
                            ));
                          },
                        ),
                        const SizedBox(height: 18),
                        BodyPartCategorySection(
                          onSelect: (bodyPart) {
                            Navigator.of(context).push(MaterialPageRoute<void>(
                              builder: (_) => BodyPartWorkoutScreen(
                                  selectedBodyPart: bodyPart),
                            ));
                          },
                        ),
                        const SizedBox(height: 18),
                        ExerciseTablePreview(
                          exercises: exerciseLibrary,
                          onDetails: (exercise) {
                            Navigator.of(context).push(MaterialPageRoute<void>(
                              builder: (_) =>
                                  ExerciseDetailsScreen(exercise: exercise),
                            ));
                          },
                          onFullTable: () {
                            Navigator.of(context).push(MaterialPageRoute<void>(
                              builder: (_) => const ExerciseTableScreen(),
                            ));
                          },
                        ),
                        const SizedBox(height: 18),
                        CustomWorkoutCard(
                          onCreate: () {
                            Navigator.of(context).push(MaterialPageRoute<void>(
                              builder: (_) =>
                                  const CustomWorkoutBuilderScreen(),
                            ));
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        top: false,
        child: DashboardBottomNavigation(
          selectedIndex: 4,
          onItemSelected: (index) {
            if (index == 4) return;
            Navigator.of(context).pop();
          },
        ),
      ),
    );
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }
}