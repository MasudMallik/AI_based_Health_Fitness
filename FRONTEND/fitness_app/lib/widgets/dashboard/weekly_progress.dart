import 'package:flutter/material.dart';

const Color _slate = Color(0xFF0F172A);
const List<Color> _lineColors = [
  Color(0xFF00A896),
  Color(0xFF02C39A),
  Color(0xFF7BD8C4),
];

class WeeklyProgress extends StatelessWidget {
  const WeeklyProgress({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: _cardDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'সাপ্তাহিক অগ্রগতি',
            style: TextStyle(
              color: _slate,
              fontSize: 14,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 10),
          SizedBox(
            height: 110,
            width: double.infinity,
            child: CustomPaint(painter: _WeeklyLinesPainter()),
          ),
          const SizedBox(height: 4),
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _DayLabel('সোম'),
              _DayLabel('মঙ্গল'),
              _DayLabel('বুধ'),
              _DayLabel('বৃহ'),
              _DayLabel('শুক্র'),
              _DayLabel('শনি'),
              _DayLabel('রবি'),
            ],
          ),
          const SizedBox(height: 10),
          const Wrap(
            spacing: 12,
            runSpacing: 7,
            children: [
              _ProgressLegend(color: Color(0xFF00A896), label: 'ক্যালোরি'),
              _ProgressLegend(color: Color(0xFF02C39A), label: 'প্রোটিন'),
              _ProgressLegend(color: Color(0xFF7BD8C4), label: 'ওজন'),
            ],
          ),
        ],
      ),
    );
  }
}

class _DayLabel extends StatelessWidget {
  const _DayLabel(this.label);

  final String label;

  @override
  Widget build(BuildContext context) => Text(
    label,
    style: TextStyle(color: _slate.withValues(alpha: 0.65), fontSize: 8),
  );
}

class _ProgressLegend extends StatelessWidget {
  const _ProgressLegend({required this.color, required this.label});

  final Color color;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 7,
          height: 7,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 4),
        Text(
          label,
          style: TextStyle(color: _slate.withValues(alpha: 0.78), fontSize: 9),
        ),
      ],
    );
  }
}

class _WeeklyLinesPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    const left = 18.0;
    const top = 7.0;
    const right = 2.0;
    const bottom = 5.0;
    final chart = Rect.fromLTRB(
      left,
      top,
      size.width - right,
      size.height - bottom,
    );
    final grid = Paint()
      ..color = const Color(0xFFEAF0F3)
      ..strokeWidth = 1;
    for (var row = 0; row <= 3; row++) {
      final y = chart.top + chart.height * row / 3;
      canvas.drawLine(Offset(chart.left, y), Offset(chart.right, y), grid);
    }
    final axisText = TextPainter(textDirection: TextDirection.ltr);
    for (var row = 0; row <= 3; row++) {
      axisText.text = TextSpan(
        text: '${3 - row}',
        style: const TextStyle(color: Color(0xFF64748B), fontSize: 8),
      );
      axisText.layout();
      axisText.paint(canvas, Offset(0, chart.top + chart.height * row / 3 - 4));
    }

    final series = <List<double>>[
      [0.28, 0.46, 0.60, 0.48, 0.51, 0.45, 0.55],
      [0.54, 0.66, 0.57, 0.69, 0.63, 0.73, 0.60],
      [0.78, 0.71, 0.80, 0.73, 0.79, 0.75, 0.83],
    ];
    for (var lineIndex = 0; lineIndex < series.length; lineIndex++) {
      final points = series[lineIndex]
          .asMap()
          .entries
          .map(
            (entry) => Offset(
              chart.left + chart.width * entry.key / 6,
              chart.top + chart.height * entry.value,
            ),
          )
          .toList();
      final path = Path()..moveTo(points.first.dx, points.first.dy);
      for (var index = 1; index < points.length; index++) {
        path.lineTo(points[index].dx, points[index].dy);
      }
      final paint = Paint()
        ..color = _lineColors[lineIndex]
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round;
      canvas.drawPath(path, paint);
      final dot = Paint()..color = _lineColors[lineIndex];
      for (final point in points) {
        canvas.drawCircle(point, 2.1, dot);
      }
    }
  }

  @override
  bool shouldRepaint(covariant _WeeklyLinesPainter oldDelegate) => false;
}

BoxDecoration _cardDecoration() => BoxDecoration(
  color: Colors.white,
  borderRadius: BorderRadius.circular(18),
  border: Border.all(color: const Color(0xFFEAF0F3)),
  boxShadow: const [
    BoxShadow(color: Color(0x080F172A), blurRadius: 12, offset: Offset(0, 3)),
  ],
);
