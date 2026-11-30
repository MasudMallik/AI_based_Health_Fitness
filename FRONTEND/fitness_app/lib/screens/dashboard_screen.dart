import 'package:flutter/material.dart';
import 'package:fitness_app/widgets/dashboard/activity_cards.dart';
import 'package:fitness_app/widgets/dashboard/ai_companion_card.dart';
import 'package:fitness_app/widgets/dashboard/bottom_navigation.dart';
import 'package:fitness_app/widgets/dashboard/macro_chart.dart';
import 'package:fitness_app/widgets/dashboard/meals_section.dart';
import 'package:fitness_app/widgets/dashboard/nutrition_card.dart';
import 'package:fitness_app/widgets/dashboard/profile_summary.dart';
import 'package:fitness_app/widgets/dashboard/weekly_progress.dart';
import 'package:fitness_app/widgets/dashboard/welcome_header.dart';

const Color _background = Color(0xFFF8FAFC);

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _selectedTab = 0;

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
                        WelcomeHeader(
                          onMenuTap: () => _showMessage('মেনু শীঘ্রই আসছে।'),
                          onNotificationsTap: () =>
                              _showMessage('নতুন কোনো বিজ্ঞপ্তি নেই।'),
                          onProfileTap: () => _showMessage('প্রোফাইল খুলছে।'),
                        ),
                        Padding(
                          padding: const EdgeInsets.fromLTRB(14, 14, 14, 0),
                          child: LayoutBuilder(
                            builder: (context, constraints) {
                              if (constraints.maxWidth >= 1000) {
                                return Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Expanded(
                                      flex: 7,
                                      child: NutritionCard(),
                                    ),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      flex: 3,
                                      child: ActivityCards(
                                        onTap: (label) =>
                                            _showMessage('$label-এর বিস্তারিত'),
                                      ),
                                    ),
                                  ],
                                );
                              }
                              return Column(
                                children: [
                                  const NutritionCard(),
                                  const SizedBox(height: 10),
                                  ActivityCards(
                                    onTap: (label) =>
                                        _showMessage('$label-এর বিস্তারিত'),
                                  ),
                                ],
                              );
                            },
                          ),
                        ),
                        const Padding(
                          padding: EdgeInsets.fromLTRB(14, 12, 14, 0),
                          child: ProfileSummary(),
                        ),
                        Padding(
                          padding: const EdgeInsets.fromLTRB(14, 12, 14, 0),
                          child: LayoutBuilder(
                            builder: (context, constraints) {
                              if (constraints.maxWidth >= 760) {
                                return Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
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
                                  SizedBox(height: 12),
                                  MacroChart(),
                                  SizedBox(height: 12),
                                  WeeklyProgress(),
                                ],
                              );
                            },
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.fromLTRB(14, 12, 14, 0),
                          child: AiCompanionCard(
                            onTap: () => _showMessage(
                              'AI Companion শীঘ্রই আপনার সঙ্গে কথা বলবে।',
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
            if (index != 0) {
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
