import 'dart:math' as math;

import 'package:flutter/material.dart';

const Color _slate = Color(0xFF0F172A);
const List<Color> _chartColors = [
  Color(0xFFF47791),
  Color(0xFF6BA9F7),
  Color(0xFFA77BEA),
];

class MacroChart extends StatelessWidget {
  const MacroChart({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: _cardDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'আজকের ম্যাক্রো (গ্রাম)',
            style: TextStyle(
              color: _slate,
              fontSize: 14,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 10),
          LayoutBuilder(
            builder: (context, constraints) {
              return Row(
                children: [
                  SizedBox(
                    width: math.min(132, constraints.maxWidth * 0.43),
                    height: 124,
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        TweenAnimationBuilder<double>(
                          tween: Tween(begin: 0, end: 1),
                          duration: const Duration(milliseconds: 1250),
                          curve: Curves.easeOutCubic,
                          builder: (context, progress, child) => CustomPaint(
                            size: const Size(112, 112),
                            painter: _MacroPiePainter(
                              values: const [27, 52, 21],
                              colors: _chartColors,
                              progress: progress,
                            ),
                          ),
                        ),
                        const Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              'মোট',
                              style: TextStyle(
                                color: Color(0xFF64748B),
                                fontSize: 10,
                              ),
                            ),
                            Text(
                              '২৩৩ গ্রাম',
                              style: TextStyle(
                                color: _slate,
                                fontSize: 11,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 9),
                  const Expanded(
                    child: Column(
                      children: [
                        _MacroLegend(
                          color: Color(0xFFF47791),
                          label: 'প্রোটিন',
                          amount: '৬৮ গ্রাম (২৭%)',
                        ),
                        SizedBox(height: 12),
                        _MacroLegend(
                          color: Color(0xFF6BA9F7),
                          label: 'কার্বোহাইড্রেট',
                          amount: '১৩০ গ্রাম (৫২%)',
                        ),
                        SizedBox(height: 12),
                        _MacroLegend(
                          color: Color(0xFFA77BEA),
                          label: 'ফ্যাট',
                          amount: '৩৫ গ্রাম (২১%)',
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

class _MacroLegend extends StatelessWidget {
  const _MacroLegend({
    required this.color,
    required this.label,
    required this.amount,
  });

  final Color color;
  final String label;
  final String amount;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Container(
          width: 9,
          height: 9,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 7),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: _slate,
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                amount,
                style: TextStyle(
                  color: _slate.withValues(alpha: 0.70),
                  fontSize: 10,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _MacroPiePainter extends CustomPainter {
  const _MacroPiePainter({
    required this.values,
    required this.colors,
    required this.progress,
  });

  final List<double> values;
  final List<Color> colors;
  final double progress;

  @override
  void paint(Canvas canvas, Size size) {
    final diameter = math.min(size.width, size.height) - 10;
    final rect = Rect.fromCenter(
      center: Offset(size.width / 2, size.height / 2),
      width: diameter,
      height: diameter,
    );
    final total = values.fold<double>(0, (sum, value) => sum + value);
    var startAngle = -math.pi / 2;
    for (var index = 0; index < values.length; index++) {
      final sweep = math.pi * 2 * values[index] / total * progress;
      final paint = Paint()
        ..color = colors[index]
        ..style = PaintingStyle.stroke
        ..strokeWidth = 12
        ..strokeCap = StrokeCap.round;
      canvas.drawArc(
        rect.deflate(7),
        startAngle + 0.025,
        math.max(0, sweep - 0.05),
        false,
        paint,
      );
      startAngle += sweep;
    }
  }

  @override
  bool shouldRepaint(covariant _MacroPiePainter oldDelegate) =>
      oldDelegate.values != values ||
      oldDelegate.colors != colors ||
      oldDelegate.progress != progress;
}

BoxDecoration _cardDecoration() => BoxDecoration(
  color: const Color(0xFFFAF3FF),
  borderRadius: BorderRadius.circular(21),
  border: Border.all(color: const Color(0xFFE2D1F6)),
  boxShadow: const [
    BoxShadow(color: Color(0x10A77BEA), blurRadius: 18, offset: Offset(0, 5)),
  ],
);
