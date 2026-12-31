import 'package:eligia/screens/saved_screen.dart';
import 'package:eligia/state/eligia_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('EligiaState toggles favorite opportunities cleanly', () {
    final state = EligiaState();
    const id = 'women-tech-fellowship';

    expect(state.isFavorite(id), isFalse);
    state.toggleFavorite(id);
    expect(state.isFavorite(id), isTrue);
    expect(state.isSaved(id), isTrue);

    state.toggleFavorite(id);
    expect(state.isFavorite(id), isFalse);
  });

  testWidgets('SavedScreen filters by Favorites and toggles favorite star', (
    tester,
  ) async {
    final state = EligiaState();
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: SavedScreen(state: state, onExplore: () {}),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Saved & Tracker'), findsOneWidget);
    expect(find.text('Favorites'), findsOneWidget);

    await tester.tap(find.text('Favorites'));
    await tester.pumpAndSettle();

    expect(find.text('National Merit Scholars Program'), findsOneWidget);
    expect(find.text('Favorited'), findsOneWidget);
  });
}
