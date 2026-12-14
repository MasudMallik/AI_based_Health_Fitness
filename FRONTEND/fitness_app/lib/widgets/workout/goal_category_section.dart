import 'package:flutter/material.dart';

class GoalCategorySection extends StatelessWidget {
  const GoalCategorySection({required this.onSelect, super.key});
  final ValueChanged<String> onSelect;

  @override
  Widget build(BuildContext context) {
    const items = [
      ('Weight Loss', 'ওজন কমানো', 'শরীরের অতিরিক্ত চর্বি কমাতে সহায়ক', 0xFFF47791, Icons.monitor_weight_outlined),
      ('Muscle Building', 'পেশি তৈরি', 'বড় পেশি শক্ত ও সক্রিয় করুন', 0xFFF5B544, Icons.fitness_center_rounded),
      ('General Fitness', 'সাধারণ ফিটনেস', 'দৈনিক সুস্থতা ও ব্যালেন্স', 0xFF00A896, Icons.favorite_rounded),
      ('Stamina', 'স্ট্যামিনা বাড়ানো', 'সহনশক্তি ও এনার্জি বাড়ান', 0xFF6BA9F7, Icons.bolt_rounded),
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('লক্ষ্য অনুযায়ী ব্যায়াম',
            style: TextStyle(color: Color(0xFF0F172A), fontSize: 18, fontWeight: FontWeight.w900)),
        const SizedBox(height: 10),
        SizedBox(
          height: 145,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: items.length,
            separatorBuilder: (_, _) => const SizedBox(width: 9),
            itemBuilder: (_, index) {
              final item = items[index];
              final color = Color(item.$4);
              return SizedBox(
                width: 150,
                child: InkWell(
                  onTap: () => onSelect(item.$2),
                  borderRadius: BorderRadius.circular(20),
                  child: Container(
                    padding: const EdgeInsets.all(13),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [color.withValues(alpha: 0.18), Colors.white],
                      ),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: color.withValues(alpha: 0.25)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: 42,
                          height: 42,
                          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
                          child: Icon(item.$5, color: Colors.white, size: 21),
                        ),
                        const SizedBox(height: 9),
                        Text(item.$1,
                            style: const TextStyle(color: Color(0xFF0F172A), fontSize: 12, fontWeight: FontWeight.w900)),
                        Text(item.$2,
                            style: TextStyle(color: color, fontSize: 11, fontWeight: FontWeight.w800)),
                        const SizedBox(height: 4),
                        Text(item.$3,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(color: Color(0xFF64748B), fontSize: 9, height: 1.25)),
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