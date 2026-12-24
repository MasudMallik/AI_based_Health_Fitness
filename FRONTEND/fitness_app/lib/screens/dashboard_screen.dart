import 'package:flutter/material.dart';
import 'package:fitness_app/models/user_profile.dart';
import 'package:fitness_app/screens/profile_screen.dart';
import 'package:fitness_app/screens/scanner/scanner_home_screen.dart';
import 'package:fitness_app/widgets/dashboard/activity_cards.dart';
import 'package:fitness_app/widgets/dashboard/ai_companion_card.dart';
import 'package:fitness_app/widgets/dashboard/bottom_navigation.dart';
import 'package:fitness_app/widgets/dashboard/macro_chart.dart';
import 'package:fitness_app/widgets/dashboard/meals_section.dart';
import 'package:fitness_app/widgets/dashboard/nutrition_card.dart';
import 'package:fitness_app/widgets/dashboard/profile_summary.dart';
import 'package:fitness_app/widgets/dashboard/weekly_progress.dart';
import 'package:fitness_app/widgets/dashboard/welcome_header.dart';
import 'package:fitness_app/screens/workout/workout_home_screen.dart';

const Color _background = Color(0xFFF2F6FB);

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({this.userProfile, super.key});

  final UserProfile? userProfile;

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen>
    with SingleTickerProviderStateMixin {
  int _selectedTab = 0;
  late final AnimationController _entranceController;
  late final List<CurvedAnimation> _sectionAnimations;

  @override
  void initState() {
    super.initState();
    _entranceController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1150),
    );
    _sectionAnimations = List<CurvedAnimation>.generate(5, (index) {
      final start = index * 0.13;
      final end = (start + 0.46).clamp(0.0, 1.0).toDouble();
      return CurvedAnimation(
        parent: _entranceController,
        curve: Interval(start, end, curve: Curves.easeOutCubic),
      );
    });
    _entranceController.forward();
  }

  @override
  void dispose() {
    for (final animation in _sectionAnimations) {
      animation.dispose();
    }
    _entranceController.dispose();
    super.dispose();
  }

  Widget _enterSection(int index, Widget child) {
    final animation = _sectionAnimations[index];
    return FadeTransition(
      opacity: animation,
      child: SlideTransition(
        position: Tween<Offset>(
          begin: const Offset(0, 0.045),
          end: Offset.zero,
        ).animate(animation),
        child: child,
      ),
    );
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _background,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.only(bottom: 16),
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 1120),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        _enterSection(
                          0,
                          WelcomeHeader(
                            onMenuTap: () => _showMessage('মেনু শীঘ্রই আসছে।'),
                            onProfileTap: () {
                              Navigator.of(context).push(
                                MaterialPageRoute<void>(
                                  builder: (_) => ProfileScreen(
                                    userProfile: widget.userProfile,
                                  ),
                                ),
                              );
                            },
                            userName: widget.userProfile?.fullName,
                            profilePhotoUrl: widget.userProfile?.photoUrl,
                          ),
                        ),
                        _enterSection(
                          1,
                          Padding(
                            padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
                            child: LayoutBuilder(
                              builder: (context, constraints) {
                                if (constraints.maxWidth >= 620) {
                                  return Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      const Expanded(
                                        flex: 7,
                                        child: NutritionCard(),
                                      ),
                                      const SizedBox(width: 12),
                                      Expanded(
                                        flex: 3,
                                        child: ActivityCards(
                                          stacked: true,
                                          onTap: (label) => _showMessage(
                                            '$label-এর বিস্তারিত',
                                          ),
                                        ),
                                      ),
                                    ],
                                  );
                                }
                                return Column(
                                  children: [
                                    const NutritionCard(),
                                    const SizedBox(height: 12),
                                    ActivityCards(
                                      onTap: (label) =>
                                          _showMessage('$label-এর বিস্তারিত'),
                                    ),
                                  ],
                                );
                              },
                            ),
                          ),
                        ),
                        _enterSection(
                          2,
                          const Padding(
                            padding: EdgeInsets.fromLTRB(16, 14, 16, 0),
                            child: ProfileSummary(),
                          ),
                        ),
                        _enterSection(
                          3,
                          Padding(
                            padding: const EdgeInsets.fromLTRB(16, 14, 16, 0),
                            child: LayoutBuilder(
                              builder: (context, constraints) {
                                if (constraints.maxWidth >= 680) {
                                  return Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Expanded(
                                        flex: 11,
                                        child: MealsSection(
                                          onNotice: _showMessage,
                                        ),
                                      ),
                                      const SizedBox(width: 12),
                                      const Expanded(
                                        flex: 10,
                                        child: Column(
                                          children: [
                                            MacroChart(),
                                            SizedBox(height: 12),
                                            WeeklyProgress(),
                                          ],
                                        ),
                                      ),
                                    ],
                                  );
                                }
                                return Column(
                                  children: [
                                    MealsSection(onNotice: _showMessage),
                                    const SizedBox(height: 12),
                                    const MacroChart(),
                                    const SizedBox(height: 12),
                                    const WeeklyProgress(),
                                  ],
                                );
                              },
                            ),
                          ),
                        ),
                        _enterSection(
                          4,
                          Padding(
                            padding: const EdgeInsets.fromLTRB(16, 14, 16, 0),
                            child: AiCompanionCard(
                              onTap: () => _showMessage(
                                'AI Companion শীঘ্রই আপনার সঙ্গে কথা বলবে।',
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        top: false,
        child: DashboardBottomNavigation(
          selectedIndex: _selectedTab,
          onItemSelected: (index) {
            setState(() => _selectedTab = index);
            if (index == 3) {
              Navigator.of(context)
                  .push(
                    MaterialPageRoute<void>(
                      builder: (_) => const ScannerHomeScreen(),
                    ),
                  )
                  .then((_) {
                    if (mounted) setState(() => _selectedTab = 0);
                  });
            } else if (index == 4) {
              Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => WorkoutHomeScreen(
                    userProfile: widget.userProfile,
                  ),
                ),
              ).then((_) {
                if (mounted) setState(() => _selectedTab = 0);
              });
            } else if (index != 0) {
              _showMessage(
                '${DashboardBottomNavigation.labels[index]} বিভাগটি শীঘ্রই আসছে।',
              );
            }
          },
        ),
      ),
    );
  }
}
