import 'package:flutter/material.dart';

const Color _slate = Color(0xFF0F172A);

class ActivityCards extends StatefulWidget {
  const ActivityCards({required this.onTap, this.stacked = false, super.key});

  final ValueChanged<String> onTap;
  final bool stacked;

  @override
  State<ActivityCards> createState() => _ActivityCardsState();
}

class _ActivityCardsState extends State<ActivityCards>
    with SingleTickerProviderStateMixin {
  late final AnimationController _staggerController;

  static const _items = [
    (
      icon: Icons.directions_walk_rounded,
      title: 'আজকের পদক্ষেপ',
      value: '৬,৪২০',
      goal: 'লক্ষ্য ১০,০০০',
      progress: 0.64,
      color: Color(0xFF6BA9F7),
      tint: Color(0xFFE1EDFF),
    ),
    (
      icon: Icons.fitness_center_rounded,
      title: 'আজকের ওয়ার্কআউট',
      value: '৩৫ মিনিট',
      goal: 'লক্ষ্য ৪৫ মিনিট',
      progress: 0.78,
      color: Color(0xFFF47791),
      tint: Color(0xFFFFE4EA),
    ),
    (
      icon: Icons.nightlight_round,
      title: 'সাপ্তাহিক গড় ঘুম',
      value: '৭.১ ঘণ্টা',
      goal: 'লক্ষ্য ৮ ঘণ্টা',
      progress: 0.89,
      color: Color(0xFFA77BEA),
      tint: Color(0xFFEEE4FF),
    ),
  ];

  @override
  void initState() {
    super.initState();
    _staggerController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 950),
    )..forward();
  }

  @override
  void dispose() {
    _staggerController.dispose();
    super.dispose();
  }

  Widget _animatedCard(int index, {required bool horizontal}) {
    final item = _items[index];
    final animation = CurvedAnimation(
      parent: _staggerController,
      curve: Interval(
        index * 0.17,
        0.58 + index * 0.14,
        curve: Curves.easeOutCubic,
      ),
    );
    return FadeTransition(
      opacity: animation,
      child: SlideTransition(
        position: Tween<Offset>(
          begin: const Offset(0, 0.12),
          end: Offset.zero,
        ).animate(animation),
        child: _ActivityCard(
          icon: item.icon,
          title: item.title,
          value: item.value,
          goal: item.goal,
          progress: item.progress,
          color: item.color,
          tint: item.tint,
          horizontal: horizontal,
          onTap: () => widget.onTap(item.title),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (widget.stacked || constraints.maxWidth >= 430) {
          return Column(
            children: [
              for (var index = 0; index < _items.length; index++) ...[
                _animatedCard(index, horizontal: true),
                if (index != _items.length - 1) const SizedBox(height: 9),
              ],
            ],
          );
        }
        return Row(
          children: [
            for (var index = 0; index < _items.length; index++) ...[
              if (index > 0) const SizedBox(width: 8),
              Expanded(child: _animatedCard(index, horizontal: false)),
            ],
          ],
        );
      },
    );
  }
}

class _ActivityCard extends StatelessWidget {
  const _ActivityCard({
    required this.icon,
    required this.title,
    required this.value,
    required this.goal,
    required this.progress,
    required this.color,
    required this.tint,
    required this.horizontal,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String value;
  final String goal;
  final double progress;
  final Color color;
  final Color tint;
  final bool horizontal;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: tint,
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(18),
        child: Padding(
          padding: EdgeInsets.all(horizontal ? 10 : 9),
          child: horizontal ? _horizontalContent() : _compactContent(),
        ),
      ),
    );
  }

  Widget _horizontalContent() {
    return Row(
      children: [
        _iconBadge(38),
        const SizedBox(width: 9),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: _slate.withValues(alpha: 0.72),
                  fontSize: 11,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                value,
                maxLines: 1,
                style: const TextStyle(
                  color: _slate,
                  fontSize: 17,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                goal,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: _slate.withValues(alpha: 0.64),
                  fontSize: 10,
                ),
              ),
              const SizedBox(height: 5),
              _progressBar(),
            ],
          ),
        ),
      ],
    );
  }

  Widget _compactContent() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _iconBadge(34),
        const SizedBox(height: 7),
        Text(
          title,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            color: _slate.withValues(alpha: 0.76),
            fontSize: 10,
            height: 1.25,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 3),
        FittedBox(
          fit: BoxFit.scaleDown,
          alignment: Alignment.centerLeft,
          child: Text(
            value,
            style: const TextStyle(
              color: _slate,
              fontSize: 15,
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
        const SizedBox(height: 2),
        Text(
          goal,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(color: _slate.withValues(alpha: 0.66), fontSize: 9),
        ),
        const SizedBox(height: 7),
        _progressBar(),
      ],
    );
  }

  Widget _iconBadge(double size) => Container(
    width: size,
    height: size,
    decoration: BoxDecoration(
      color: color.withValues(alpha: 0.16),
      shape: BoxShape.circle,
    ),
    child: Icon(icon, color: color, size: size * 0.55),
  );

  Widget _progressBar() {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: progress),
      duration: const Duration(milliseconds: 900),
      curve: Curves.easeOutCubic,
      builder: (context, value, child) => ClipRRect(
        borderRadius: BorderRadius.circular(8),
        child: LinearProgressIndicator(
          value: value,
          minHeight: 5,
          backgroundColor: Colors.white.withValues(alpha: 0.8),
          valueColor: AlwaysStoppedAnimation<Color>(color),
        ),
      ),
    );
  }
}
