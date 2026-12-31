import 'package:flutter/material.dart';

import '../data/sample_opportunities.dart';
import '../models/eligibility_result.dart';
import '../models/opportunity.dart';
import '../models/user_profile.dart';
import '../services/eligibility_engine.dart';

/// Shared application state powering all Eligia tabs.
class EligiaState extends ChangeNotifier {
  EligiaState({
    List<Opportunity>? opportunities,
    UserProfile? initialProfile,
  })  : _opportunities = opportunities ?? buildSampleOpportunities(),
        _profile = initialProfile ?? const UserProfile() {
    _savedStatuses['merit-bright-2027'] = ApplicationStatus.preparing;
    _savedStatuses['state-higher-ed-scheme'] = ApplicationStatus.saved;
  }

  final List<Opportunity> _opportunities;
  UserProfile _profile;
  ThemeMode _themeMode = ThemeMode.system;
  final Map<String, ApplicationStatus> _savedStatuses = {};

  List<Opportunity> get opportunities => List.unmodifiable(_opportunities);
  UserProfile get profile => _profile;
  ThemeMode get themeMode => _themeMode;
  Map<String, ApplicationStatus> get savedStatuses => Map.unmodifiable(_savedStatuses);

  void updateProfile(UserProfile updated) {
    _profile = updated;
    notifyListeners();
  }

  void cycleThemeMode() {
    switch (_themeMode) {
      case ThemeMode.system:
        _themeMode = ThemeMode.light;
      case ThemeMode.light:
        _themeMode = ThemeMode.dark;
      case ThemeMode.dark:
        _themeMode = ThemeMode.system;
    }
    notifyListeners();
  }

  EligibilityResult evaluate(Opportunity opportunity) {
    return EligibilityEngine.evaluate(_profile, opportunity);
  }

  bool isSaved(String opportunityId) => _savedStatuses.containsKey(opportunityId);

  ApplicationStatus? statusOf(String opportunityId) => _savedStatuses[opportunityId];

  void toggleSaved(String opportunityId) {
    if (_savedStatuses.containsKey(opportunityId)) {
      _savedStatuses.remove(opportunityId);
    } else {
      _savedStatuses[opportunityId] = ApplicationStatus.saved;
    }
    notifyListeners();
  }

  void setApplicationStatus(String opportunityId, ApplicationStatus status) {
    _savedStatuses[opportunityId] = status;
    notifyListeners();
  }

  void cycleApplicationStatus(String opportunityId) {
    final current = _savedStatuses[opportunityId];
    if (current == null) {
      _savedStatuses[opportunityId] = ApplicationStatus.saved;
    } else {
      _savedStatuses[opportunityId] = current.next;
    }
    notifyListeners();
  }

  List<Opportunity> get rankedOpportunities {
    final items = List<Opportunity>.from(_opportunities);
    items.sort((a, b) => evaluate(b).score.compareTo(evaluate(a).score));
    return items;
  }

  List<Opportunity> get eligibleOpportunities {
    return rankedOpportunities.where((o) => evaluate(o).isEligible).toList();
  }

  List<Opportunity> get closingSoonOpportunities {
    final items = _opportunities.where((o) => o.isClosingSoon).toList();
    items.sort((a, b) => a.daysRemaining.compareTo(b.daysRemaining));
    return items;
  }

  List<Opportunity> get savedOpportunities {
    return _opportunities.where((o) => _savedStatuses.containsKey(o.id)).toList();
  }

  int get averageMatchScore {
    if (_opportunities.isEmpty) return 0;
    final total = _opportunities.fold<int>(0, (sum, o) => sum + evaluate(o).score);
    return (total / _opportunities.length).round();
  }
}
