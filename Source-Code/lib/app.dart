import 'package:flutter/material.dart';

import 'models/opportunity.dart';
import 'screens/checker_screen.dart';
import 'screens/explore_screen.dart';
import 'screens/home_screen.dart';
import 'screens/saved_screen.dart';
import 'state/eligia_state.dart';
import 'theme/eligia_theme.dart';

class EligiaApp extends StatefulWidget {
  const EligiaApp({super.key, this.state});

  final EligiaState? state;

  @override
  State<EligiaApp> createState() => _EligiaAppState();
}

class _EligiaAppState extends State<EligiaApp> {
  late final EligiaState _state;
  late final bool _ownsState;
  int _selectedIndex = 0;
  OpportunityCategory? _exploreCategory;
  String? _exploreQuery;
  int _exploreFilterRequestId = 0;

  @override
  void initState() {
    super.initState();
    _ownsState = widget.state == null;
    _state = widget.state ?? EligiaState();
  }

  @override
  void dispose() {
    if (_ownsState) {
      _state.dispose();
    }
    super.dispose();
  }

  void _openExplore([OpportunityCategory? category, String? query]) {
    setState(() {
      _exploreCategory = category;
      _exploreQuery = query;
      _exploreFilterRequestId++;
      _selectedIndex = 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _state,
      builder: (context, _) {
        final screens = [
          HomeScreen(
            state: _state,
            onExploreFilter: _openExplore,
            onOpenChecker: () => setState(() => _selectedIndex = 2),
            onOpenSaved: () => setState(() => _selectedIndex = 3),
          ),
          ExploreScreen(
            state: _state,
            initialCategory: _exploreCategory,
            initialQuery: _exploreQuery,
            filterRequestId: _exploreFilterRequestId,
          ),
          CheckerScreen(
            state: _state,
            onViewMatches: () => _openExplore(),
          ),
          SavedScreen(
            state: _state,
            onExplore: () => _openExplore(),
          ),
        ];

        return MaterialApp(
          title: 'Eligia',
          debugShowCheckedModeBanner: false,
          theme: EligiaTheme.light,
          darkTheme: EligiaTheme.dark,
          themeMode: _state.themeMode,
          home: Scaffold(
            body: IndexedStack(index: _selectedIndex, children: screens),
            bottomNavigationBar: NavigationBar(
              selectedIndex: _selectedIndex,
              onDestinationSelected: (index) =>
                  setState(() => _selectedIndex = index),
              destinations: const [
                NavigationDestination(
                  icon: Icon(Icons.home_outlined),
                  selectedIcon: Icon(Icons.home_rounded),
                  label: 'Home',
                ),
                NavigationDestination(
                  icon: Icon(Icons.explore_outlined),
                  selectedIcon: Icon(Icons.explore_rounded),
                  label: 'Explore',
                ),
                NavigationDestination(
                  icon: Icon(Icons.fact_check_outlined),
                  selectedIcon: Icon(Icons.fact_check_rounded),
                  label: 'Checker',
                ),
                NavigationDestination(
                  icon: Icon(Icons.bookmark_border_rounded),
                  selectedIcon: Icon(Icons.bookmark_rounded),
                  label: 'Saved',
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
