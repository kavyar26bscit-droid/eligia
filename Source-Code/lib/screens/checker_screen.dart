import 'package:flutter/material.dart';

import '../models/opportunity.dart';
import '../state/eligia_state.dart';
import '../widgets/score_ring.dart';

class CheckerScreen extends StatelessWidget {
  const CheckerScreen({
    super.key,
    required this.state,
    required this.onViewMatches,
  });

  final EligiaState state;
  final VoidCallback onViewMatches;

  static const List<String> _allInterestTags = [
    'STEM',
    'Merit',
    'Need-Based',
    'Research',
    'Innovation',
    'Design',
    'Sustainability',
    'Skill',
    'Access',
    'Public Policy',
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final profile = state.profile;
    final eligibleCount = state.eligibleOpportunities.length;

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
        children: [
          Text('Eligibility Checker', style: theme.textTheme.headlineMedium),
          const SizedBox(height: 4),
          Text(
            'Tune your profile to recalculate matches instantly across all opportunities.',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: scheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 18),

          // Live Summary Banner
          Card(
            color: scheme.primaryContainer.withValues(alpha: 0.65),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  ScoreRing(
                    score: state.averageMatchScore,
                    size: 74,
                    strokeWidth: 7,
                    trackColor: scheme.primary.withValues(alpha: 0.16),
                    progressColor: scheme.primary,
                    textColor: scheme.onPrimaryContainer,
                    label: 'avg',
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '$eligibleCount Eligible Matches',
                          style: theme.textTheme.titleLarge?.copyWith(
                            color: scheme.onPrimaryContainer,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Out of ${state.opportunities.length} curated programs in your catalog.',
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: scheme.onPrimaryContainer.withValues(alpha: 0.85),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),

          // Education Level
          Text('Education Level', style: theme.textTheme.titleMedium),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: EducationLevel.values.map((level) {
              final selected = profile.educationLevel == level;
              return ChoiceChip(
                selected: selected,
                label: Text(level.label),
                onSelected: (_) =>
                    state.updateProfile(profile.copyWith(educationLevel: level)),
              );
            }).toList(),
          ),
          const SizedBox(height: 22),

          // Academic Score Slider
          _SliderSection(
            title: 'Academic Score',
            valueLabel: '${profile.academicScore.toStringAsFixed(0)}%',
            min: 40,
            max: 100,
            divisions: 60,
            value: profile.academicScore,
            onChanged: (v) =>
                state.updateProfile(profile.copyWith(academicScore: v)),
          ),
          const SizedBox(height: 18),

          // Family Income Slider
          _SliderSection(
            title: 'Annual Family Income',
            valueLabel: _formatIncome(profile.annualFamilyIncome),
            min: 100000,
            max: 1500000,
            divisions: 28,
            value: profile.annualFamilyIncome.toDouble().clamp(100000, 1500000),
            onChanged: (v) => state.updateProfile(
              profile.copyWith(annualFamilyIncome: v.round()),
            ),
          ),
          const SizedBox(height: 18),

          // Age Slider
          _SliderSection(
            title: 'Age',
            valueLabel: '${profile.age} years',
            min: 15,
            max: 40,
            divisions: 25,
            value: profile.age.toDouble().clamp(15, 40),
            onChanged: (v) => state.updateProfile(profile.copyWith(age: v.round())),
          ),
          const SizedBox(height: 22),

          // Interest Tags
          Text('Focus Areas & Interests', style: theme.textTheme.titleMedium),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: _allInterestTags.map((tag) {
              final selected = profile.interests.contains(tag);
              return FilterChip(
                selected: selected,
                label: Text(tag),
                onSelected: (enabled) {
                  final next = Set<String>.from(profile.interests);
                  if (enabled) {
                    next.add(tag);
                  } else {
                    next.remove(tag);
                  }
                  state.updateProfile(profile.copyWith(interests: next));
                },
              );
            }).toList(),
          ),
          const SizedBox(height: 28),

          FilledButton.icon(
            onPressed: onViewMatches,
            icon: const Icon(Icons.arrow_forward_rounded),
            label: Text('View $eligibleCount Eligible Matches'),
          ),
        ],
      ),
    );
  }

  static String _formatIncome(int income) {
    final lakhs = income / 100000;
    return '₹${lakhs.toStringAsFixed(1)} Lakh';
  }
}

class _SliderSection extends StatelessWidget {
  const _SliderSection({
    required this.title,
    required this.valueLabel,
    required this.min,
    required this.max,
    required this.divisions,
    required this.value,
    required this.onChanged,
  });

  final String title;
  final String valueLabel;
  final double min;
  final double max;
  final int divisions;
  final double value;
  final ValueChanged<double> onChanged;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 14, 16, 8),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(title, style: theme.textTheme.titleSmall),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: scheme.surfaceContainerHighest,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    valueLabel,
                    style: theme.textTheme.labelMedium?.copyWith(
                      color: scheme.primary,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ],
            ),
            Slider(
              value: value,
              min: min,
              max: max,
              divisions: divisions,
              onChanged: onChanged,
            ),
          ],
        ),
      ),
    );
  }
}
