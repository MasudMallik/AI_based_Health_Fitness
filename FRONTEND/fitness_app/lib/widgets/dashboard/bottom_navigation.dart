import 'package:flutter/material.dart';

const Color _teal = Color(0xFF00A896);
const Color _slate = Color(0xFF64748B);

class DashboardBottomNavigation extends StatelessWidget {
  const DashboardBottomNavigation({
    required this.selectedIndex,
    required this.onItemSelected,
    super.key,
  });

  static const List<String> labels = [
    'হোম',
    'খাবার',
    'AI Companion',
    'স্ক্যানার',
    'ওয়ার্কআউট',
    'প্রোফাইল',
  ];

  static const List<IconData> _icons = [
    Icons.home_rounded,
    Icons.restaurant_menu_rounded,
    Icons.smart_toy_rounded,
    Icons.document_scanner_outlined,
    Icons.fitness_center_rounded,
    Icons.person_outline_rounded,
  ];

  final int selectedIndex;
  final ValueChanged<int> onItemSelected;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 66,
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: Color(0xFFEAF0F3))),
        boxShadow: [
          BoxShadow(
            color: Color(0x080F172A),
            blurRadius: 10,
            offset: Offset(0, -3),
          ),
        ],
      ),
      child: Row(
        children: List.generate(labels.length, (index) {
          final selected = selectedIndex == index;
          final color = selected ? _teal : _slate;
          return Expanded(
            child: Semantics(
              button: true,
              selected: selected,
              label: labels[index],
              child: InkWell(
                onTap: () => onItemSelected(index),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      _icons[index],
                      size: index == 2 ? 23 : 21,
                      color: color,
                    ),
                    const SizedBox(height: 3),
                    Text(
                      labels[index],
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: color,
                        fontSize: index == 2 ? 8 : 9,
                        fontWeight: selected
                            ? FontWeight.w700
                            : FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}
