import 'dart:math' as math;

import 'package:flutter/material.dart';

const Color _slate = Color(0xFF0F172A);
const List<Color> _chartColors = [
  Color(0xFF00A896),
  Color(0xFF02C39A),
  Color(0xFF7BD8C4),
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
                    child: CustomPaint(
                      painter: _MacroPiePainter(
                        values: const [27, 52, 21],
                        colors: _chartColors,
                      ),
                    ),
                  ),
                  const SizedBox(width: 9),
                  const Expanded(
                    child: Column(
                      children: [
                        _MacroLegend(
                          color: Color(0xFF00A896),
                          label: 'প্রোটিন',
                          amount: '৬৮ গ্রাম (২৭%)',
                        ),
                        SizedBox(height: 12),
                        _MacroLegend(
                          color: Color(0xFF02C39A),
                          label: 'কার্বোহাইড্রেট',
                          amount: '১৩০ গ্রাম (৫২%)',
                        ),
                        SizedBox(height: 12),
                        _MacroLegend(
                          color: Color(0xFF7BD8C4),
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
      children: [
        Container(
          width: 9,
          height: 9,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 7),
        Expanded(
          child: Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: _slate,
              fontSize: 10,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        const SizedBox(width: 4),
        Text(
          amount,
          style: TextStyle(color: _slate.withValues(alpha: 0.70), fontSize: 9),
        ),
      ],
    );
  }
}

class _MacroPiePainter extends CustomPainter {
  const _MacroPiePainter({required this.values, required this.colors});

  final List<double> values;
  final List<Color> colors;

  @override
  void paint(Canvas canvas, Size size) {
    final diameter = math.min(size.width, size.height) - 8;
    final rect = Rect.fromCenter(
      center: Offset(size.width / 2, size.height / 2),
      width: diameter,
      height: diameter,
    );
    final total = values.fold<double>(0, (sum, value) => sum + value);
    var startAngle = -math.pi / 2;
    for (var index = 0; index < values.length; index++) {
      final sweep = math.pi * 2 * values[index] / total;
      final paint = Paint()
        ..color = colors[index]
        ..style = PaintingStyle.fill;
      canvas.drawArc(rect, startAngle, sweep, true, paint);
      startAngle += sweep;
    }
    final outline = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;
    startAngle = -math.pi / 2;
    for (final value in values) {
      canvas.drawLine(
        Offset(size.width / 2, size.height / 2),
        Offset(
          size.width / 2 + diameter / 2 * math.cos(startAngle),
          size.height / 2 + diameter / 2 * math.sin(startAngle),
        ),
        outline,
      );
      startAngle += math.pi * 2 * value / total;
    }
  }

  @override
  bool shouldRepaint(covariant _MacroPiePainter oldDelegate) =>
      oldDelegate.values != values || oldDelegate.colors != colors;
}

BoxDecoration _cardDecoration() => BoxDecoration(
  color: Colors.white,
  borderRadius: BorderRadius.circular(18),
  border: Border.all(color: const Color(0xFFEAF0F3)),
  boxShadow: const [
    BoxShadow(color: Color(0x080F172A), blurRadius: 12, offset: Offset(0, 3)),
  ],
);
