import 'dart:math' as math;

import 'package:flutter/material.dart';

const Color _amber = Color(0xFFF5B544);
const Color _coral = Color(0xFFF47791);
const Color _sky = Color(0xFF6BA9F7);
const Color _purple = Color(0xFFA77BEA);
const Color _slate = Color(0xFF0F172A);

class NutritionCard extends StatelessWidget {
  const NutritionCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: _cardDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Expanded(
                child: Row(
                  children: [
                    Icon(
                      Icons.local_fire_department_rounded,
                      color: _amber,
                      size: 19,
                    ),
                    SizedBox(width: 7),
                    Expanded(
                      child: Text(
                        'আজকের পুষ্টি',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: _slate,
                          fontWeight: FontWeight.w800,
                          fontSize: 15,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 6),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFF1D6),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  'লক্ষ্য ২৫০০',
                  style: TextStyle(
                    color: const Color(0xFF8C5D12),
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          LayoutBuilder(
            builder: (context, constraints) {
              final ringSize = math
                  .min(116.0, constraints.maxWidth * 0.38)
                  .toDouble();
              return Row(
                children: [
                  SizedBox(
                    width: ringSize,
                    height: 134,
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        TweenAnimationBuilder<double>(
                          tween: Tween(begin: 0, end: 0.44),
                          duration: const Duration(milliseconds: 1250),
                          curve: Curves.easeOutCubic,
                          builder: (context, progress, child) => CustomPaint(
                            size: Size(ringSize, ringSize),
                            painter: _CalorieRingPainter(progress: progress),
                          ),
                        ),
                        Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Text(
                              '১১০০',
                              style: TextStyle(
                                color: _slate,
                                fontSize: 23,
                                fontWeight: FontWeight.w800,
                                height: 1.15,
                              ),
                            ),
                            Text(
                              'খাওয়া ক্যালোরি',
                              style: TextStyle(
                                color: _slate.withValues(alpha: 0.72),
                                fontSize: 10,
                              ),
                            ),
                            const SizedBox(height: 3),
                            Text(
                              '১৪০০ বাকি',
                              style: TextStyle(
                                color: const Color(0xFFB77613),
                                fontSize: 10,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 10),
                  const Expanded(
                    child: Column(
                      children: [
                        _NutrientRow(
                          icon: Icons.local_fire_department_rounded,
                          label: 'ক্যালোরি',
                          amount: '১১০০ / ২৫০০ কিলোক্যালোরি',
                          progress: 0.44,
                          color: _amber,
                        ),
                        SizedBox(height: 10),
                        _NutrientRow(
                          icon: Icons.fitness_center_rounded,
                          label: 'প্রোটিন',
                          amount: '৬৮ / ১০০ গ্রাম',
                          progress: 0.68,
                          color: _coral,
                        ),
                        SizedBox(height: 10),
                        _NutrientRow(
                          icon: Icons.grain_rounded,
                          label: 'কার্বোহাইড্রেট',
                          amount: '১৩০ / ২৫০ গ্রাম',
                          progress: 0.52,
                          color: _sky,
                        ),
                        SizedBox(height: 10),
                        _NutrientRow(
                          icon: Icons.water_drop_rounded,
                          label: 'ফ্যাট',
                          amount: '৩৫ / ৭০ গ্রাম',
                          progress: 0.50,
                          color: _purple,
                        ),
                      ],
                    ),
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}

class _NutrientRow extends StatelessWidget {
  const _NutrientRow({
    required this.icon,
    required this.label,
    required this.amount,
    required this.progress,
    required this.color,
  });

  final IconData icon;
  final String label;
  final String amount;
  final double progress;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Container(
              width: 26,
              height: 26,
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.13),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: color, size: 15),
            ),
            const SizedBox(width: 7),
            Expanded(
              child: Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: _slate,
                  fontWeight: FontWeight.w600,
                  fontSize: 12,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 2),
        Align(
          alignment: Alignment.centerRight,
          child: Text(
            amount,
            style: TextStyle(
              color: _slate.withValues(alpha: 0.76),
              fontSize: 10,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        const SizedBox(height: 5),
        TweenAnimationBuilder<double>(
          tween: Tween(begin: 0, end: progress),
          duration: const Duration(milliseconds: 1000),
          curve: Curves.easeOutCubic,
          builder: (context, animatedProgress, child) => ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: LinearProgressIndicator(
              value: animatedProgress,
              minHeight: 8,
              backgroundColor: color.withValues(alpha: 0.13),
              valueColor: AlwaysStoppedAnimation<Color>(color),
            ),
          ),
        ),
      ],
    );
  }
}

class _CalorieRingPainter extends CustomPainter {
  const _CalorieRingPainter({required this.progress});

  final double progress;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final track = Paint()
      ..color = const Color(0xFFF6E7C8)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 11
      ..strokeCap = StrokeCap.round;
    final active = Paint()
      ..shader = const SweepGradient(
        colors: [_amber, Color(0xFFF08A3C)],
        startAngle: -math.pi / 2,
        endAngle: 3 * math.pi / 2,
      ).createShader(rect)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 11
      ..strokeCap = StrokeCap.round;
    final circle = rect.deflate(8);
    canvas.drawArc(circle, 0, math.pi * 2, false, track);
    canvas.drawArc(circle, -math.pi / 2, math.pi * 2 * progress, false, active);
  }

  @override
  bool shouldRepaint(covariant _CalorieRingPainter oldDelegate) =>
      oldDelegate.progress != progress;
}

BoxDecoration _cardDecoration() => BoxDecoration(
  gradient: const LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFFFFF8E9), Color(0xFFFFFCF5)],
  ),
  borderRadius: BorderRadius.circular(22),
  border: Border.all(color: const Color(0xFFF0DDB8)),
  boxShadow: const [
    BoxShadow(color: Color(0x12B77613), blurRadius: 20, offset: Offset(0, 6)),
  ],
);
