import 'package:fitness_app/screens/dashboard_screen.dart';
import 'package:fitness_app/screens/profile_screen.dart';
import 'package:fitness_app/screens/signup_screen.dart';
import 'package:fitness_app/widgets/dashboard/bottom_navigation.dart';
import 'package:fitness_app/widgets/user_profile_avatar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('signup details reach profile without exposing the password', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const MaterialApp(home: SignupScreen()));
    final fields = find.byType(TextFormField);
    const values = [
      'Asmita Chakraborty',
      'asmita@example.com',
      '01712345678',
      '24',
      'secret123',
      'secret123',
    ];
    for (var index = 0; index < values.length; index++) {
      await tester.ensureVisible(fields.at(index));
      await tester.enterText(fields.at(index), values[index]);
    }

    final goalField = find.byType(DropdownButtonFormField<String>);
    await tester.ensureVisible(goalField);
    await tester.tap(goalField);
    await tester.pumpAndSettle();
    await tester.tap(find.text('ওজন কমানো').last);
    await tester.pumpAndSettle();

    final submitButton = find.widgetWithText(ElevatedButton, 'নিবন্ধন করুন');
    await tester.ensureVisible(submitButton);
    await tester.tap(submitButton);
    await tester.pumpAndSettle();
    expect(find.textContaining('কোনো অ্যাকাউন্ট তৈরি'), findsOneWidget);

    await tester.tap(find.text('ড্যাশবোর্ড দেখুন'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.byType(DashboardScreen), findsOneWidget);
    expect(DashboardBottomNavigation.labels, [
      'হোম',
      'খাবার',
      'AI Companion',
      'স্ক্যানার',
      'ওয়ার্কআউট',
    ]);
    expect(find.byIcon(Icons.notifications_none_rounded), findsNothing);

    await tester.tap(find.byType(UserProfileAvatar).first);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.byType(ProfileScreen), findsOneWidget);
    expect(find.text('Asmita Chakraborty'), findsNWidgets(2));
    expect(find.text('asmita@example.com'), findsNWidgets(2));
    expect(find.text('24 বছর'), findsOneWidget);
    expect(find.text('ওজন কমানো'), findsNWidgets(2));
    expect(find.text('secret123'), findsNothing);
  });

  testWidgets('dashboard without a profile uses a neutral avatar', (
    tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: DashboardScreen()));
    await tester.pump();

    expect(find.byIcon(Icons.person_rounded), findsOneWidget);
    expect(find.byIcon(Icons.notifications_none_rounded), findsNothing);
    expect(DashboardBottomNavigation.labels, hasLength(5));
  });
}
