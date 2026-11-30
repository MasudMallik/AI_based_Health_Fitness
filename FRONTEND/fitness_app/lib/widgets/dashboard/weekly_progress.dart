import 'package:flutter/material.dart';

const Color _slate = Color(0xFF0F172A);
const List<Color> _lineColors = [
  Color(0xFFF5B544),
  Color(0xFFF47791),
  Color(0xFF02C39A),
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
            child: TweenAnimationBuilder<double>(
              tween: Tween(begin: 0, end: 1),
              duration: const Duration(milliseconds: 1450),
              curve: Curves.easeOutCubic,
              builder: (context, progress, child) =>
                  CustomPaint(painter: _WeeklyLinesPainter(progress: progress)),
            ),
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
              _ProgressLegend(color: Color(0xFFF5B544), label: 'ক্যালোরি'),
              _ProgressLegend(color: Color(0xFFF47791), label: 'প্রোটিন'),
              _ProgressLegend(color: Color(0xFF02C39A), label: 'ওজন'),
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
    style: TextStyle(color: _slate.withValues(alpha: 0.65), fontSize: 9),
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
          style: TextStyle(color: _slate.withValues(alpha: 0.78), fontSize: 10),
        ),
      ],
    );
  }
}

class _WeeklyLinesPainter extends CustomPainter {
  const _WeeklyLinesPainter({required this.progress});

  final double progress;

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
              chart.bottom +
                  (chart.top + chart.height * entry.value - chart.bottom) *
                      progress,
            ),
          )
          .toList();
      final path = Path()..moveTo(points.first.dx, points.first.dy);
      for (var index = 1; index < points.length; index++) {
        final previous = points[index - 1];
        final current = points[index];
        final midpoint = (previous.dx + current.dx) / 2;
        path.cubicTo(
          midpoint,
          previous.dy,
          midpoint,
          current.dy,
          current.dx,
          current.dy,
        );
      }
      if (lineIndex == 0) {
        final area = Path()
          ..moveTo(points.first.dx, chart.bottom)
          ..lineTo(points.first.dx, points.first.dy)
          ..addPath(path, Offset.zero)
          ..lineTo(points.last.dx, chart.bottom)
          ..close();
        final fill = Paint()
          ..shader = LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              _lineColors.first.withValues(alpha: 0.18),
              _lineColors.first.withValues(alpha: 0.01),
            ],
          ).createShader(chart);
        canvas.drawPath(area, fill);
      }
      final paint = Paint()
        ..color = _lineColors[lineIndex]
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round;
      canvas.drawPath(path, paint);
      final dot = Paint()..color = _lineColors[lineIndex];
      for (var index = 0; index < points.length; index++) {
        final point = points[index];
        canvas.drawCircle(point, index == points.length - 1 ? 3 : 1.8, dot);
        if (index == points.length - 1) {
          canvas.drawCircle(
            point,
            4.5,
            Paint()
              ..color = Colors.white
              ..style = PaintingStyle.stroke
              ..strokeWidth = 1.4,
          );
        }
      }
    }
  }

  @override
  bool shouldRepaint(covariant _WeeklyLinesPainter oldDelegate) =>
      oldDelegate.progress != progress;
}

BoxDecoration _cardDecoration() => BoxDecoration(
  color: const Color(0xFFF1F7FF),
  borderRadius: BorderRadius.circular(21),
  border: Border.all(color: const Color(0xFFD1E2F8)),
  boxShadow: const [
    BoxShadow(color: Color(0x0F6BA9F7), blurRadius: 18, offset: Offset(0, 5)),
  ],
);
