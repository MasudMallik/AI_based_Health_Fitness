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
      imageAsset: 'assets/images/foods/rice.png',
      fallbackTint: Color(0xFFFFF3DB),
      name: 'ভাত',
      portion: '৩০০ গ্রাম',
      calories: '৩৯০ ক্যালোরি',
    ),
    _Meal(
      imageAsset: 'assets/images/foods/dal.png',
      fallbackTint: Color(0xFFFFEDE2),
      name: 'ডাল',
      portion: '১ বাটি',
      calories: '১৮০ ক্যালোরি',
    ),
    _Meal(
      imageAsset: null,
      fallbackTint: Color(0xFFEAF3FF),
      name: 'সরষে ইলিশ',
      portion: '১ পিস',
      calories: '৪২০ ক্যালোরি',
    ),
    _Meal(
      imageAsset: 'assets/images/foods/eggs.png',
      fallbackTint: Color(0xFFFFF0D8),
      name: 'ডিম',
      portion: '২টি',
      calories: '১৪০ ক্যালোরি',
    ),
  ];

  void _addMeal() {
    setState(() {
      _meals.add(
        _Meal(
          imageAsset: null,
          fallbackTint: Color(0xFFFFE8EA),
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
              Container(
                width: 31,
                height: 31,
                decoration: const BoxDecoration(
                  color: Color(0xFFFFE7EC),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.restaurant_rounded,
                  color: Color(0xFFF47791),
                  size: 17,
                ),
              ),
              const SizedBox(width: 8),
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
                  style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600),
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
                backgroundColor: const Color(0xFFF0FDF4),
                minimumSize: const Size.fromHeight(38),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                textStyle: const TextStyle(
                  fontSize: 12,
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
    required this.imageAsset,
    required this.fallbackTint,
    required this.name,
    required this.portion,
    required this.calories,
  });

  final String? imageAsset;
  final Color fallbackTint;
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
              ClipRRect(
                borderRadius: BorderRadius.circular(13),
                child: SizedBox(
                  width: 48,
                  height: 44,
                  child: meal.imageAsset == null
                      ? _MealImagePlaceholder(tint: meal.fallbackTint)
                      : Image.asset(
                          meal.imageAsset!,
                          fit: BoxFit.cover,
                          width: 48,
                          height: 44,
                          errorBuilder: (context, error, stackTrace) =>
                              _MealImagePlaceholder(tint: meal.fallbackTint),
                        ),
                ),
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
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      meal.calories,
                      style: TextStyle(
                        color: _slate.withValues(alpha: 0.62),
                        fontSize: 10,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 7),
              InkResponse(
                onTap: onToggle,
                radius: 20,
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 220),
                  transitionBuilder: (child, animation) =>
                      ScaleTransition(scale: animation, child: child),
                  child: Icon(
                    meal.isComplete
                        ? Icons.check_circle_rounded
                        : Icons.radio_button_unchecked_rounded,
                    key: ValueKey<bool>(meal.isComplete),
                    color: meal.isComplete
                        ? _emerald
                        : _slate.withValues(alpha: 0.32),
                    size: 19,
                  ),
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

class _MealImagePlaceholder extends StatelessWidget {
  const _MealImagePlaceholder({required this.tint});

  final Color tint;

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: tint,
      child: const Center(
        child: Icon(Icons.restaurant_rounded, color: _teal, size: 22),
      ),
    );
  }
}

BoxDecoration _cardDecoration() => BoxDecoration(
  color: const Color(0xFFFFF8F2),
  borderRadius: BorderRadius.circular(21),
  border: Border.all(color: const Color(0xFFF2D8C8)),
  boxShadow: const [
    BoxShadow(color: Color(0x10A85B3C), blurRadius: 18, offset: Offset(0, 5)),
  ],
);
