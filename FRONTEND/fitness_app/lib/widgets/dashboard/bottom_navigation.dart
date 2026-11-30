import 'package:flutter/material.dart';

const Color _teal = Color(0xFF00A896);
const Color _slate = Color(0xFF708096);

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
        color: Color(0xFFFCFEFF),
        border: Border(top: BorderSide(color: Color(0xFFDCEAF4))),
        boxShadow: [
          BoxShadow(
            color: Color(0x100F172A),
            blurRadius: 10,
            offset: Offset(0, -3),
          ),
        ],
      ),
      child: Row(
        children: List.generate(labels.length, (index) {
          final selected = selectedIndex == index;
          return Expanded(
            child: Semantics(
              button: true,
              selected: selected,
              label: labels[index],
              child: InkWell(
                onTap: () => onItemSelected(index),
                borderRadius: BorderRadius.circular(14),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 220),
                      curve: Curves.easeOutCubic,
                      width: 38,
                      height: 31,
                      decoration: BoxDecoration(
                        color: selected
                            ? const Color(0xFFDDF6EB)
                            : index == 2
                            ? const Color(0xFFEAF3FF)
                            : Colors.transparent,
                        borderRadius: BorderRadius.circular(13),
                      ),
                      child: Icon(
                        _icons[index],
                        size: index == 2 ? 22 : 20,
                        color: selected
                            ? _teal
                            : index == 2
                            ? const Color(0xFF6BA9F7)
                            : _slate,
                      ),
                    ),
                    const SizedBox(height: 2),
                    AnimatedDefaultTextStyle(
                      duration: const Duration(milliseconds: 220),
                      curve: Curves.easeOut,
                      style: TextStyle(
                        color: selected ? _teal : _slate,
                        fontSize: index == 2 ? 8 : 9,
                        fontWeight: selected
                            ? FontWeight.w800
                            : FontWeight.w500,
                      ),
                      child: Text(
                        labels[index],
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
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
