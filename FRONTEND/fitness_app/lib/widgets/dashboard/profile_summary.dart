import 'package:flutter/material.dart';

const Color _slate = Color(0xFF0F172A);
const Color _teal = Color(0xFF00A896);

class ProfileSummary extends StatelessWidget {
  const ProfileSummary({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final columns = constraints.maxWidth >= 760 ? 4 : 2;
        final ratio = columns == 4 ? 1.75 : 1.55;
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
            ),
            _ProfileCard(
              icon: Icons.height_rounded,
              label: 'উচ্চতা',
              value: '১৮০ সেমি',
            ),
            _ProfileCard(
              icon: Icons.track_changes_rounded,
              label: 'লক্ষ্য',
              value: 'ওজন কমানো',
            ),
            _ProfileCard(
              icon: Icons.restaurant_menu_rounded,
              label: 'খাবারের পছন্দ',
              value: 'মাছ, ডিম, ভাত',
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
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 11),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFEAF0F3)),
        boxShadow: const [
          BoxShadow(
            color: Color(0x070F172A),
            blurRadius: 10,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 34,
            height: 34,
            decoration: const BoxDecoration(
              color: Color(0xFFE7F8F3),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: _teal, size: 19),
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
