import 'package:flutter/material.dart';

import '../models/opportunity.dart';
import '../state/eligia_state.dart';
import '../widgets/opportunity_card.dart';
import 'opportunity_detail_sheet.dart';

class ExploreScreen extends StatefulWidget {
  const ExploreScreen({
    super.key,
    required this.state,
    this.initialCategory,
    this.initialQuery,
    this.filterRequestId = 0,
  });

  final EligiaState state;
  final OpportunityCategory? initialCategory;
  final String? initialQuery;
  final int filterRequestId;

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  final TextEditingController _searchController = TextEditingController();
  OpportunityCategory? _selectedCategory;
  bool _eligibleOnly = false;

  @override
  void initState() {
    super.initState();
    _selectedCategory = widget.initialCategory;
    if (widget.initialQuery != null && widget.initialQuery!.isNotEmpty) {
      _searchController.text = widget.initialQuery!;
    }
  }

  @override
  void didUpdateWidget(covariant ExploreScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.filterRequestId != oldWidget.filterRequestId) {
      _selectedCategory = widget.initialCategory;
      _eligibleOnly = false;
      _searchController.text = widget.initialQuery ?? '';
    }
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final query = _searchController.text.trim().toLowerCase();

    final filtered = widget.state.rankedOpportunities.where((opp) {
      if (_selectedCategory != null && opp.category != _selectedCategory) {
        return false;
      }
      if (_eligibleOnly && !widget.state.evaluate(opp).isEligible) {
        return false;
      }
      if (query.isNotEmpty) {
        final haystack = [
          opp.title,
          opp.provider,
          opp.category.label,
          opp.benefitHighlight,
          ...opp.tags,
        ].join(' ').toLowerCase();
        return haystack.contains(query);
      }
      return true;
    }).toList();

    return SafeArea(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Explore Opportunities', style: theme.textTheme.headlineMedium),
                const SizedBox(height: 4),
                Text(
                  'Ranked live by your Eligia eligibility score.',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: 14),
                TextField(
                  controller: _searchController,
                  onChanged: (_) => setState(() {}),
                  decoration: InputDecoration(
                    hintText: 'Search scholarships, grants, schemes...',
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
              ],
            ),
          ),
          SizedBox(
            height: 44,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              children: [
                Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: FilterChip(
                    selected: _eligibleOnly,
                    avatar: Icon(
                      Icons.verified_rounded,
                      size: 16,
                      color: _eligibleOnly ? scheme.onPrimaryContainer : scheme.secondary,
                    ),
                    label: const Text('Eligible Only'),
                    onSelected: (v) => setState(() => _eligibleOnly = v),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ChoiceChip(
                    selected: _selectedCategory == null,
                    label: const Text('All'),
                    onSelected: (_) => setState(() => _selectedCategory = null),
                  ),
                ),
                ...OpportunityCategory.values.map(
                  (category) => Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: ChoiceChip(
                      selected: _selectedCategory == category,
                      label: Text(category.label),
                      onSelected: (_) => setState(
                        () => _selectedCategory =
                            _selectedCategory == category ? null : category,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
            child: Text(
              '${filtered.length} ${filtered.length == 1 ? 'opportunity' : 'opportunities'} found',
              style: theme.textTheme.labelMedium?.copyWith(
                color: scheme.onSurfaceVariant,
              ),
            ),
          ),
          Expanded(
            child: filtered.isEmpty
                ? Center(
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.search_off_rounded,
                            size: 48,
                            color: scheme.onSurfaceVariant,
                          ),
                          const SizedBox(height: 12),
                          Text(
                            'No matching opportunities',
                            style: theme.textTheme.titleMedium,
                          ),
                          const SizedBox(height: 6),
                          Text(
                            'Try clearing a filter or broadening your search term.',
                            textAlign: TextAlign.center,
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: scheme.onSurfaceVariant,
                            ),
                          ),
                          const SizedBox(height: 16),
                          OutlinedButton(
                            onPressed: () {
                              _searchController.clear();
                              setState(() {
                                _selectedCategory = null;
                                _eligibleOnly = false;
                              });
                            },
                            child: const Text('Reset Filters'),
                          ),
                        ],
                      ),
                    ),
                  )
                : ListView.separated(
                    padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
                    itemCount: filtered.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 12),
                    itemBuilder: (context, index) {
                      final opp = filtered[index];
                      return OpportunityCard(
                        opportunity: opp,
                        result: widget.state.evaluate(opp),
                        isSaved: widget.state.isSaved(opp.id),
                        onToggleSave: () => widget.state.toggleSaved(opp.id),
                        onTap: () => showOpportunityDetailSheet(
                          context,
                          opportunity: opp,
                          state: widget.state,
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
