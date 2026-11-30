import 'package:flutter/material.dart';

const Color _slate = Color(0xFF0F172A);

class ProfileSummary extends StatelessWidget {
  const ProfileSummary({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final columns = constraints.maxWidth >= 620 ? 4 : 2;
        final ratio = columns == 4 ? 1.65 : 1.55;
        return GridView.count(
          crossAxisCount: columns,
          crossAxisSpacing: 9,
          mainAxisSpacing: 9,
          childAspectRatio: ratio,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          children: const [
            _ProfileCard(
              icon: Icons.monitor_weight_outlined,
              label: 'বর্তমান ওজন',
              value: '৭০ কেজি',
              color: Color(0xFF6BA9F7),
              tint: Color(0xFFE1EDFF),
            ),
            _ProfileCard(
              icon: Icons.height_rounded,
              label: 'উচ্চতা',
              value: '১৮০ সেমি',
              color: Color(0xFF00A896),
              tint: Color(0xFFDDF4EB),
            ),
            _ProfileCard(
              icon: Icons.track_changes_rounded,
              label: 'লক্ষ্য',
              value: 'ওজন কমানো',
              color: Color(0xFFF5B544),
              tint: Color(0xFFFFF0D0),
            ),
            _ProfileCard(
              icon: Icons.restaurant_menu_rounded,
              label: 'খাবারের পছন্দ',
              value: 'মাছ, ডিম, ভাত',
              color: Color(0xFFA77BEA),
              tint: Color(0xFFEEE4FF),
            ),
          ],
        );
      },
    );
  }
}

class _ProfileCard extends StatelessWidget {
  const _ProfileCard({
    required this.icon,
    required this.label,
    required this.value,
    required this.color,
    required this.tint,
  });

  final IconData icon;
  final String label;
  final String value;
  final Color color;
  final Color tint;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 11),
      decoration: BoxDecoration(
        color: tint,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: color.withValues(alpha: 0.13)),
        boxShadow: const [
          BoxShadow(
            color: Color(0x100F172A),
            blurRadius: 16,
            offset: Offset(0, 5),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 34,
            height: 34,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.78),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: color, size: 19),
          ),
          const SizedBox(width: 9),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: _slate.withValues(alpha: 0.72),
                    fontSize: 10,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  value,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: _slate,
                    fontSize: 12,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
