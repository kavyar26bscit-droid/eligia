import 'package:flutter/material.dart';

import '../models/opportunity.dart';
import '../state/eligia_state.dart';
import '../widgets/opportunity_card.dart';
import '../widgets/status_badge.dart';
import 'opportunity_detail_sheet.dart';

enum _SavedFilter {
  all('All'),
  favorites('Favorites'),
  pending('Pending'),
  submitted('Submitted'),
  approved('Approved'),
  rejected('Rejected');

  const _SavedFilter(this.label);

  final String label;
}

class SavedScreen extends StatefulWidget {
  const SavedScreen({
    super.key,
    required this.state,
    required this.onExplore,
  });

  final EligiaState state;
  final VoidCallback onExplore;

  @override
  State<SavedScreen> createState() => _SavedScreenState();
}

class _SavedScreenState extends State<SavedScreen> {
  final TextEditingController _searchController = TextEditingController();
  _SavedFilter _filter = _SavedFilter.all;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = widget.state;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final saved = state.savedOpportunities;

    final pendingCount = saved
        .where((o) => state.statusOf(o.id) == ApplicationStatus.pending)
        .length;
    final submittedCount = saved
        .where((o) => state.statusOf(o.id) == ApplicationStatus.submitted)
        .length;
    final approvedCount = saved
        .where((o) => state.statusOf(o.id) == ApplicationStatus.approved)
        .length;
    final rejectedCount = saved
        .where((o) => state.statusOf(o.id) == ApplicationStatus.rejected)
        .length;

    final query = _searchController.text.trim().toLowerCase();
    final filtered = saved.where((opp) {
      final status = state.statusOf(opp.id) ?? ApplicationStatus.pending;
      final matchesFilter = switch (_filter) {
        _SavedFilter.all => true,
        _SavedFilter.favorites => state.isFavorite(opp.id),
        _SavedFilter.pending => status == ApplicationStatus.pending,
        _SavedFilter.submitted => status == ApplicationStatus.submitted,
        _SavedFilter.approved => status == ApplicationStatus.approved,
        _SavedFilter.rejected => status == ApplicationStatus.rejected,
      };
      if (!matchesFilter) return false;
      if (query.isEmpty) return true;
      return opp.title.toLowerCase().contains(query) ||
          opp.provider.toLowerCase().contains(query);
    }).toList();

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 28),
        children: [
          Text('Saved & Tracker', style: theme.textTheme.headlineMedium),
          const SizedBox(height: 4),
          Text(
            'Bookmark favorite opportunities and track your application status.',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: scheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 16),

          Row(
            children: [
              Expanded(
                child: _TrackerCountCard(
                  label: 'Pending',
                  count: pendingCount,
                  color: scheme.tertiary,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _TrackerCountCard(
                  label: 'Submitted',
                  count: submittedCount,
                  color: scheme.primary,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _TrackerCountCard(
                  label: 'Approved',
                  count: approvedCount,
                  color: scheme.secondary,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _TrackerCountCard(
                  label: 'Rejected',
                  count: rejectedCount,
                  color: scheme.error,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          if (saved.isNotEmpty) ...[
            TextField(
              controller: _searchController,
              onChanged: (_) => setState(() {}),
              decoration: InputDecoration(
                hintText: 'Search saved scholarships...',
                prefixIcon: const Icon(Icons.search_rounded),
                suffixIcon: query.isNotEmpty
                    ? IconButton(
                        tooltip: 'Clear search',
                        onPressed: () {
                          _searchController.clear();
                          setState(() {});
                        },
                        icon: const Icon(Icons.close_rounded),
                      )
                    : null,
              ),
            ),
            const SizedBox(height: 10),
            SizedBox(
              height: 42,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: _SavedFilter.values.length,
                separatorBuilder: (_, __) => const SizedBox(width: 8),
                itemBuilder: (context, index) {
                  final f = _SavedFilter.values[index];
                  return ChoiceChip(
                    selected: _filter == f,
                    label: Text(f.label),
                    onSelected: (_) => setState(() => _filter = f),
                  );
                },
              ),
            ),
            const SizedBox(height: 14),
          ],

          if (saved.isEmpty)
            Card(
              child: Padding(
                padding: const EdgeInsets.all(28),
                child: Column(
                  children: [
                    Icon(
                      Icons.bookmark_add_outlined,
                      size: 48,
                      color: scheme.onSurfaceVariant,
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'No saved opportunities yet',
                      style: theme.textTheme.titleMedium,
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Bookmark scholarships, grants, or schemes to track them here.',
                      textAlign: TextAlign.center,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: 16),
                    FilledButton.icon(
                      onPressed: widget.onExplore,
                      icon: const Icon(Icons.explore_rounded),
                      label: const Text('Explore Catalog'),
                    ),
                  ],
                ),
              ),
            )
          else if (filtered.isEmpty)
            Card(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  children: [
                    Icon(
                      Icons.filter_alt_off_rounded,
                      size: 40,
                      color: scheme.onSurfaceVariant,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'No saved items match this filter',
                      style: theme.textTheme.titleSmall,
                    ),
                    const SizedBox(height: 8),
                    TextButton(
                      onPressed: () {
                        _searchController.clear();
                        setState(() => _filter = _SavedFilter.all);
                      },
                      child: const Text('Show all saved'),
                    ),
                  ],
                ),
              ),
            )
          else
            ...filtered.map((opp) {
              final status = state.statusOf(opp.id) ?? ApplicationStatus.pending;
              final isFav = state.isFavorite(opp.id);
              return Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Column(
                  children: [
                    OpportunityCard(
                      opportunity: opp,
                      result: state.evaluate(opp),
                      isSaved: true,
                      statusBadge: ApplicationStatusBadge(status: status),
                      onToggleSave: () => state.toggleSaved(opp.id),
                      onTap: () => showOpportunityDetailSheet(
                        context,
                        opportunity: opp,
                        state: state,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        TextButton.icon(
                          onPressed: () => state.toggleFavorite(opp.id),
                          icon: Icon(
                            isFav
                                ? Icons.star_rounded
                                : Icons.star_border_rounded,
                            size: 18,
                            color: isFav
                                ? scheme.tertiary
                                : scheme.onSurfaceVariant,
                          ),
                          label: Text(isFav ? 'Favorited' : 'Favorite'),
                        ),
                        const SizedBox(width: 4),
                        TextButton.icon(
                          onPressed: () => state.cycleApplicationStatus(opp.id),
                          icon: const Icon(Icons.sync_rounded, size: 16),
                          label: Text('Move to ${status.next.label}'),
                        ),
                      ],
                    ),
                  ],
                ),
              );
            }),
        ],
      ),
    );
  }
}

class _TrackerCountCard extends StatelessWidget {
  const _TrackerCountCard({
    required this.label,
    required this.count,
    required this.color,
  });

  final String label;
  final int count;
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
            Container(
              width: 10,
              height: 10,
              decoration: BoxDecoration(color: color, shape: BoxShape.circle),
            ),
            const SizedBox(height: 10),
            Text(
              '$count',
              style: theme.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w800,
              ),
            ),
            Text(
              label,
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
