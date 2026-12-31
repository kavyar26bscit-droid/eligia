import 'package:flutter/material.dart';

import 'opportunity.dart';

/// Visual category tile displayed on the Eligia Home screen.
class ScholarshipCategoryItem {
  const ScholarshipCategoryItem({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.accentColor,
    this.categoryFilter,
    this.searchKeyword,
  });

  final String id;
  final String title;
  final String subtitle;
  final IconData icon;
  final Color accentColor;
  final OpportunityCategory? categoryFilter;
  final String? searchKeyword;
}

/// Essential government service card for applicants.
class GovernmentServiceItem {
  const GovernmentServiceItem({
    required this.id,
    required this.title,
    required this.department,
    required this.summary,
    required this.turnaround,
    required this.feeLabel,
    required this.icon,
    required this.accentColor,
    required this.steps,
    required this.documents,
    this.isPopular = false,
  });

  final String id;
  final String title;
  final String department;
  final String summary;
  final String turnaround;
  final String feeLabel;
  final IconData icon;
  final Color accentColor;
  final List<String> steps;
  final List<String> documents;
  final bool isPopular;
}

/// Shortcut tile in the Home Quick-Access strip.
class QuickAccessItem {
  const QuickAccessItem({
    required this.id,
    required this.label,
    required this.caption,
    required this.icon,
    required this.accentColor,
  });

  final String id;
  final String label;
  final String caption;
  final IconData icon;
  final Color accentColor;
}
