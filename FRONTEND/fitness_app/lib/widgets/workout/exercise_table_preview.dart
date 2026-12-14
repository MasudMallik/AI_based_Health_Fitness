import 'package:flutter/material.dart';
import 'package:fitness_app/screens/models/exercise_model.dart';

class ExerciseTablePreview extends StatefulWidget {
  const ExerciseTablePreview({
    required this.exercises,
    required this.onDetails,
    required this.onFullTable,
    super.key,
  });

  final List<ExerciseModel> exercises;
  final ValueChanged<ExerciseModel> onDetails;
  final VoidCallback onFullTable;

  @override
  State<ExerciseTablePreview> createState() => _ExerciseTablePreviewState();
}

class _ExerciseTablePreviewState extends State<ExerciseTablePreview> {
  int? _expandedIndex;

  @override
  Widget build(BuildContext context) {
    final preview = widget.exercises.take(3).toList();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('আজকের ব্যায়ামের তালিকা',
            style: TextStyle(
                color: Color(0xFF0F172A),
                fontSize: 18,
                fontWeight: FontWeight.w900)),
        const SizedBox(height: 4),
        const Text('ফ্যাট বার্ন স্টার্টার • আনুমানিক ১৮ মিনিট',
            style: TextStyle(color: Color(0xFF64748B), fontSize: 11)),
        const SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(
              color: Colors.white, borderRadius: BorderRadius.circular(18)),
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 9),
                decoration: const BoxDecoration(
                  color: Color(0xFFEAF3FF),
                  borderRadius: BorderRadius.vertical(top: Radius.circular(18)),
                ),
                child: const Row(
                  children: [
                    Expanded(flex: 4, child: Text('ব্যায়ামের নাম',
                        style: TextStyle(fontSize: 10, fontWeight: FontWeight.w800))),
                    Expanded(flex: 3, child: Text('সেট / সময়',
                        textAlign: TextAlign.center,
                        style: TextStyle(fontSize: 10, fontWeight: FontWeight.w800))),
                    Expanded(flex: 2, child: Text('GIF',
                        textAlign: TextAlign.right,
                        style: TextStyle(fontSize: 10, fontWeight: FontWeight.w800))),
                  ],
                ),
              ),
              ...List.generate(preview.length, (index) {
                final exercise = preview[index];
                final expanded = _expandedIndex == index;
                return Column(
                  children: [
                    InkWell(
                      onTap: () => setState(
                          () => _expandedIndex = expanded ? null : index),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 9),
                        child: Row(
                          children: [
                            Expanded(
                              flex: 4,
                              child: Text(exercise.name,
                                  style: const TextStyle(
                                      color: Color(0xFF0F172A),
                                      fontSize: 12,
                                      fontWeight: FontWeight.w700)),
                            ),
                            Expanded(
                              flex: 3,
                              child: Text(exercise.prescription,
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(
                                      color: Color(0xFF475569), fontSize: 11)),
                            ),
                            Expanded(
                              flex: 2,
                              child: Align(
                                alignment: Alignment.centerRight,
                                child: _exerciseGif(exercise, 42),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    if (expanded)
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.fromLTRB(10, 4, 10, 10),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(12),
                              child: SizedBox(
                                height: 110,
                                width: double.infinity,
                                child: _exerciseGif(exercise, 110),
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(exercise.instructions.join(' • '),
                                style: const TextStyle(
                                    color: Color(0xFF475569),
                                    fontSize: 10,
                                    height: 1.35)),
                            const SizedBox(height: 3),
                            Text(
                                'লক্ষ্য পেশি: ${exercise.targetMuscles.join(', ')}',
                                style: const TextStyle(
                                    color: Color(0xFF00A896),
                                    fontSize: 10,
                                    fontWeight: FontWeight.w700)),
                            Align(
                              alignment: Alignment.centerRight,
                              child: TextButton(
                                onPressed: () => widget.onDetails(exercise),
                                child: const Text('বিস্তারিত দেখুন'),
                              ),
                            ),
                          ],
                        ),
                      ),
                  ],
                );
              }),
            ],
          ),
        ),
        const SizedBox(height: 8),
        SizedBox(
          width: double.infinity,
          child: OutlinedButton(
            onPressed: widget.onFullTable,
            style: OutlinedButton.styleFrom(
              foregroundColor: const Color(0xFF00A896),
              side: const BorderSide(color: Color(0xFF00A896)),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14)),
            ),
            child: const Text('সম্পূর্ণ ব্যায়ামের তালিকা দেখুন',
                style: TextStyle(fontWeight: FontWeight.w800)),
          ),
        ),
      ],
    );
  }

  Widget _exerciseGif(ExerciseModel exercise, double size) {
    if (exercise.assetPath == null) {
      return Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
            color: const Color(0xFFEAF3FF),
            borderRadius: BorderRadius.circular(10)),
        child: const Icon(Icons.fitness_center_rounded,
            color: Color(0xFF6BA9F7), size: 20),
      );
    }
    return Image.asset(
      exercise.assetPath!,
      width: size,
      height: size,
      fit: BoxFit.cover,
      errorBuilder: (_, _, _) => Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
            color: const Color(0xFFEAF3FF),
            borderRadius: BorderRadius.circular(10)),
        child: const Icon(Icons.fitness_center_rounded,
            color: Color(0xFF6BA9F7), size: 20),
      ),
    );
  }
}