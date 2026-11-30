import 'package:flutter/material.dart';
import 'package:fitness_app/models/user_profile.dart';
import 'package:fitness_app/widgets/profile/user_profile_avatar.dart';

const Color _teal = Color(0xFF00A896);
const Color _slate = Color(0xFF0F172A);
const Color _background = Color(0xFFF2F6FB);

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({this.userProfile, super.key});

  final UserProfile? userProfile;

  @override
  Widget build(BuildContext context) {
    final profile = userProfile;
    return Scaffold(
      backgroundColor: _background,
      appBar: AppBar(
        title: const Text(
          'আমার প্রোফাইল',
          style: TextStyle(color: _slate, fontWeight: FontWeight.w800),
        ),
        backgroundColor: _background,
        foregroundColor: _slate,
        elevation: 0,
      ),
      body: SafeArea(
        top: false,
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                padding: const EdgeInsets.all(22),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [Color(0xFFE0F8F1), Color(0xFFE4F2FF)],
                  ),
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: const [
                    BoxShadow(
                      color: Color(0x140F172A),
                      blurRadius: 18,
                      offset: Offset(0, 6),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    UserProfileAvatar(
                      fullName: profile?.fullName,
                      photoUrl: profile?.photoUrl,
                      size: 88,
                    ),
                    const SizedBox(height: 12),
                    Text(
                      _value(profile?.fullName),
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: _slate,
                        fontSize: 20,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    if (_hasValue(profile?.email)) ...[
                      const SizedBox(height: 4),
                      Text(
                        profile!.email!,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: Color(0xFF475569),
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              if (profile?.isLocalPreview == true) ...[
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFF4D9),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: const Color(0xFFF5B544)),
                  ),
                  child: const Text(
                    'এটি শুধু এই সেশনের প্রিভিউ। কোনো অ্যাকাউন্ট তৈরি বা তথ্য সার্ভারে সংরক্ষণ করা হয়নি।',
                    style: TextStyle(color: _slate, fontSize: 12, height: 1.45),
                  ),
                ),
              ],
              const SizedBox(height: 18),
              _ProfileDetail(
                icon: Icons.person_outline_rounded,
                label: 'পূর্ণ নাম',
                value: _value(profile?.fullName),
                color: _teal,
                tint: const Color(0xFFDDF4EB),
              ),
              _ProfileDetail(
                icon: Icons.email_outlined,
                label: 'ইমেইল ঠিকানা',
                value: _value(profile?.email),
                color: const Color(0xFF6BA9F7),
                tint: const Color(0xFFE1EDFF),
              ),
              _ProfileDetail(
                icon: Icons.cake_outlined,
                label: 'বয়স',
                value: profile?.age == null
                    ? 'তথ্য দেওয়া হয়নি'
                    : '${profile!.age} বছর',
                color: const Color(0xFFA77BEA),
                tint: const Color(0xFFEEE4FF),
              ),
              _ProfileDetail(
                icon: Icons.track_changes_rounded,
                label: 'ফিটনেস লক্ষ্য',
                value: _value(profile?.fitnessGoal),
                color: const Color(0xFFF5B544),
                tint: const Color(0xFFFFF0D0),
              ),
            ],
          ),
        ),
      ),
    );
  }

  static bool _hasValue(String? value) => value?.trim().isNotEmpty ?? false;

  static String _value(String? value) =>
      _hasValue(value) ? value!.trim() : 'তথ্য দেওয়া হয়নি';
}

class _ProfileDetail extends StatelessWidget {
  const _ProfileDetail({
    required this.icon,
    required this.label,
    required this.value,
    required this.color,
    required this.tint,
  });

  final IconData icon;
  final String label;
  final String value;
  final Color color;
  final Color tint;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: const [
          BoxShadow(
            color: Color(0x100F172A),
            blurRadius: 14,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(color: tint, shape: BoxShape.circle),
            child: Icon(icon, color: color, size: 21),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: const TextStyle(
                    color: Color(0xFF64748B),
                    fontSize: 11,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  value,
                  style: const TextStyle(
                    color: _slate,
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
