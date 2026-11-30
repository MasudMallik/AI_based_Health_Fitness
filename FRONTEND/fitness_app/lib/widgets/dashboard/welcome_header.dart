import 'package:flutter/material.dart';

const Color _teal = Color(0xFF00A896);
const Color _emerald = Color(0xFF02C39A);
const Color _slate = Color(0xFF0F172A);

class WelcomeHeader extends StatelessWidget {
  const WelcomeHeader({
    required this.onMenuTap,
    required this.onNotificationsTap,
    required this.onProfileTap,
    super.key,
  });

  final VoidCallback onMenuTap;
  final VoidCallback onNotificationsTap;
  final VoidCallback onProfileTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 190,
      clipBehavior: Clip.antiAlias,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFFE9FBF7), Color(0xFFF0FDF4), Color(0xFFE8F7F5)],
        ),
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(24)),
      ),
      child: Stack(
        children: [
          Positioned(
            right: -24,
            top: 24,
            child: Container(
              width: 140,
              height: 140,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: Color(0x26FFFFFF),
              ),
            ),
          ),
          Positioned(
            left: -40,
            bottom: -68,
            child: Container(
              width: 150,
              height: 150,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: Color(0x2602C39A),
              ),
            ),
          ),
          Positioned(
            top: 5,
            left: 8,
            child: IconButton(
              tooltip: 'মেনু',
              onPressed: onMenuTap,
              icon: const Icon(Icons.menu_rounded),
              color: _slate,
            ),
          ),
          Positioned(
            top: 7,
            right: 12,
            child: Row(
              children: [
                _HeaderAction(
                  icon: Icons.notifications_none_rounded,
                  tooltip: 'বিজ্ঞপ্তি',
                  onPressed: onNotificationsTap,
                  hasNotice: true,
                ),
                const SizedBox(width: 8),
                _HeaderAction(
                  icon: Icons.person_outline_rounded,
                  tooltip: 'প্রোফাইল',
                  onPressed: onProfileTap,
                ),
              ],
            ),
          ),
          Positioned(
            left: 17,
            top: 66,
            width: MediaQuery.sizeOf(context).width < 360
                ? 158
                : MediaQuery.sizeOf(context).width < 400
                ? 174
                : 205,
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'স্বাগতম, শ্লোক!',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: _slate,
                    fontSize: 22,
                    fontWeight: FontWeight.w800,
                    height: 1.3,
                  ),
                ),
                SizedBox(height: 5),
                Text(
                  'আজকের লক্ষ্য পূরণে এগিয়ে চলুন',
                  style: TextStyle(
                    color: Color(0xFF475569),
                    fontSize: 12,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
          const Positioned(
            right: 13,
            bottom: 0,
            child: _CompanionIllustration(size: 91),
          ),
          Positioned(
            right: 14,
            bottom: 50,
            width: MediaQuery.sizeOf(context).width < 360
                ? 125
                : MediaQuery.sizeOf(context).width < 400
                ? 148
                : 156,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
                boxShadow: const [
                  BoxShadow(
                    color: Color(0x160F172A),
                    blurRadius: 12,
                    offset: Offset(0, 4),
                  ),
                ],
              ),
              child: const Text(
                'আজ তোমার প্রোটিন ৩২ গ্রাম কম আছে। রাতে কী খেতে চাও?',
                style: TextStyle(
                  color: _slate,
                  fontSize: 10,
                  height: 1.35,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _HeaderAction extends StatelessWidget {
  const _HeaderAction({
    required this.icon,
    required this.tooltip,
    required this.onPressed,
    this.hasNotice = false,
  });

  final IconData icon;
  final String tooltip;
  final VoidCallback onPressed;
  final bool hasNotice;

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Material(
          color: Colors.white.withValues(alpha: 0.88),
          shape: const CircleBorder(),
          child: IconButton(
            tooltip: tooltip,
            onPressed: onPressed,
            icon: Icon(icon, size: 21),
            color: _slate,
            constraints: const BoxConstraints.tightFor(width: 38, height: 38),
            padding: EdgeInsets.zero,
          ),
        ),
        if (hasNotice)
          Positioned(
            right: 7,
            top: 7,
            child: Container(
              width: 7,
              height: 7,
              decoration: const BoxDecoration(
                color: _emerald,
                shape: BoxShape.circle,
              ),
            ),
          ),
      ],
    );
  }
}

class _CompanionIllustration extends StatelessWidget {
  const _CompanionIllustration({required this.size});

  final double size;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size + 22,
      child: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          Container(
            width: size * 0.82,
            height: size * 0.51,
            decoration: const BoxDecoration(
              color: _teal,
              borderRadius: BorderRadius.vertical(
                top: Radius.circular(42),
                bottom: Radius.circular(8),
              ),
            ),
          ),
          Positioned(
            top: 1,
            child: Container(
              width: size * 0.64,
              height: size * 0.70,
              decoration: const BoxDecoration(
                color: Color(0xFF172033),
                borderRadius: BorderRadius.vertical(
                  top: Radius.circular(36),
                  bottom: Radius.circular(24),
                ),
              ),
            ),
          ),
          Positioned(
            top: 8,
            child: Container(
              width: size * 0.52,
              height: size * 0.60,
              decoration: BoxDecoration(
                color: const Color(0xFFFFD8BE),
                borderRadius: BorderRadius.circular(28),
              ),
              child: const CustomPaint(painter: _FacePainter()),
            ),
          ),
          Positioned(top: size * 0.28, left: size * 0.08, child: _ear()),
          Positioned(top: size * 0.28, right: size * 0.08, child: _ear()),
          Positioned(
            bottom: 3,
            right: size * 0.05,
            child: Container(
              width: 23,
              height: 23,
              decoration: const BoxDecoration(
                color: _emerald,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.auto_awesome_rounded,
                size: 14,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _ear() => Container(
    width: 10,
    height: 15,
    decoration: BoxDecoration(
      color: const Color(0xFFFFD8BE),
      borderRadius: BorderRadius.circular(8),
    ),
  );
}

class _FacePainter extends CustomPainter {
  const _FacePainter();

  @override
  void paint(Canvas canvas, Size size) {
    final eye = Paint()..color = const Color(0xFF0F172A);
    final blush = Paint()..color = const Color(0x55F28B82);
    canvas.drawCircle(Offset(size.width * 0.34, size.height * 0.46), 1.8, eye);
    canvas.drawCircle(Offset(size.width * 0.66, size.height * 0.46), 1.8, eye);
    canvas.drawCircle(Offset(size.width * 0.22, size.height * 0.60), 3, blush);
    canvas.drawCircle(Offset(size.width * 0.78, size.height * 0.60), 3, blush);
    final smile = Paint()
      ..color = const Color(0xFFB44B48)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5
      ..strokeCap = StrokeCap.round;
    final path = Path()
      ..moveTo(size.width * 0.40, size.height * 0.64)
      ..quadraticBezierTo(
        size.width * 0.50,
        size.height * 0.74,
        size.width * 0.60,
        size.height * 0.64,
      );
    canvas.drawPath(path, smile);
  }

  @override
  bool shouldRepaint(covariant _FacePainter oldDelegate) => false;
}
