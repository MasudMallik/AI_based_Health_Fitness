import 'package:flutter/material.dart';
import 'package:fitness_app/screens/profile_screen.dart';
import 'package:fitness_app/screens/scanner/scanner_camera_screen.dart';
import 'package:fitness_app/screens/scanner/manual_food_entry_screen.dart';
import 'package:fitness_app/screens/scanner/scanner_photo_preview_screen.dart';
import 'package:fitness_app/widgets/dashboard/bottom_navigation.dart';
import 'package:fitness_app/widgets/profile/user_profile_avatar.dart';
import 'package:image_picker/image_picker.dart';

const Color _background = Color(0xFF071816);
const Color _surface = Color(0xFF102522);
const Color _teal = Color(0xFF00A896);
const Color _emerald = Color(0xFF02C39A);
const Color _textPrimary = Color(0xFFF2FBF8);
const Color _textMuted = Color(0xFFA3B9B3);

class ScannerHomeScreen extends StatelessWidget {
  const ScannerHomeScreen({super.key});

  static const String cameraRoute = '/scanner/camera';
  static const String galleryRoute = '/scanner/photo-preview';
  static const String manualEntryRoute = '/scanner/manual-entry';

  Future<void> _pickImageFromGallery(BuildContext context) async {
    XFile? selectedImage;
    try {
      selectedImage = await ImagePicker().pickImage(
        source: ImageSource.gallery,
      );
    } on Exception {
      if (!context.mounted) {
        return;
      }
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          const SnackBar(
            content: Text(
              'গ্যালারি থেকে ছবি নির্বাচন করা যায়নি। আবার চেষ্টা করুন।',
            ),
          ),
        );
      return;
    }

    if (selectedImage == null || !context.mounted) {
      return;
    }

    await Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => ScannerPhotoPreviewScreen(image: selectedImage),
      ),
    );
  }

  void _onNavigationSelected(BuildContext context, int index) {
    if (index == 0) {
      Navigator.of(context).maybePop();
    } else if (index != 3) {
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          const SnackBar(content: Text('এই বিভাগটি শীঘ্রই আসছে।')),
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(18, 8, 18, 28),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 560),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _ScannerHeader(
                    onProfileTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => const ProfileScreen(),
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 32),
                  const Text(
                    'AI ফুড স্ক্যানার',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: _textPrimary,
                      fontSize: 29,
                      fontWeight: FontWeight.w800,
                      height: 1.25,
                      letterSpacing: -0.5,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'আপনার খাবারের ছবি তুলুন, পুষ্টিগুণ জানুন!',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: _textMuted,
                      fontSize: 14,
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 26),
                  const _ScannerHero(),
                  const SizedBox(height: 26),
                  const Text(
                    'শুরু করুন',
                    style: TextStyle(
                      color: _textPrimary,
                      fontSize: 17,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 13),
                  _ScannerActionCard(
                    icon: Icons.camera_alt_rounded,
                    title: 'ক্যামেরা খুলুন',
                    description: 'এখনই খাবারের ছবি তুলুন',
                    gradient: const [Color(0xFF00A896), Color(0xFF02C39A)],
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => const ScannerCameraScreen(),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  _ScannerActionCard(
                    icon: Icons.photo_library_rounded,
                    title: 'গ্যালারি থেকে ছবি বেছে নিন',
                    description: 'আপনার সংরক্ষিত ছবি ব্যবহার করুন',
                    gradient: const [Color(0xFF147D72), Color(0xFF00A896)],
                    onTap: () => _pickImageFromGallery(context),
                  ),
                  const SizedBox(height: 12),
                  _ScannerActionCard(
                    icon: Icons.edit_note_rounded,
                    title: 'নিজে খাবার যোগ করুন',
                    description: 'খাবারের তথ্য হাতে লিখুন',
                    gradient: const [Color(0xFF176B60), Color(0xFF168F77)],
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => const ManualFoodEntryScreen(),
                      ),
                    ),
                  ),
                  const SizedBox(height: 18),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 13,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFF0D211E),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: _emerald.withValues(alpha: 0.18),
                      ),
                    ),
                    child: const Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(
                          Icons.info_outline_rounded,
                          color: _emerald,
                          size: 19,
                        ),
                        SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            'পুষ্টিগুণের তথ্য আনুমানিক। খাবারের ধরন ও পরিমাণ অনুযায়ী প্রকৃত মান ভিন্ন হতে পারে।',
                            style: TextStyle(
                              color: _textMuted,
                              fontSize: 11,
                              height: 1.55,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
      bottomNavigationBar: SafeArea(
        top: false,
        child: DashboardBottomNavigation(
          selectedIndex: 3,
          onItemSelected: (index) => _onNavigationSelected(context, index),
        ),
      ),
    );
  }
}

class _ScannerHeader extends StatelessWidget {
  const _ScannerHeader({required this.onProfileTap});

  final VoidCallback onProfileTap;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 38,
          height: 38,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(13),
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [_teal, _emerald],
            ),
            boxShadow: [
              BoxShadow(
                color: _teal.withValues(alpha: 0.23),
                blurRadius: 16,
                offset: const Offset(0, 5),
              ),
            ],
          ),
          child: const Icon(
            Icons.monitor_heart_rounded,
            color: Colors.white,
            size: 21,
          ),
        ),
        const SizedBox(width: 10),
        const Text(
          'AI Fitness',
          style: TextStyle(
            color: _textPrimary,
            fontSize: 15,
            fontWeight: FontWeight.w800,
            letterSpacing: 0.1,
          ),
        ),
        const Spacer(),
        UserProfileAvatar(onTap: onProfileTap, size: 40),
      ],
    );
  }
}

class _ScannerHero extends StatelessWidget {
  const _ScannerHero();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 204,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(26),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF153C35), Color(0xFF102923), Color(0xFF0D211E)],
        ),
        border: Border.all(color: _emerald.withValues(alpha: 0.22)),
        boxShadow: const [
          BoxShadow(
            color: Color(0x40000000),
            blurRadius: 25,
            offset: Offset(0, 12),
          ),
        ],
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Positioned(
            right: -34,
            top: -68,
            child: _glowCircle(190, _emerald.withValues(alpha: 0.12)),
          ),
          Positioned(
            left: -54,
            bottom: -96,
            child: _glowCircle(190, _teal.withValues(alpha: 0.11)),
          ),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 76,
                height: 76,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white.withValues(alpha: 0.07),
                  border: Border.all(
                    color: _emerald.withValues(alpha: 0.48),
                    width: 1.3,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: _emerald.withValues(alpha: 0.2),
                      blurRadius: 22,
                    ),
                  ],
                ),
                child: const Icon(
                  Icons.document_scanner_rounded,
                  color: _emerald,
                  size: 35,
                ),
              ),
              const SizedBox(height: 14),
              const Text(
                'আপনার খাবার, আপনার যত্ন',
                style: TextStyle(
                  color: _textPrimary,
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 5),
              const Text(
                'ছবি বা খাবারের নাম দিয়ে শুরু করুন',
                style: TextStyle(color: _textMuted, fontSize: 11),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _glowCircle(double size, Color color) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(shape: BoxShape.circle, color: color),
    );
  }
}

class _ScannerActionCard extends StatelessWidget {
  const _ScannerActionCard({
    required this.icon,
    required this.title,
    required this.description,
    required this.gradient,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String description;
  final List<Color> gradient;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: _surface,
      borderRadius: BorderRadius.circular(19),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(19),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(19),
            border: Border.all(color: Colors.white.withValues(alpha: 0.055)),
            boxShadow: const [
              BoxShadow(
                color: Color(0x24000000),
                blurRadius: 15,
                offset: Offset(0, 5),
              ),
            ],
          ),
          child: Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15),
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: gradient,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: gradient.first.withValues(alpha: 0.25),
                      blurRadius: 13,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Icon(icon, color: Colors.white, size: 23),
              ),
              const SizedBox(width: 13),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        color: _textPrimary,
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      description,
                      style: const TextStyle(
                        color: _textMuted,
                        fontSize: 10,
                        height: 1.35,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              const Icon(
                Icons.arrow_forward_ios_rounded,
                color: _emerald,
                size: 15,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
