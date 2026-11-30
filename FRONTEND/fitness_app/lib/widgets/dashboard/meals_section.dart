import 'package:flutter/material.dart';

const Color _slate = Color(0xFF0F172A);
const Color _teal = Color(0xFF00A896);
const Color _emerald = Color(0xFF02C39A);

class MealsSection extends StatefulWidget {
  const MealsSection({this.onNotice, super.key});

  final ValueChanged<String>? onNotice;

  @override
  State<MealsSection> createState() => _MealsSectionState();
}

class _MealsSectionState extends State<MealsSection> {
  final List<_Meal> _meals = [
    _Meal(
      emoji: '🍚',
      name: 'ভাত',
      portion: '৩০০ গ্রাম',
      calories: '৩৯০ ক্যালোরি',
    ),
    _Meal(
      emoji: '🥣',
      name: 'ডাল',
      portion: '১ বাটি',
      calories: '১৮০ ক্যালোরি',
    ),
    _Meal(
      emoji: '🐟',
      name: 'সরষে ইলিশ',
      portion: '১ পিস',
      calories: '৪২০ ক্যালোরি',
    ),
    _Meal(emoji: '🥚', name: 'ডিম', portion: '২টি', calories: '১৪০ ক্যালোরি'),
  ];

  void _addMeal() {
    setState(() {
      _meals.add(
        _Meal(
          emoji: '🍎',
          name: 'আপেল',
          portion: '১টি',
          calories: '৯৫ ক্যালোরি',
        ),
      );
    });
    widget.onNotice?.call('আপেল খাবারের তালিকায় যোগ হয়েছে।');
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(13, 13, 13, 12),
      decoration: _cardDecoration(),
      child: Column(
        children: [
          Row(
            children: [
              const Expanded(
                child: Text(
                  'আজকের খাবার',
                  style: TextStyle(
                    color: _slate,
                    fontSize: 15,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              TextButton(
                onPressed: () => widget.onNotice?.call('আজকের সব খাবার দেখুন।'),
                style: TextButton.styleFrom(
                  foregroundColor: _teal,
                  minimumSize: const Size(40, 36),
                  padding: const EdgeInsets.symmetric(horizontal: 6),
                ),
                child: const Text(
                  'সব দেখুন',
                  style: TextStyle(fontSize: 10, fontWeight: FontWeight.w600),
                ),
              ),
              const Icon(Icons.chevron_right_rounded, color: _teal, size: 18),
            ],
          ),
          const SizedBox(height: 4),
          for (var index = 0; index < _meals.length; index++)
            _MealRow(
              meal: _meals[index],
              onToggle: () => setState(
                () => _meals[index].isComplete = !_meals[index].isComplete,
              ),
              showDivider: index != _meals.length - 1,
            ),
          const SizedBox(height: 8),
          SizedBox(
            width: double.infinity,
            child: TextButton.icon(
              onPressed: _addMeal,
              icon: const Icon(Icons.add_circle_rounded, size: 18),
              label: const Text('আরও খাবার যোগ করুন'),
              style: TextButton.styleFrom(
                foregroundColor: _teal,
                backgroundColor: const Color(0xFFF0F7FC),
                minimumSize: const Size.fromHeight(38),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                textStyle: const TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Meal {
  _Meal({
    required this.emoji,
    required this.name,
    required this.portion,
    required this.calories,
  });

  final String emoji;
  final String name;
  final String portion;
  final String calories;
  bool isComplete = true;
}

class _MealRow extends StatelessWidget {
  const _MealRow({
    required this.meal,
    required this.onToggle,
    required this.showDivider,
  });

  final _Meal meal;
  final VoidCallback onToggle;
  final bool showDivider;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 6),
          child: Row(
            children: [
              Container(
                width: 43,
                height: 39,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: const Color(0xFFF0F7F5),
                  borderRadius: BorderRadius.circular(13),
                ),
                child: Text(meal.emoji, style: const TextStyle(fontSize: 23)),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${meal.name} · ${meal.portion}',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: _slate,
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      meal.calories,
                      style: TextStyle(
                        color: _slate.withValues(alpha: 0.62),
                        fontSize: 9,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 7),
              InkResponse(
                onTap: onToggle,
                radius: 20,
                child: Icon(
                  meal.isComplete
                      ? Icons.check_circle_rounded
                      : Icons.radio_button_unchecked_rounded,
                  color: meal.isComplete
                      ? _emerald
                      : _slate.withValues(alpha: 0.32),
                  size: 19,
                ),
              ),
            ],
          ),
        ),
        if (showDivider)
          const Divider(height: 1, thickness: 1, color: Color(0xFFF0F3F5)),
      ],
    );
  }
}

BoxDecoration _cardDecoration() => BoxDecoration(
  color: Colors.white,
  borderRadius: BorderRadius.circular(18),
  border: Border.all(color: const Color(0xFFEAF0F3)),
  boxShadow: const [
    BoxShadow(color: Color(0x080F172A), blurRadius: 12, offset: Offset(0, 3)),
  ],
);
