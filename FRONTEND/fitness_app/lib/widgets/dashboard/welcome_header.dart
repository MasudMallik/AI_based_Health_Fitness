import 'dart:math' as math;

import 'package:flutter/material.dart';

const Color _teal = Color(0xFF00A896);
const Color _emerald = Color(0xFF02C39A);
const Color _slate = Color(0xFF0F172A);
const String _coachGifAsset = 'assets/animations/fitness_coach.gif';

class WelcomeGreeting extends StatelessWidget {
  const WelcomeGreeting({
    this.name,
    this.subtitle = 'আজকের লক্ষ্য পূরণে এগিয়ে চলুন।',
    super.key,
  });

  final String? name;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    final trimmedName = name?.trim();
    final greeting = trimmedName == null || trimmedName.isEmpty
        ? 'স্বাগতম!'
        : 'স্বাগতম, $trimmedName!';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Flexible(
              child: Text(
                greeting,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: _slate,
                  fontSize: 23,
                  fontWeight: FontWeight.w800,
                  height: 1.3,
                ),
              ),
            ),
            const SizedBox(width: 6),
            const Icon(
              Icons.wb_sunny_rounded,
              color: Color(0xFFF5B544),
              size: 20,
            ),
          ],
        ),
        const SizedBox(height: 5),
        Text(
          subtitle,
          style: const TextStyle(
            color: Color(0xFF475569),
            fontSize: 12,
            height: 1.4,
          ),
        ),
      ],
    );
  }
}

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
    final screenWidth = MediaQuery.sizeOf(context).width;
    final companionSize = math
        .min(180.0, math.max(112.0, screenWidth * 0.23))
        .toDouble();
    return Container(
      height: 224,
      clipBehavior: Clip.antiAlias,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFFD7ECFF), Color(0xFFE4F6FF), Color(0xFFDCF5E7)],
        ),
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(24)),
      ),
      child: Stack(
        children: [
          Positioned(
            right: -35,
            top: 25,
            child: Container(
              width: 140,
              height: 140,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: Color(0x55FFFFFF),
              ),
            ),
          ),
          Positioned(
            left: -40,
            bottom: -75,
            child: Container(
              width: 150,
              height: 150,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: Color(0x3302C39A),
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
          const Positioned(
            top: 14,
            left: 54,
            child: Row(
              children: [
                Icon(Icons.monitor_heart_rounded, color: _teal, size: 18),
                SizedBox(width: 5),
                Text(
                  'AI Fitness',
                  style: TextStyle(
                    color: _slate,
                    fontSize: 12,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 0.1,
                  ),
                ),
              ],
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
            left: 18,
            top: 70,
            width: MediaQuery.sizeOf(context).width < 360
                ? 166
                : MediaQuery.sizeOf(context).width < 400
                ? 184
                : 224,
            child: const WelcomeGreeting(),
          ),
          Positioned(
            right: 4,
            bottom: 0,
            child: _FitnessCoachAnimation(size: companionSize),
          ),
          Positioned(
            right: companionSize + 12,
            bottom: 12,
            width: screenWidth < 360
                ? 128
                : screenWidth < 400
                ? 145
                : screenWidth < 600
                ? 156
                : 195,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 9),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.98),
                borderRadius: BorderRadius.circular(17),
                border: Border.all(color: const Color(0xFFBDE6F4)),
                boxShadow: const [
                  BoxShadow(
                    color: Color(0x160F172A),
                    blurRadius: 12,
                    offset: Offset(0, 4),
                  ),
                ],
              ),
              child: const Text(
                'আজ তোমার প্রোটিন ৩২ গ্রাম কম। রাতে কী খেতে চাও?',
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
          color: const Color(0xFFEAF4FF),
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

class _FitnessCoachAnimation extends StatelessWidget {
  const _FitnessCoachAnimation({required this.size});

  final double size;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size + 22,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Image.asset(
          _coachGifAsset,
          fit: BoxFit.contain,
          errorBuilder: (context, error, stackTrace) {
            debugPrint('Could not load the fitness coach GIF: $error');
            return _coachPlaceholder(size);
          },
        ),
      ),
    );
  }

  Widget _coachPlaceholder(double size) {
    final iconSize = size < 140 ? 42.0 : 58.0;
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFFE0F8F1), Color(0xFFE4F2FF)],
        ),
        border: Border.all(color: const Color(0xFFBCE6D9)),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: iconSize,
            height: iconSize,
            decoration: const BoxDecoration(
              color: _teal,
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.smart_toy_rounded,
              color: Colors.white,
              size: iconSize * 0.56,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'কোচের অ্যানিমেশন\nলোড করা যাচ্ছে না',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: _slate,
              fontSize: size < 140 ? 8 : 10,
              fontWeight: FontWeight.w700,
              height: 1.3,
            ),
          ),
        ],
      ),
    );
  }
}
