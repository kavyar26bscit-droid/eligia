import 'package:flutter/material.dart';

import '../models/opportunity.dart';
import '../state/eligia_state.dart';
import '../theme/eligia_colors.dart';
import '../widgets/opportunity_card.dart';
import '../widgets/score_ring.dart';
import '../widgets/status_badge.dart';
import 'opportunity_detail_sheet.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({
    super.key,
    required this.state,
    required this.onExploreCategory,
    required this.onOpenChecker,
  });

  final EligiaState state;
  final void Function(OpportunityCategory? category) onExploreCategory;
  final VoidCallback onOpenChecker;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;

    final ranked = state.rankedOpportunities;
    final topMatches = ranked.take(4).toList();
    final closingSoon = state.closingSoonOpportunities.take(3).toList();
    final eligibleCount = state.eligibleOpportunities.length;

    return CustomScrollView(
      slivers: [
        SliverAppBar(
          floating: true,
          pinned: false,
          titleSpacing: 16,
          title: Row(
            children: [
              Container(
                width: 34,
                height: 34,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: isDark
                        ? EligiaColors.heroGradientDark
                        : EligiaColors.heroGradientLight,
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(11),
                ),
                child: const Icon(
                  Icons.auto_awesome_rounded,
                  color: Colors.white,
                  size: 19,
                ),
              ),
              const SizedBox(width: 10),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'Eligia',
                    style: theme.textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w800,
                      letterSpacing: -0.4,
                    ),
                  ),
                  Text(
                    'Discover what you qualify for',
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ],
          ),
          actions: [
            IconButton(
              tooltip: 'Switch theme (${state.themeMode.name})',
              onPressed: state.cycleThemeMode,
              icon: Icon(switch (state.themeMode) {
                ThemeMode.system => Icons.brightness_auto_rounded,
                ThemeMode.light => Icons.light_mode_rounded,
                ThemeMode.dark => Icons.dark_mode_rounded,
              }),
            ),
            const SizedBox(width: 8),
          ],
        ),
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(16, 6, 16, 28),
          sliver: SliverList.list(
            children: [
              // Greeting
              Text(
                'Hello, ${state.profile.name} 👋',
                style: theme.textTheme.headlineMedium,
              ),
              const SizedBox(height: 4),
              Text(
                'Here is your personalized opportunity snapshot today.',
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: scheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 18),

              // Hero Readiness Card
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: isDark
                        ? EligiaColors.heroGradientDark
                        : EligiaColors.heroGradientLight,
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [
                    BoxShadow(
                      color: (isDark ? Colors.black : EligiaColors.primaryLight)
                          .withValues(alpha: isDark ? 0.35 : 0.22),
                      blurRadius: 20,
                      offset: const Offset(0, 10),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 4,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.white.withValues(alpha: 0.18),
                                  borderRadius: BorderRadius.circular(999),
                                ),
                                child: const Text(
                                  'ELIGIBILITY READINESS',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 10.5,
                                    fontWeight: FontWeight.w700,
                                    letterSpacing: 0.9,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 12),
                              Text(
                                '$eligibleCount strong matches ready',
                                style: theme.textTheme.titleLarge?.copyWith(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                'Based on ${state.profile.educationLevel.label} · '
                                '${state.profile.academicScore.toStringAsFixed(0)}% score',
                                style: theme.textTheme.bodySmall?.copyWith(
                                  color: Colors.white.withValues(alpha: 0.88),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 12),
                        ScoreRing(
                          score: state.averageMatchScore,
                          size: 86,
                          strokeWidth: 8,
                          trackColor: Colors.white.withValues(alpha: 0.22),
                          progressColor: Colors.white,
                          textColor: Colors.white,
                          label: 'avg',
                        ),
                      ],
                    ),
                    const SizedBox(height: 18),
                    Row(
                      children: [
                        Expanded(
                          child: FilledButton.icon(
                            style: FilledButton.styleFrom(
                              backgroundColor: Colors.white,
                              foregroundColor: EligiaColors.primaryLight,
                              padding: const EdgeInsets.symmetric(vertical: 12),
                            ),
                            onPressed: onOpenChecker,
                            icon: const Icon(Icons.tune_rounded, size: 18),
                            label: const Text('Update Profile'),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: OutlinedButton.icon(
                            style: OutlinedButton.styleFrom(
                              foregroundColor: Colors.white,
                              side: BorderSide(
                                color: Colors.white.withValues(alpha: 0.45),
                              ),
                              padding: const EdgeInsets.symmetric(vertical: 12),
                            ),
                            onPressed: () => onExploreCategory(null),
                            icon: const Icon(Icons.explore_outlined, size: 18),
                            label: const Text('Browse All'),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),

              // Quick stats row
              Row(
                children: [
                  Expanded(
                    child: _StatTile(
                      label: 'Eligible',
                      value: '$eligibleCount',
                      icon: Icons.verified_rounded,
                      color: scheme.secondary,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _StatTile(
                      label: 'Closing Soon',
                      value: '${state.closingSoonOpportunities.length}',
                      icon: Icons.schedule_rounded,
                      color: scheme.tertiary,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _StatTile(
                      label: 'Saved',
                      value: '${state.savedOpportunities.length}',
                      icon: Icons.bookmark_rounded,
                      color: scheme.primary,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),

              // Quick categories
              _SectionHeader(
                title: 'Browse Categories',
                actionLabel: 'See all',
                onAction: () => onExploreCategory(null),
              ),
              const SizedBox(height: 10),
              SizedBox(
                height: 44,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: OpportunityCategory.values.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 8),
                  itemBuilder: (context, index) {
                    final category = OpportunityCategory.values[index];
                    return ActionChip(
                      avatar: Icon(
                        CategoryIconHelper.iconFor(category),
                        size: 16,
                        color: scheme.primary,
                      ),
                      label: Text(category.label),
                      onPressed: () => onExploreCategory(category),
                    );
                  },
                ),
              ),
              const SizedBox(height: 24),

              // Top Matches Carousel
              _SectionHeader(
                title: 'Top Matches for You',
                actionLabel: 'Explore',
                onAction: () => onExploreCategory(null),
              ),
              const SizedBox(height: 10),
              SizedBox(
                height: 248,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: topMatches.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 12),
                  itemBuilder: (context, index) {
                    final opp = topMatches[index];
                    return SizedBox(
                      width: 288,
                      child: OpportunityCard(
                        opportunity: opp,
                        result: state.evaluate(opp),
                        isSaved: state.isSaved(opp.id),
                        compact: true,
                        onToggleSave: () => state.toggleSaved(opp.id),
                        onTap: () => showOpportunityDetailSheet(
                          context,
                          opportunity: opp,
                          state: state,
                        ),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 24),

              // Closing Soon
              _SectionHeader(
                title: 'Closing Soon',
                actionLabel: 'View all',
                onAction: () => onExploreCategory(null),
              ),
              const SizedBox(height: 10),
              ...closingSoon.map(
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
        ),
      ],
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({
    required this.title,
    required this.actionLabel,
    required this.onAction,
  });

  final String title;
  final String actionLabel;
  final VoidCallback onAction;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      children: [
        Expanded(
          child: Text(title, style: theme.textTheme.titleLarge),
        ),
        TextButton(
          onPressed: onAction,
          child: Text(actionLabel),
        ),
      ],
    );
  }
}

class _StatTile extends StatelessWidget {
  const _StatTile({
    required this.label,
    required this.value,
    required this.icon,
    required this.color,
  });

  final String label;
  final String value;
  final IconData icon;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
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
              style: theme.textTheme.labelSmall?.copyWith(
                color: scheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
