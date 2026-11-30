import 'dart:math' as math;

import 'package:flutter/material.dart';

const Color _teal = Color(0xFF00A896);
const Color _emerald = Color(0xFF02C39A);
const Color _slate = Color(0xFF0F172A);

class NutritionCard extends StatelessWidget {
  const NutritionCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: _cardDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Expanded(
                child: Text(
                  'আজকের ক্যালোরি ও ম্যাক্রো',
                  style: TextStyle(
                    color: _slate,
                    fontWeight: FontWeight.w800,
                    fontSize: 15,
                  ),
                ),
              ),
              Text(
                'লক্ষ্য: ২৫০০ কিলোক্যালোরি',
                style: TextStyle(
                  color: _slate.withValues(alpha: 0.65),
                  fontSize: 10,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          LayoutBuilder(
            builder: (context, constraints) {
              return Row(
                children: [
                  SizedBox(
                    width: math.min(
                      124,
                      constraints.maxWidth < 360
                          ? constraints.maxWidth * 0.33
                          : constraints.maxWidth * 0.39,
                    ),
                    height: 148,
                    child: Stack(
                      alignment: Alignment.topCenter,
                      children: [
                        CustomPaint(
                          size: const Size(118, 118),
                          painter: _CalorieRingPainter(progress: 0.44),
                        ),
                        Positioned(
                          top: 36,
                          child: Column(
                            children: [
                              const Text(
                                '১১০০',
                                style: TextStyle(
                                  color: _slate,
                                  fontSize: 23,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                              Text(
                                'ক্যালোরি',
                                style: TextStyle(
                                  color: _slate.withValues(alpha: 0.72),
                                  fontSize: 11,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                '১৪০০ বাকি',
                                style: TextStyle(
                                  color: _slate.withValues(alpha: 0.78),
                                  fontSize: 10,
                                ),
                              ),
                            ],
                          ),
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
                          color: Color(0xFF00A896),
                        ),
                        SizedBox(height: 10),
                        _NutrientRow(
                          icon: Icons.fitness_center_rounded,
                          label: 'প্রোটিন',
                          amount: '৬৮ / ১০০ গ্রাম',
                          progress: 0.68,
                          color: Color(0xFF02C39A),
                        ),
                        SizedBox(height: 10),
                        _NutrientRow(
                          icon: Icons.grain_rounded,
                          label: 'কার্বোহাইড্রেট',
                          amount: '১৩০ / ২৫০ গ্রাম',
                          progress: 0.52,
                          color: Color(0xFF4BBFAE),
                        ),
                        SizedBox(height: 10),
                        _NutrientRow(
                          icon: Icons.water_drop_rounded,
                          label: 'ফ্যাট',
                          amount: '৩৫ / ৭০ গ্রাম',
                          progress: 0.50,
                          color: Color(0xFF7BD8C4),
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
                  fontSize: 11,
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
              fontSize: 9,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        const SizedBox(height: 5),
        ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: LinearProgressIndicator(
            value: progress,
            minHeight: 7,
            backgroundColor: const Color(0xFFEAF0F3),
            valueColor: AlwaysStoppedAnimation<Color>(color),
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
      ..color = const Color(0xFFE8EEF2)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 10
      ..strokeCap = StrokeCap.round;
    final active = Paint()
      ..shader = const SweepGradient(
        colors: [_teal, _emerald],
        startAngle: -math.pi / 2,
        endAngle: 3 * math.pi / 2,
      ).createShader(rect)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 10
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
  color: Colors.white,
  borderRadius: BorderRadius.circular(18),
  border: Border.all(color: const Color(0xFFEAF0F3)),
  boxShadow: const [
    BoxShadow(color: Color(0x080F172A), blurRadius: 12, offset: Offset(0, 3)),
  ],
);
