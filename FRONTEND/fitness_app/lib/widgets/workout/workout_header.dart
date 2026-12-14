import 'package:flutter/material.dart';
import 'package:fitness_app/models/user_profile.dart';
import 'package:fitness_app/widgets/profile/user_profile_avatar.dart';

class WorkoutHeader extends StatelessWidget {
  const WorkoutHeader({
    required this.onMenuTap,
    required this.onProfileTap,
    required this.streakDays,
    this.userProfile,
    super.key,
  });

  final VoidCallback onMenuTap;
  final VoidCallback onProfileTap;
  final int streakDays;
  final UserProfile? userProfile;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(8, 8, 14, 18),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFFDFF7F0), Color(0xFFEAF3FF)],
        ),
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(24)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              IconButton(
                tooltip: 'মেনু',
                onPressed: onMenuTap,
                icon: const Icon(Icons.menu_rounded, color: Color(0xFF0F172A)),
              ),
              const Icon(Icons.monitor_heart_rounded,
                  color: Color(0xFF00A896), size: 19),
              const SizedBox(width: 5),
              const Text('AI Fitness',
                  style: TextStyle(
                      color: Color(0xFF0F172A),
                      fontSize: 13,
                      fontWeight: FontWeight.w800)),
              const Spacer(),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 9, vertical: 6),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.local_fire_department_rounded,
                        color: Color(0xFFF5B544), size: 17),
                    const SizedBox(width: 3),
                    Text('$streakDays দিন',
                        style: const TextStyle(
                            color: Color(0xFF0F172A),
                            fontSize: 11,
                            fontWeight: FontWeight.w800)),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              UserProfileAvatar(
                fullName: userProfile?.fullName,
                photoUrl: userProfile?.photoUrl,
                onTap: onProfileTap,
                size: 40,
              ),
            ],
          ),
          const SizedBox(height: 10),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('চলুন ব্যায়াম করি! 💪',
                    style: TextStyle(
                        color: Color(0xFF0F172A),
                        fontSize: 24,
                        fontWeight: FontWeight.w900)),
                SizedBox(height: 4),
                Text(
                  'প্রতিদিন একটু একটু করে নিজেকে আরও শক্তিশালী করুন।',
                  style: TextStyle(
                      color: Color(0xFF475569),
                      fontSize: 13,
                      height: 1.4),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}