import 'package:flutter/material.dart';

import 'models/opportunity.dart';
import 'screens/auth/login_screen.dart';
import 'screens/auth/register_screen.dart';
import 'screens/checker_screen.dart';
import 'screens/explore_screen.dart';
import 'screens/home_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/saved_screen.dart';
import 'state/eligia_state.dart';
import 'theme/eligia_theme.dart';

class EligiaApp extends StatefulWidget {
  const EligiaApp({
    super.key,
    this.state,
    this.showAuthOnLaunch = true,
  });

  final EligiaState? state;
  final bool showAuthOnLaunch;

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
  bool _showingRegister = false;
  late bool _authDismissed;

  @override
  void initState() {
    super.initState();
    _ownsState = widget.state == null;
    _state = widget.state ?? EligiaState();
    _authDismissed = !widget.showAuthOnLaunch;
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

  void _handleSignOut() {
    _state.logout();
    setState(() {
      _authDismissed = false;
      _showingRegister = false;
      _selectedIndex = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _state,
      builder: (context, _) {
        final s = _state.strings;
        final showAuth = !_authDismissed &&
            !_state.isAuthenticated &&
            !_state.isGuestMode;

        final screens = [
          HomeScreen(
            state: _state,
            onExploreFilter: _openExplore,
            onOpenChecker: () => setState(() => _selectedIndex = 2),
            onOpenSaved: () => setState(() => _selectedIndex = 3),
            onOpenProfile: () => setState(() => _selectedIndex = 4),
            onSignOut: _handleSignOut,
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
          StudentProfileScreen(
            state: _state,
          ),
        ];

        final home = showAuth
            ? (_showingRegister
                ? RegisterScreen(
                    state: _state,
                    onRegistered: () => setState(() {
                      _authDismissed = true;
                      _showingRegister = false;
                    }),
                    onBackToLogin: () =>
                        setState(() => _showingRegister = false),
                  )
                : LoginScreen(
                    state: _state,
                    onAuthenticated: () =>
                        setState(() => _authDismissed = true),
                    onOpenRegister: () =>
                        setState(() => _showingRegister = true),
                    onContinueAsGuest: () {
                      _state.enterGuestMode();
                      setState(() => _authDismissed = true);
                    },
                  ))
            : Scaffold(
                body: IndexedStack(index: _selectedIndex, children: screens),
                bottomNavigationBar: NavigationBar(
                  selectedIndex: _selectedIndex,
                  onDestinationSelected: (index) =>
                      setState(() => _selectedIndex = index),
                  destinations: [
                    NavigationDestination(
                      icon: const Icon(Icons.home_outlined),
                      selectedIcon: const Icon(Icons.home_rounded),
                      label: s.navHome,
                    ),
                    NavigationDestination(
                      icon: const Icon(Icons.explore_outlined),
                      selectedIcon: const Icon(Icons.explore_rounded),
                      label: s.navExplore,
                    ),
                    NavigationDestination(
                      icon: const Icon(Icons.fact_check_outlined),
                      selectedIcon: const Icon(Icons.fact_check_rounded),
                      label: s.navChecker,
                    ),
                    NavigationDestination(
                      icon: const Icon(Icons.bookmark_border_rounded),
                      selectedIcon: const Icon(Icons.bookmark_rounded),
                      label: s.navSaved,
                    ),
                    NavigationDestination(
                      icon: const Icon(Icons.person_outline_rounded),
                      selectedIcon: const Icon(Icons.person_rounded),
                      label: s.navProfile,
                    ),
                  ],
                ),
              );

        return MaterialApp(
          title: 'Eligia',
          debugShowCheckedModeBanner: false,
          theme: EligiaTheme.light,
          darkTheme: EligiaTheme.dark,
          themeMode: _state.themeMode,
          home: home,
        );
      },
    );
  }
}
