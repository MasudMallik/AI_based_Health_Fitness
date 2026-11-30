import 'package:flutter/material.dart';

const Color _slate = Color(0xFF0F172A);
const Color _teal = Color(0xFF00A896);

class ActivityCards extends StatelessWidget {
  const ActivityCards({required this.onTap, super.key});

  final ValueChanged<String> onTap;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final compact = constraints.maxWidth < 390;
        return Row(
          children: [
            Expanded(
              child: _ActivityCard(
                icon: Icons.directions_walk_rounded,
                title: 'আজকের পদক্ষেপ',
                value: '৬,৪২০',
                goal: '/ ১০,০০০',
                progress: 0.64,
                onTap: () => onTap('আজকের পদক্ষেপ'),
                compact: compact,
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: _ActivityCard(
                icon: Icons.fitness_center_rounded,
                title: 'আজকের ওয়ার্কআউট',
                value: '৩৫ মিনিট',
                goal: 'লক্ষ্য ৪৫ মিনিট',
                progress: 0.78,
                onTap: () => onTap('আজকের ওয়ার্কআউট'),
                compact: compact,
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: _ActivityCard(
                icon: Icons.nightlight_round,
                title: 'সাপ্তাহিক গড় ঘুম',
                value: '৭.১ ঘণ্টা',
                goal: 'লক্ষ্য ৮ ঘণ্টা',
                progress: 0.89,
                onTap: () => onTap('সাপ্তাহিক গড় ঘুম'),
                compact: compact,
              ),
            ),
          ],
        );
      },
    );
  }
}

class _ActivityCard extends StatelessWidget {
  const _ActivityCard({
    required this.icon,
    required this.title,
    required this.value,
    required this.goal,
    required this.progress,
    required this.onTap,
    required this.compact,
  });

  final IconData icon;
  final String title;
  final String value;
  final String goal;
  final double progress;
  final VoidCallback onTap;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: const Color(0xFFF0FDF4),
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: EdgeInsets.all(compact ? 9 : 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(icon, color: _teal, size: 19),
              const SizedBox(height: 7),
              Text(
                title,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: _slate.withValues(alpha: 0.74),
                  fontSize: compact ? 9 : 10,
                  height: 1.25,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 4),
              FittedBox(
                fit: BoxFit.scaleDown,
                alignment: Alignment.centerLeft,
                child: Text(
                  value,
                  style: TextStyle(
                    color: _slate,
                    fontSize: compact ? 15 : 17,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              const SizedBox(height: 2),
              Text(
                goal,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: _slate.withValues(alpha: 0.62),
                  fontSize: compact ? 8 : 9,
                ),
              ),
              const SizedBox(height: 7),
              ClipRRect(
                borderRadius: BorderRadius.circular(6),
                child: LinearProgressIndicator(
                  value: progress,
                  minHeight: 5,
                  backgroundColor: Colors.white,
                  valueColor: const AlwaysStoppedAnimation<Color>(
                    Color(0xFF02C39A),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
