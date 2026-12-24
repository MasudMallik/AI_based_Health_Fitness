import 'dart:async';
import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:fitness_app/screens/landing_screen.dart';

// App colors
const Color kDeepSlate = Color(0xFF0F172A);
const Color kTeal = Color(0xFF00A896);
const Color kEmerald = Color(0xFF02C39A);

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  // Plays once: fade-in + gentle scale-up.
  late final AnimationController _introController;
  // Repeats forever: makes the glow softly "breathe".
  late final AnimationController _glowController;

  late final Animation<double> _fade;
  late final Animation<double> _scale;

  // Timer for the automatic navigation, and a guard against opening twice.
  Timer? _navigationTimer;
  bool _hasNavigated = false;

  @override
  void initState() {
    super.initState();

    _introController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    );
    _glowController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2200),
    );

    final curve = CurvedAnimation(
      parent: _introController,
      curve: Curves.easeOutCubic,
    );
    _fade = curve;
    _scale = Tween<double>(begin: 0.9, end: 1.0).animate(curve);

    _introController.forward();
    _glowController.repeat(reverse: true);

    // After about 2 seconds, go to the landing page.
    _navigationTimer = Timer(
      const Duration(seconds: 2),
      _goToLanding,
    );
  }

  void _goToLanding() {
    // Do nothing if this screen is gone or we already navigated.
    if (!mounted || _hasNavigated) return;
    _hasNavigated = true;

    Navigator.pushReplacement(
      context,
      PageRouteBuilder<void>(
        transitionDuration: const Duration(milliseconds: 700),
        pageBuilder: (context, animation, secondaryAnimation) =>
            const LandingScreen(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) =>
            FadeTransition(opacity: animation, child: child),
      ),
    );
  }

  @override
  void dispose() {
    _navigationTimer?.cancel();
    _introController.dispose();
    _glowController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);

    // Responsive sizes: scale with the screen but stay within sensible limits.
    final shortSide = math.min(size.width, size.height);
    final logoSize = (shortSide * 0.38).clamp(110.0, 200.0);
    final titleSize = (logoSize * 0.28).clamp(30.0, 52.0);

    return Scaffold(
      backgroundColor: kDeepSlate,
      body: Stack(
        children: [
          // Soft background glow behind the logo.
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: RadialGradient(
                  center: Alignment.center,
                  radius: 0.75,
                  colors: [
                    Color.fromRGBO(0, 168, 150, 0.16),
                    Color.fromRGBO(15, 23, 42, 0.0),
                  ],
                ),
              ),
            ),
          ),

          // Logo + name, centered.
          Center(
            child: FadeTransition(
              opacity: _fade,
              child: ScaleTransition(
                scale: _scale,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    AnimatedBuilder(
                      animation: _glowController,
                      builder: (context, child) {
                        return CustomPaint(
                          size: Size(logoSize, logoSize),
                          painter: HeartPulsePainter(
                            glow: _glowController.value,
                          ),
                        );
                      },
                    ),
                    SizedBox(height: logoSize * 0.22),
                    Text.rich(
                      TextSpan(
                        children: [
                          TextSpan(
                            text: 'AI',
                            style: TextStyle(color: kEmerald),
                          ),
                          TextSpan(
                            text: ' Fitness',
                            style: TextStyle(color: Colors.white),
                          ),
                        ],
                      ),
                      style: TextStyle(
                        fontSize: titleSize,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 1.5,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Draws a glowing heart outline with a heartbeat line inside it.
/// [glow] goes from 0.0 to 1.0 and controls how bright the glow is.
class HeartPulsePainter extends CustomPainter {
  final double glow;

  HeartPulsePainter({required this.glow});

  Path _heartPath(Size s) {
    final w = s.width;
    final h = s.height;
    return Path()
      ..moveTo(0.5 * w, 0.88 * h)
      ..cubicTo(0.18 * w, 0.64 * h, 0.04 * w, 0.42 * h, 0.10 * w, 0.26 * h)
      ..cubicTo(0.17 * w, 0.08 * h, 0.40 * w, 0.06 * h, 0.50 * w, 0.26 * h)
      ..cubicTo(0.60 * w, 0.06 * h, 0.83 * w, 0.08 * h, 0.90 * w, 0.26 * h)
      ..cubicTo(0.96 * w, 0.42 * h, 0.82 * w, 0.64 * h, 0.50 * w, 0.88 * h)
      ..close();
  }

  Path _pulsePath(Size s) {
    final w = s.width;
    final h = s.height;
    return Path()
      ..moveTo(0.16 * w, 0.48 * h)
      ..lineTo(0.35 * w, 0.48 * h)
      ..lineTo(0.42 * w, 0.38 * h)
      ..lineTo(0.50 * w, 0.66 * h)
      ..lineTo(0.58 * w, 0.28 * h)
      ..lineTo(0.65 * w, 0.48 * h)
      ..lineTo(0.84 * w, 0.48 * h);
  }

  @override
  void paint(Canvas canvas, Size size) {
    final heart = _heartPath(size);
    final pulse = _pulsePath(size);
    final strokeWidth = size.width * 0.045;

    // Teal -> emerald gradient used for the crisp lines.
    final gradient = const LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [kTeal, kEmerald],
    ).createShader(Offset.zero & size);

    // 1) Blurred glow layers (drawn first, underneath).
    final glowAlpha = 0.30 + 0.35 * glow;
    final glowPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth * 2.2
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..color = Color.fromRGBO(2, 195, 154, glowAlpha)
      ..maskFilter = MaskFilter.blur(BlurStyle.normal, size.width * 0.07);

    canvas.drawPath(heart, glowPaint);
    canvas.drawPath(pulse, glowPaint);

    // 2) Crisp lines on top.
    final linePaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..shader = gradient;

    canvas.drawPath(heart, linePaint);
    canvas.drawPath(pulse, linePaint);
  }

  @override
  bool shouldRepaint(covariant HeartPulsePainter oldDelegate) {
    return oldDelegate.glow != glow;
  }
}