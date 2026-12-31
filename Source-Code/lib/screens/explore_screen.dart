import 'package:flutter/material.dart';

import '../data/profile_options.dart';
import '../models/opportunity.dart';
import '../services/scholarship_search_service.dart';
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
  EducationLevel? _selectedEducation;
  String? _selectedState;
  int? _selectedIncomeCap;
  bool _noIncomeCapOnly = false;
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
      _selectedEducation = null;
      _selectedState = null;
      _selectedIncomeCap = null;
      _noIncomeCapOnly = false;
      _eligibleOnly = false;
      _searchController.text = widget.initialQuery ?? '';
    }
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _resetAll() {
    _searchController.clear();
    setState(() {
      _selectedCategory = null;
      _selectedEducation = null;
      _selectedState = null;
      _selectedIncomeCap = null;
      _noIncomeCapOnly = false;
      _eligibleOnly = false;
    });
  }

  Future<void> _pickState() async {
    final options = ['All States', ...ProfileOptions.states];
    final chosen = await showModalBottomSheet<String>(
      context: context,
      useSafeArea: true,
      showDragHandle: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) {
        return ListView.builder(
          itemCount: options.length,
          itemBuilder: (context, index) {
            final item = options[index];
            final isSelected = (_selectedState ?? 'All States') == item;
            return ListTile(
              title: Text(item),
              trailing: isSelected ? const Icon(Icons.check_rounded) : null,
              onTap: () => Navigator.of(ctx).pop(item),
            );
          },
        );
      },
    );
    if (chosen != null) {
      setState(() {
        _selectedState = chosen == 'All States' ? null : chosen;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final query = _searchController.text;

    final filtered = ScholarshipSearchService.search(
      opportunities: widget.state.rankedOpportunities,
      query: query,
      state: _selectedState,
      educationLevel: _selectedEducation,
      category: _selectedCategory,
      maxIncomeCap: _selectedIncomeCap,
      noIncomeCapOnly: _noIncomeCapOnly,
      isEligible: _eligibleOnly
          ? (opp) => widget.state.evaluate(opp).isEligible
          : null,
    );

    final hasActiveFilters = query.trim().isNotEmpty ||
        _selectedCategory != null ||
        _selectedEducation != null ||
        _selectedState != null ||
        _selectedIncomeCap != null ||
        _noIncomeCapOnly ||
        _eligibleOnly;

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
                  'Search by scholarship name, state, or education level.',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: 14),
                TextField(
                  controller: _searchController,
                  onChanged: (_) => setState(() {}),
                  decoration: InputDecoration(
                    hintText: 'Search scholarships by name, provider, or tag...',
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
          // Category + State + Eligible filter strip
          SizedBox(
            height: 44,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              children: [
                Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ActionChip(
                    avatar: Icon(
                      Icons.location_on_outlined,
                      size: 16,
                      color: _selectedState != null
                          ? scheme.primary
                          : scheme.onSurfaceVariant,
                    ),
                    label: Text(_selectedState ?? 'All States'),
                    onPressed: _pickState,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ActionChip(
                    avatar: Icon(
                      Icons.payments_outlined,
                      size: 16,
                      color: (_selectedIncomeCap != null || _noIncomeCapOnly)
                          ? scheme.primary
                          : scheme.onSurfaceVariant,
                    ),
                    label: Text(
                      _noIncomeCapOnly
                          ? 'No Income Cap'
                          : _selectedIncomeCap != null
                              ? 'Income ≤ ₹${(_selectedIncomeCap! / 100000).toStringAsFixed(0)}L'
                              : 'All Incomes',
                    ),
                    onPressed: () async {
                      final options = <(String, int?, bool)>[
                        ('All Incomes', null, false),
                        ('Up to ₹4 Lakh', 400000, false),
                        ('Up to ₹6 Lakh', 600000, false),
                        ('Up to ₹10 Lakh', 1000000, false),
                        ('No Income Cap', null, true),
                      ];
                      final picked = await showModalBottomSheet<(String, int?, bool)>(
                        context: context,
                        useSafeArea: true,
                        showDragHandle: true,
                        shape: const RoundedRectangleBorder(
                          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
                        ),
                        builder: (ctx) => ListView(
                          shrinkWrap: true,
                          children: options
                              .map(
                                (opt) => ListTile(
                                  title: Text(opt.$1),
                                  onTap: () => Navigator.of(ctx).pop(opt),
                                ),
                              )
                              .toList(),
                        ),
                      );
                      if (picked != null) {
                        setState(() {
                          _selectedIncomeCap = picked.$2;
                          _noIncomeCapOnly = picked.$3;
                        });
                      }
                    },
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: FilterChip(
                    selected: _eligibleOnly,
                    avatar: Icon(
                      Icons.verified_rounded,
                      size: 16,
                      color: _eligibleOnly
                          ? scheme.onPrimaryContainer
                          : scheme.secondary,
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
          const SizedBox(height: 8),
          // Education Level filter strip
          SizedBox(
            height: 40,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              children: [
                Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ChoiceChip(
                    selected: _selectedEducation == null,
                    label: const Text('All Levels'),
                    onSelected: (_) => setState(() => _selectedEducation = null),
                  ),
                ),
                ...EducationLevel.values.map(
                  (level) => Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: ChoiceChip(
                      selected: _selectedEducation == level,
                      label: Text(level.label),
                      onSelected: (_) => setState(
                        () => _selectedEducation =
                            _selectedEducation == level ? null : level,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 10, 16, 6),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    '${filtered.length} ${filtered.length == 1 ? 'opportunity' : 'opportunities'} found',
                    style: theme.textTheme.labelMedium?.copyWith(
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
                ),
                if (hasActiveFilters)
                  TextButton(
                    onPressed: _resetAll,
                    child: const Text('Clear all'),
                  ),
              ],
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
                            onPressed: _resetAll,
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
