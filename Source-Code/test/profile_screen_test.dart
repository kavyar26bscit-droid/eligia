import 'package:eligia/app.dart';
import 'package:eligia/models/opportunity.dart';
import 'package:eligia/models/user_profile.dart';
import 'package:eligia/state/eligia_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('UserProfile calculates completion, initials, and location', () {
    const profile = UserProfile(
      name: 'Kavya Ramasamy',
      age: 20,
      city: 'Coimbatore',
      state: 'Tamil Nadu',
      postalCode: '641014',
    );

    expect(profile.initials, 'KR');
    expect(profile.firstName, 'Kavya');
    expect(profile.formattedLocation, 'Coimbatore, Tamil Nadu');
    expect(profile.completionPercent, 100);
  });

  test('UserProfile handles partial details gracefully', () {
    const partial = UserProfile(
      name: '',
      institution: '',
      course: '',
      city: '',
      postalCode: '641',
    );

    expect(partial.initials, 'S');
    expect(partial.firstName, 'Student');
    expect(partial.formattedLocation, 'Tamil Nadu');
    expect(partial.completionPercent, lessThan(100));
  });

  testWidgets('StudentProfileScreen displays and saves updated student details', (
    tester,
  ) async {
    final state = EligiaState();
    await tester.pumpWidget(
      EligiaApp(state: state, showAuthOnLaunch: false),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Profile'));
    await tester.pumpAndSettle();

    expect(find.text('Student Profile'), findsOneWidget);
    expect(find.text('Personal Details'), findsOneWidget);

    // Update Name field
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Full Name'),
      'Priya Nair',
    );

    // Scroll to Education and select Postgraduate
    await tester.scrollUntilVisible(
      find.text('Postgraduate'),
      250,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(find.text('Postgraduate'));
    await tester.pumpAndSettle();

    // Scroll to Save Profile and tap
    await tester.scrollUntilVisible(
      find.text('Save Profile'),
      300,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(find.text('Save Profile'));
    await tester.pumpAndSettle();

    expect(state.profile.name, 'Priya Nair');
    expect(state.profile.educationLevel, EducationLevel.postgraduate);
    expect(find.textContaining('Profile saved!'), findsOneWidget);
  });
}
