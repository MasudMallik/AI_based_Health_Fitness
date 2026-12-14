import 'package:flutter/material.dart';

class BodyPartCategorySection extends StatelessWidget {
  const BodyPartCategorySection({required this.onSelect, super.key});
  final ValueChanged<String> onSelect;

  @override
  Widget build(BuildContext context) {
    const items = [
      ('Full Body', Icons.accessibility_new_rounded, 0xFF00A896),
      ('Arms', Icons.back_hand_rounded, 0xFFF47791),
      ('Chest', Icons.favorite_rounded, 0xFFF5B544),
      ('Legs', Icons.directions_run_rounded, 0xFF6BA9F7),
      ('Abs', Icons.center_focus_strong_rounded, 0xFFA77BEA),
      ('Back', Icons.self_improvement_rounded, 0xFF02C39A),
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('শরীরের অংশ অনুযায়ী ব্যায়াম',
            style: TextStyle(color: Color(0xFF0F172A), fontSize: 18, fontWeight: FontWeight.w900)),
        const SizedBox(height: 10),
        SizedBox(
          height: 112,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: items.length,
            separatorBuilder: (_, _) => const SizedBox(width: 9),
            itemBuilder: (_, index) {
              final item = items[index];
              final color = Color(item.$3);
              return SizedBox(
                width: 105,
                child: InkWell(
                  onTap: () => onSelect(item.$1),
                  borderRadius: BorderRadius.circular(18),
                  child: Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: color.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(color: color.withValues(alpha: 0.25)),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          width: 48,
                          height: 48,
                          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
                          child: Icon(item.$2, color: Colors.white, size: 24),
                        ),
                        const SizedBox(height: 8),
                        Text(item.$1,
                            style: const TextStyle(color: Color(0xFF0F172A), fontSize: 11, fontWeight: FontWeight.w800)),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}