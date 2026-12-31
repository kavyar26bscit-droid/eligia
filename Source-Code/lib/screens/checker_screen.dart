import 'package:flutter/material.dart';

import '../models/opportunity.dart';
import '../services/auto_eligibility_service.dart';
import '../state/eligia_state.dart';
import '../widgets/opportunity_card.dart';
import '../widgets/score_ring.dart';
import 'opportunity_detail_sheet.dart';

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
    final report = AutoEligibilityService.run(
      profile: profile,
      opportunities: state.opportunities,
    );

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
        children: [
          Text('Eligibility Checker', style: theme.textTheme.headlineMedium),
          const SizedBox(height: 4),
          Text(
            'Automatically evaluated from ${profile.firstName}\'s saved profile '
            '(${profile.educationLevel.label} · ${profile.formattedLocation}).',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: scheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 18),

          // Live Automatic Summary Banner
          Card(
            color: scheme.primaryContainer.withValues(alpha: 0.65),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  ScoreRing(
                    score: report.averageScore,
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
                          '${report.eligible.length} Eligible Now',
                          style: theme.textTheme.titleLarge?.copyWith(
                            color: scheme.onPrimaryContainer,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '${report.likely.length} likely matches · '
                          '${report.review.length} need review',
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

          // Automatic Eligible Matches Preview
          if (report.eligible.isNotEmpty) ...[
            Text('Eligible For You', style: theme.textTheme.titleLarge),
            const SizedBox(height: 10),
            ...report.eligible.take(3).map(
                  (entry) => Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: OpportunityCard(
                      opportunity: entry.opportunity,
                      result: entry.result,
                      isSaved: state.isSaved(entry.opportunity.id),
                      compact: true,
                      onToggleSave: () => state.toggleSaved(entry.opportunity.id),
                      onTap: () => showOpportunityDetailSheet(
                        context,
                        opportunity: entry.opportunity,
                        state: state,
                      ),
                    ),
                  ),
                ),
            const SizedBox(height: 12),
          ],

          // Interactive What-If Simulator
          Text('What-If Simulator', style: theme.textTheme.titleLarge),
          const SizedBox(height: 4),
          Text(
            'Adjust any parameter to test how your eligibility changes.',
            style: theme.textTheme.bodySmall?.copyWith(
              color: scheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 14),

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
          const SizedBox(height: 18),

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
          const SizedBox(height: 14),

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
          const SizedBox(height: 14),

          _SliderSection(
            title: 'Age',
            valueLabel: '${profile.age} years',
            min: 15,
            max: 40,
            divisions: 25,
            value: profile.age.toDouble().clamp(15, 40),
            onChanged: (v) => state.updateProfile(profile.copyWith(age: v.round())),
          ),
          const SizedBox(height: 18),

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
          const SizedBox(height: 24),

          FilledButton.icon(
            onPressed: onViewMatches,
            icon: const Icon(Icons.arrow_forward_rounded),
            label: Text('View ${report.eligible.length} Eligible Matches'),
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
