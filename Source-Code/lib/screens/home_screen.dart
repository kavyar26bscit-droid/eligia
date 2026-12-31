import 'package:flutter/material.dart';

import '../data/home_sections.dart';
import '../models/home_section.dart';
import '../models/opportunity.dart';
import '../services/deadline_reminder_service.dart';
import '../services/recommendation_engine.dart';
import '../state/eligia_state.dart';
import '../theme/eligia_colors.dart';
import '../widgets/auth/account_sheet.dart';
import '../widgets/home/document_checklist_sheet.dart';
import '../widgets/home/government_services_section.dart';
import '../widgets/home/quick_access_section.dart';
import '../widgets/home/scholarship_categories_section.dart';
import '../widgets/home/service_detail_sheet.dart';
import '../widgets/opportunity_card.dart';
import '../widgets/score_ring.dart';
import 'application_guide_screen.dart';
import 'assistant_screen.dart';
import 'dashboard_screen.dart';
import 'document_vault_screen.dart';
import 'government_services_screen.dart';
import 'notifications_screen.dart';
import 'opportunity_detail_sheet.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({
    super.key,
    required this.state,
    required this.onExploreFilter,
    required this.onOpenChecker,
    required this.onOpenSaved,
    this.onOpenProfile,
    this.onSignOut,
  });

  final EligiaState state;
  final void Function(OpportunityCategory? category, String? query) onExploreFilter;
  final VoidCallback onOpenChecker;
  final VoidCallback onOpenSaved;
  final VoidCallback? onOpenProfile;
  final VoidCallback? onSignOut;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final GlobalKey _deadlinesKey = GlobalKey();

  void _handleQuickAccess(QuickAccessItem item) {
    switch (item.id) {
      case 'checker':
        widget.onOpenChecker();
      case 'saved':
        widget.onOpenSaved();
      case 'documents':
        Navigator.of(context).push(
          MaterialPageRoute<void>(
            builder: (_) => DocumentVaultScreen(state: widget.state),
          ),
        );
      case 'deadlines':
        final ctx = _deadlinesKey.currentContext;
        if (ctx != null) {
          Scrollable.ensureVisible(
            ctx,
            duration: const Duration(milliseconds: 450),
            curve: Curves.easeOutCubic,
          );
        } else {
          widget.onExploreFilter(null, null);
        }
    }
  }

  int _countForCategory(ScholarshipCategoryItem item) {
    return widget.state.opportunities.where((opp) {
      if (item.categoryFilter != null && opp.category != item.categoryFilter) {
        return false;
      }
      if (item.searchKeyword != null) {
        final kw = item.searchKeyword!.toLowerCase();
        final haystack = [
          opp.title,
          opp.category.label,
          ...opp.tags,
        ].join(' ').toLowerCase();
        return haystack.contains(kw);
      }
      return true;
    }).length;
  }

  @override
  Widget build(BuildContext context) {
    final state = widget.state;
    final s = state.strings;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;

    final ranked = state.rankedOpportunities;
    final topMatches = ranked.take(4).toList();
    final recommendations = RecommendationEngine.recommend(
      profile: state.profile,
      opportunities: state.opportunities,
      limit: 3,
    );
    final closingSoon = state.closingSoonOpportunities.take(3).toList();
    final deadlineAlerts = DeadlineReminderService.getAlerts(
      opportunities: state.opportunities,
    );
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
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: isDark
                        ? EligiaColors.heroGradientDark
                        : EligiaColors.heroGradientLight,
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(12),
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
                    s.appTagline,
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: state.toggleLanguage,
              style: TextButton.styleFrom(
                visualDensity: VisualDensity.compact,
                padding: const EdgeInsets.symmetric(horizontal: 8),
                minimumSize: const Size(0, 32),
              ),
              child: Text(
                state.language.next.shortLabel,
                style: theme.textTheme.labelMedium?.copyWith(
                  color: scheme.primary,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
            IconButton(
              tooltip: 'Notifications',
              onPressed: () => Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => NotificationsScreen(state: state),
                ),
              ),
              icon: Badge(
                isLabelVisible: state.unreadNotificationCount > 0,
                label: Text('${state.unreadNotificationCount}'),
                child: const Icon(Icons.notifications_outlined),
              ),
            ),
            IconButton(
              tooltip: 'Search opportunities',
              onPressed: () => widget.onExploreFilter(null, null),
              icon: const Icon(Icons.search_rounded),
            ),
            IconButton(
              tooltip: 'Switch theme (${state.themeMode.name})',
              onPressed: state.cycleThemeMode,
              icon: Icon(switch (state.themeMode) {
                ThemeMode.system => Icons.brightness_auto_rounded,
                ThemeMode.light => Icons.light_mode_rounded,
                ThemeMode.dark => Icons.dark_mode_rounded,
              }),
            ),
            Padding(
              padding: const EdgeInsets.only(right: 10, left: 2),
              child: GestureDetector(
                onTap: () => showAccountSheet(
                  context,
                  state: state,
                  onSignOut: widget.onSignOut ?? state.logout,
                  onEditProfile: widget.onOpenProfile,
                ),
                child: CircleAvatar(
                  radius: 16,
                  backgroundColor: scheme.primaryContainer,
                  child: Text(
                    state.currentUser?.initials ?? 'G',
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: scheme.onPrimaryContainer,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(16, 6, 16, 32),
          sliver: SliverList.list(
            children: [
              // Greeting
              Text(
                s.greeting(state.profile.firstName),
                style: theme.textTheme.headlineMedium,
              ),
              const SizedBox(height: 4),
              Text(
                s.homeSubtitle,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: scheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 16),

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
                                child: Text(
                                  s.eligibilityReadiness,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 10.5,
                                    fontWeight: FontWeight.w700,
                                    letterSpacing: 0.9,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 12),
                              Text(
                                s.strongMatchesReady(eligibleCount),
                                style: theme.textTheme.titleLarge?.copyWith(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                '${state.profile.educationLevel.label} · '
                                '${state.profile.formattedLocation}',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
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
                            onPressed: widget.onOpenChecker,
                            icon: const Icon(Icons.tune_rounded, size: 18),
                            label: Text(s.updateProfile),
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
                            onPressed: () => widget.onExploreFilter(null, null),
                            icon: const Icon(Icons.explore_outlined, size: 18),
                            label: Text(s.browseAll),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 22),

              // Deadline Reminder Alert Banner
              if (deadlineAlerts.isNotEmpty) ...[
                Card(
                  color: scheme.tertiaryContainer.withValues(alpha: 0.75),
                  child: ListTile(
                    leading: Icon(
                      Icons.notifications_active_rounded,
                      color: scheme.onTertiaryContainer,
                    ),
                    title: Text(
                      '${deadlineAlerts.length} Deadline ${deadlineAlerts.length == 1 ? 'Reminder' : 'Reminders'}',
                      style: theme.textTheme.titleSmall?.copyWith(
                        color: scheme.onTertiaryContainer,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    subtitle: Text(
                      deadlineAlerts.first.message,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: scheme.onTertiaryContainer,
                      ),
                    ),
                    trailing: TextButton(
                      onPressed: () {
                        final ctx = _deadlinesKey.currentContext;
                        if (ctx != null) {
                          Scrollable.ensureVisible(
                            ctx,
                            duration: const Duration(milliseconds: 400),
                            curve: Curves.easeOutCubic,
                          );
                        }
                      },
                      child: const Text('View'),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
              ],

              // Quick-Access Options
              _SectionTitle(
                title: s.quickAccess,
                subtitle: s.quickAccessSubtitle,
              ),
              const SizedBox(height: 12),
              QuickAccessSection(
                items: HomeSectionsData.quickAccessItems,
                onItemTap: _handleQuickAccess,
              ),
              const SizedBox(height: 16),

              // Scholarships & Recommendations Dashboard Card
              Card(
                clipBehavior: Clip.antiAlias,
                child: InkWell(
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => DashboardScreen(state: state),
                    ),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      children: [
                        Container(
                          width: 44,
                          height: 44,
                          decoration: BoxDecoration(
                            color: scheme.primaryContainer,
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: Icon(
                            Icons.dashboard_customize_rounded,
                            color: scheme.onPrimaryContainer,
                          ),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                s.dashboardTitle,
                                style: theme.textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              Text(
                                s.dashboardSubtitle,
                                style: theme.textTheme.bodySmall?.copyWith(
                                  color: scheme.onSurfaceVariant,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Icon(
                          Icons.arrow_forward_ios_rounded,
                          size: 16,
                          color: scheme.primary,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 10),

              // AI Scholarship Assistant Card
              Card(
                clipBehavior: Clip.antiAlias,
                child: InkWell(
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => AssistantScreen(state: state),
                    ),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      children: [
                        Container(
                          width: 44,
                          height: 44,
                          decoration: BoxDecoration(
                            color: scheme.secondaryContainer,
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: Icon(
                            Icons.auto_awesome_rounded,
                            color: scheme.onSecondaryContainer,
                          ),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                s.assistantTitle,
                                style: theme.textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              Text(
                                s.assistantSubtitle,
                                style: theme.textTheme.bodySmall?.copyWith(
                                  color: scheme.onSurfaceVariant,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Icon(
                          Icons.arrow_forward_ios_rounded,
                          size: 16,
                          color: scheme.secondary,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 10),

              // Step-by-Step Application Guide Card
              Card(
                clipBehavior: Clip.antiAlias,
                child: InkWell(
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => const ApplicationGuideScreen(),
                    ),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      children: [
                        Container(
                          width: 44,
                          height: 44,
                          decoration: BoxDecoration(
                            color: scheme.tertiaryContainer,
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: Icon(
                            Icons.menu_book_rounded,
                            color: scheme.onTertiaryContainer,
                          ),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                s.guideTitle,
                                style: theme.textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              Text(
                                s.guideSubtitle,
                                style: theme.textTheme.bodySmall?.copyWith(
                                  color: scheme.onSurfaceVariant,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Icon(
                          Icons.arrow_forward_ios_rounded,
                          size: 16,
                          color: scheme.tertiary,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 24),

              // Scholarship Categories
              _SectionHeader(
                title: s.scholarshipCategories,
                subtitle: s.scholarshipCategoriesSubtitle,
                actionLabel: s.seeAll,
                onAction: () => widget.onExploreFilter(null, null),
              ),
              const SizedBox(height: 12),
              ScholarshipCategoriesSection(
                categories: HomeSectionsData.scholarshipCategories,
                countFor: _countForCategory,
                onCategoryTap: (item) => widget.onExploreFilter(
                  item.categoryFilter,
                  item.searchKeyword,
                ),
              ),
              const SizedBox(height: 26),

              // Government Services
              _SectionHeader(
                title: s.governmentServices,
                subtitle: s.governmentServicesSubtitle,
                actionLabel: s.seeAll,
                onAction: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => GovernmentServicesScreen(state: state),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              GovernmentServicesSection(
                services: HomeSectionsData.governmentServices,
                onServiceTap: (service) => showGovernmentServiceSheet(
                  context,
                  service: service,
                ),
              ),
              const SizedBox(height: 26),

              // Quick stats row
              Row(
                children: [
                  Expanded(
                    child: _StatTile(
                      label: s.statEligible,
                      value: '$eligibleCount',
                      icon: Icons.verified_rounded,
                      color: scheme.secondary,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _StatTile(
                      label: s.statClosingSoon,
                      value: '${state.closingSoonOpportunities.length}',
                      icon: Icons.schedule_rounded,
                      color: scheme.tertiary,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _StatTile(
                      label: s.statSaved,
                      value: '${state.savedOpportunities.length}',
                      icon: Icons.bookmark_rounded,
                      color: scheme.primary,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 26),

              // Top Matches Carousel
              _SectionHeader(
                title: s.topMatches,
                subtitle: s.topMatchesSubtitle,
                actionLabel: s.explore,
                onAction: () => widget.onExploreFilter(null, null),
              ),
              const SizedBox(height: 12),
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
              const SizedBox(height: 26),

              // Closing Soon
              Container(
                key: _deadlinesKey,
                child: _SectionHeader(
                  title: s.closingSoon,
                  subtitle: s.closingSoonSubtitle,
                  actionLabel: s.viewAll,
                  onAction: () => widget.onExploreFilter(null, null),
                ),
              ),
              const SizedBox(height: 12),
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
              const SizedBox(height: 16),

              // Suggested Scholarships for Student
              _SectionHeader(
                title: s.suggestedScholarships,
                subtitle: s.suggestedSubtitle(state.profile.firstName),
                actionLabel: s.dashboard,
                onAction: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => DashboardScreen(state: state),
                  ),
                ),
              ),
              const SizedBox(height: 10),
              ...recommendations.map(
                (rec) => Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Card(
                    clipBehavior: Clip.antiAlias,
                    child: ListTile(
                      onTap: () => showOpportunityDetailSheet(
                        context,
                        opportunity: rec.opportunity,
                        state: state,
                      ),
                      leading: CircleAvatar(
                        backgroundColor: scheme.secondaryContainer,
                        child: Text(
                          '${rec.result.score}%',
                          style: theme.textTheme.labelSmall?.copyWith(
                            color: scheme.onSecondaryContainer,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                      title: Text(
                        rec.opportunity.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      subtitle: Text(
                        rec.reasons.join(' · '),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      trailing: const Icon(Icons.chevron_right_rounded),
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

class _SectionTitle extends StatelessWidget {
  const _SectionTitle({
    required this.title,
    this.subtitle,
  });

  final String title;
  final String? subtitle;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: theme.textTheme.titleLarge),
        if (subtitle != null) ...[
          const SizedBox(height: 2),
          Text(
            subtitle!,
            style: theme.textTheme.bodySmall?.copyWith(
              color: scheme.onSurfaceVariant,
            ),
          ),
        ],
      ],
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({
    required this.title,
    this.subtitle,
    required this.actionLabel,
    required this.onAction,
  });

  final String title;
  final String? subtitle;
  final String actionLabel;
  final VoidCallback onAction;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Expanded(
          child: _SectionTitle(title: title, subtitle: subtitle),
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
