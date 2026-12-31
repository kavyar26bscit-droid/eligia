import 'package:flutter/material.dart';

import '../models/opportunity.dart';
import '../services/recommendation_engine.dart';
import '../state/eligia_state.dart';
import '../widgets/opportunity_card.dart';
import '../widgets/score_ring.dart';
import '../widgets/status_badge.dart';
import 'opportunity_detail_sheet.dart';

enum _ScholarshipFilter {
  all('All'),
  eligible('Eligible Only'),
  closingSoon('Closing Soon');

  const _ScholarshipFilter(this.label);

  final String label;
}

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({
    super.key,
    required this.state,
  });

  final EligiaState state;

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  _ScholarshipFilter _filter = _ScholarshipFilter.all;

  @override
  Widget build(BuildContext context) {
    final state = widget.state;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return ListenableBuilder(
      listenable: state,
      builder: (context, _) {
        final recommendations = RecommendationEngine.recommend(
          profile: state.profile,
          opportunities: state.opportunities,
          limit: 4,
        );

        final scholarships = state.rankedOpportunities.where((opp) {
          switch (_filter) {
            case _ScholarshipFilter.all:
              return true;
            case _ScholarshipFilter.eligible:
              return state.evaluate(opp).isEligible;
            case _ScholarshipFilter.closingSoon:
              return opp.isClosingSoon;
          }
        }).toList();

        final scholarshipOnlyCount = state.opportunities
            .where((o) => o.category == OpportunityCategory.scholarship)
            .length;

        return Scaffold(
          appBar: AppBar(
            title: const Text('Scholarships Dashboard'),
          ),
          body: ListView(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
            children: [
              // KPI Summary Strip
              Row(
                children: [
                  Expanded(
                    child: _KpiCard(
                      label: 'Available',
                      value: '${state.opportunities.length}',
                      caption: '$scholarshipOnlyCount scholarships',
                      icon: Icons.school_rounded,
                      color: scheme.primary,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _KpiCard(
                      label: 'Eligible',
                      value: '${state.eligibleOpportunities.length}',
                      caption: 'Strong matches',
                      icon: Icons.verified_rounded,
                      color: scheme.secondary,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _KpiCard(
                      label: 'Avg Score',
                      value: '${state.averageMatchScore}%',
                      caption: 'Readiness',
                      icon: Icons.insights_rounded,
                      color: scheme.tertiary,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),

              // Personalized Recommendations
              Text(
                'Personalized Recommendations',
                style: theme.textTheme.titleLarge,
              ),
              const SizedBox(height: 4),
              Text(
                'Picked for ${state.profile.firstName} (${state.profile.educationLevel.label} · '
                '${state.profile.formattedLocation})',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: scheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 12),
              ...recommendations.map(
                (rec) => Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: _RecommendationCard(
                    item: rec,
                    isSaved: state.isSaved(rec.opportunity.id),
                    onToggleSave: () => state.toggleSaved(rec.opportunity.id),
                    onTap: () => showOpportunityDetailSheet(
                      context,
                      opportunity: rec.opportunity,
                      state: state,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 14),

              // Available Scholarships & Programs
              Text(
                'Available Scholarships & Programs',
                style: theme.textTheme.titleLarge,
              ),
              const SizedBox(height: 10),
              SizedBox(
                height: 42,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: _ScholarshipFilter.values.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 8),
                  itemBuilder: (context, index) {
                    final f = _ScholarshipFilter.values[index];
                    return ChoiceChip(
                      selected: _filter == f,
                      label: Text(f.label),
                      onSelected: (_) => setState(() => _filter = f),
                    );
                  },
                ),
              ),
              const SizedBox(height: 12),
              ...scholarships.map(
                (opp) => Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: OpportunityCard(
                    opportunity: opp,
                    result: state.evaluate(opp),
                    isSaved: state.isSaved(opp.id),
                    onToggleSave: () => state.toggleSaved(opp.id),
                    onTap: () => showOpportunityDetailSheet(
                      context,
                      opportunity: opp,
                      state: state,
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _KpiCard extends StatelessWidget {
  const _KpiCard({
    required this.label,
    required this.value,
    required this.caption,
    required this.icon,
    required this.color,
  });

  final String label;
  final String value;
  final String caption;
  final IconData icon;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, size: 18, color: color),
            const SizedBox(height: 8),
            Text(
              value,
              style: theme.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w800,
              ),
            ),
            Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: theme.textTheme.labelMedium?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            Text(
              caption,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: theme.textTheme.labelSmall?.copyWith(
                color: scheme.onSurfaceVariant,
                fontSize: 10,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _RecommendationCard extends StatelessWidget {
  const _RecommendationCard({
    required this.item,
    required this.isSaved,
    required this.onToggleSave,
    required this.onTap,
  });

  final RecommendedOpportunity item;
  final bool isSaved;
  final VoidCallback onToggleSave;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final opp = item.opportunity;

    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ScoreRing(
                    score: item.result.score,
                    size: 56,
                    strokeWidth: 5,
                    progressColor: item.result.isEligible
                        ? scheme.secondary
                        : scheme.primary,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          opp.title,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          '${opp.provider} · ${opp.benefitHighlight}',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: scheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    tooltip: isSaved ? 'Remove bookmark' : 'Save',
                    onPressed: onToggleSave,
                    visualDensity: VisualDensity.compact,
                    icon: Icon(
                      isSaved
                          ? Icons.bookmark_rounded
                          : Icons.bookmark_border_rounded,
                      color: isSaved ? scheme.primary : scheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 6,
                runSpacing: 6,
                children: [
                  MatchTierBadge(
                    tier: item.result.tier,
                    score: item.result.score,
                  ),
                  ...item.reasons.map(
                    (reason) => Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 9,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: scheme.surfaceContainerHighest,
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Text(
                        reason,
                        style: theme.textTheme.labelSmall?.copyWith(
                          color: scheme.onSurfaceVariant,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
