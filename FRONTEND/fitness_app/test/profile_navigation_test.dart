import 'package:fitness_app/screens/dashboard_screen.dart';
import 'package:fitness_app/screens/signup_screen.dart';
import 'package:fitness_app/widgets/dashboard/bottom_navigation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('signup preserves both steps and submits only after validation', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(320, 720);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const MaterialApp(home: SignupScreen()));
    expect(find.text('ধাপ ১ / ২'), findsOneWidget);
    expect(
      find.text('আপনার স্বাস্থ্য ও খাদ্যাভ্যাস সম্পর্কে জানান।'),
      findsOneWidget,
    );
    expect(find.text('পরবর্তী ধাপ'), findsOneWidget);
    expect(find.text('সাইন আপ করুন'), findsNothing);

    await tester.ensureVisible(find.text('পরবর্তী ধাপ'));
    await tester.tap(find.text('পরবর্তী ধাপ'));
    await tester.pumpAndSettle();
    expect(find.text('ইমেল ঠিকানা লিখুন'), findsOneWidget);
    expect(find.text('ফিটনেস লক্ষ্য নির্বাচন করুন'), findsOneWidget);

    final stepOneFields = find.byType(TextFormField);
    expect(stepOneFields, findsNWidgets(5));
    final stepOneLabels = find
        .byType(InputDecorator)
        .evaluate()
        .map(
          (element) => (element.widget as InputDecorator).decoration.labelText,
        )
        .whereType<String>()
        .toList();
    expect(stepOneLabels.take(6), [
      'পুরো নাম',
      'ইমেল ঠিকানা',
      'পাসওয়ার্ড',
      'পাসওয়ার্ড নিশ্চিত করুন',
      'বয়স',
      'ফিটনেস লক্ষ্য',
    ]);
    const stepOneValues = [
      'Asmita Chakraborty',
      'asmita@example.com',
      'secret123',
      'different123',
      '9',
    ];
    for (var index = 0; index < stepOneValues.length; index++) {
      await tester.ensureVisible(stepOneFields.at(index));
      await tester.enterText(stepOneFields.at(index), stepOneValues[index]);
    }

    Future<void> selectDropdown(int index, String option) async {
      final dropdown = find.byType(DropdownButtonFormField<String>).at(index);
      await tester.ensureVisible(dropdown);
      await tester.tap(dropdown);
      await tester.pumpAndSettle();
      await tester.tap(find.text(option).last);
      await tester.pumpAndSettle();
    }

    await selectDropdown(0, 'ওজন কমানো');
    await tester.ensureVisible(find.text('পরবর্তী ধাপ'));
    await tester.tap(find.text('পরবর্তী ধাপ'));
    await tester.pumpAndSettle();
    expect(find.text('পাসওয়ার্ড মিলছে না'), findsOneWidget);
    expect(find.text('সঠিক বয়স লিখুন'), findsOneWidget);

    await tester.enterText(stepOneFields.at(3), 'secret123');
    await tester.enterText(stepOneFields.at(4), '24');
    final completedStepOneValues = [...stepOneValues]
      ..[3] = 'secret123'
      ..[4] = '24';
    await tester.ensureVisible(find.text('পরবর্তী ধাপ'));
    await tester.tap(find.text('পরবর্তী ধাপ'));
    await tester.pumpAndSettle();

    expect(find.text('ধাপ ২ / ২'), findsOneWidget);
    expect(find.text('আপনার স্বাস্থ্য সম্পর্কে জানান'), findsOneWidget);
    expect(find.text('সাইন আপ করুন'), findsNothing);
    expect(find.textContaining('চিকিৎসা-নির্ণয় নয়'), findsOneWidget);

    await selectDropdown(0, 'নিশ্চিত নই');
    await selectDropdown(1, 'উচ্চ রক্তচাপ');
    await selectDropdown(2, 'ভেগান');
    expect(find.text('সাইন আপ করুন'), findsNothing);

    final stepTwoFields = find.byType(TextFormField);
    expect(stepTwoFields, findsNWidgets(7));
    const stepTwoValues = ['', '', '64', '170', 'অ্যাজমা', 'বাদাম', 'চিনি কম'];
    for (var index = 0; index < stepTwoValues.length; index++) {
      await tester.ensureVisible(stepTwoFields.at(index));
      await tester.enterText(stepTwoFields.at(index), stepTwoValues[index]);
    }

    expect(find.text('সাইন আপ করুন'), findsOneWidget);
    await tester.ensureVisible(find.text('পেছনে যান'));
    await tester.tap(find.text('পেছনে যান'));
    await tester.pumpAndSettle();

    expect(find.text('ধাপ ১ / ২'), findsOneWidget);
    final restoredStepOneFields = find.byType(TextFormField);
    for (var index = 0; index < completedStepOneValues.length; index++) {
      expect(
        tester
            .widget<TextFormField>(restoredStepOneFields.at(index))
            .controller!
            .text,
        completedStepOneValues[index],
      );
    }
    expect(
      tester
          .widget<DropdownButtonFormField<String>>(
            find.byType(DropdownButtonFormField<String>),
          )
          .initialValue,
      'ওজন কমানো',
    );

    await tester.ensureVisible(find.text('পরবর্তী ধাপ'));
    await tester.tap(find.text('পরবর্তী ধাপ'));
    await tester.pumpAndSettle();

    expect(find.text('ধাপ ২ / ২'), findsOneWidget);
    final restoredStepTwoFields = find.byType(TextFormField);
    for (var index = 0; index < stepTwoValues.length; index++) {
      expect(
        tester
            .widget<TextFormField>(restoredStepTwoFields.at(index))
            .controller!
            .text,
        stepTwoValues[index],
      );
    }
    final restoredStepTwoDropdowns = find.byType(
      DropdownButtonFormField<String>,
    );
    expect(
      tester
          .widget<DropdownButtonFormField<String>>(
            restoredStepTwoDropdowns.at(0),
          )
          .initialValue,
      'নিশ্চিত নই',
    );
    expect(
      tester
          .widget<DropdownButtonFormField<String>>(
            restoredStepTwoDropdowns.at(1),
          )
          .initialValue,
      'উচ্চ রক্তচাপ',
    );
    expect(
      tester
          .widget<DropdownButtonFormField<String>>(
            restoredStepTwoDropdowns.at(2),
          )
          .initialValue,
      'ভেগান',
    );
    expect(find.text('সাইন আপ করুন'), findsOneWidget);
    await tester.enterText(restoredStepTwoFields.at(0), '0');
    tester.testTextInput.hide();
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('সাইন আপ করুন'));
    await tester.tap(find.text('সাইন আপ করুন'));
    await tester.pumpAndSettle();
    expect(find.text('সঠিক সংখ্যা লিখুন'), findsOneWidget);

    await tester.enterText(restoredStepTwoFields.at(0), '');
    tester.testTextInput.hide();
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('সাইন আপ করুন'));
    await tester.tap(find.text('সাইন আপ করুন'));
    await tester.pumpAndSettle();
    expect(
      find.text(
        'তথ্য যাচাই হয়েছে। অ্যাকাউন্ট তৈরির সুবিধা ভবিষ্যতে চালু করা হবে।',
      ),
      findsOneWidget,
    );
    expect(find.byType(DashboardScreen), findsNothing);
    expect(DashboardBottomNavigation.labels, [
      'হোম',
      'খাবার',
      'AI Companion',
      'স্ক্যানার',
      'ওয়ার্কআউট',
    ]);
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
