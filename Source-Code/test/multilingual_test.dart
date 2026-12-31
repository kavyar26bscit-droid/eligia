import 'package:eligia/app.dart';
import 'package:eligia/l10n/app_strings.dart';
import 'package:eligia/state/eligia_state.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('AppStrings provides English and Tamil translations', () {
    const en = AppStrings(AppLanguage.en);
    const ta = AppStrings(AppLanguage.ta);

    expect(en.navHome, 'Home');
    expect(ta.navHome, 'முகப்பு');
    expect(en.quickAccess, 'Quick Access');
    expect(ta.quickAccess, 'விரைவு அணுகல்');
    expect(en.language.next, AppLanguage.ta);
    expect(ta.language.next, AppLanguage.en);
  });

  testWidgets('Home toggles cleanly between English and Tamil', (tester) async {
    final state = EligiaState();
    await tester.pumpWidget(
      EligiaApp(state: state, showAuthOnLaunch: false),
    );
    await tester.pumpAndSettle();

    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Quick Access'), findsOneWidget);

    await tester.tap(find.text('தமிழ்'));
    await tester.pumpAndSettle();

    expect(state.language, AppLanguage.ta);
    expect(find.text('முகப்பு'), findsOneWidget);
    expect(find.text('விரைவு அணுகல்'), findsOneWidget);

    await tester.tap(find.text('EN'));
    await tester.pumpAndSettle();

    expect(state.language, AppLanguage.en);
    expect(find.text('Home'), findsOneWidget);
  });
}
