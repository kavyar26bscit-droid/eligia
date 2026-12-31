import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../models/opportunity.dart';
import '../state/eligia_state.dart';

class AdminDashboardScreen extends StatefulWidget {
  const AdminDashboardScreen({
    super.key,
    required this.state,
  });

  final EligiaState state;

  @override
  State<AdminDashboardScreen> createState() => _AdminDashboardScreenState();
}

class _AdminDashboardScreenState extends State<AdminDashboardScreen> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _openEditor({Opportunity? existing}) async {
    final isEditing = existing != null;
    final titleCtrl = TextEditingController(text: existing?.title ?? '');
    final providerCtrl = TextEditingController(text: existing?.provider ?? '');
    final benefitCtrl = TextEditingController(
      text: existing?.benefitHighlight ?? '₹50,000 / year',
    );
    final summaryCtrl = TextEditingController(
      text: existing?.summary ?? '',
    );
    final regionCtrl = TextEditingController(
      text: existing?.criteria.regionLabel ?? 'All India',
    );
    final maxIncomeCtrl = TextEditingController(
      text: existing?.criteria.maxAnnualIncome?.toString() ?? '',
    );
    final minScoreCtrl = TextEditingController(
      text: existing?.criteria.minAcademicScore.toStringAsFixed(0) ?? '60',
    );
    final daysCtrl = TextEditingController(
      text: (existing?.daysRemaining ?? 30).clamp(1, 365).toString(),
    );

    var category = existing?.category ?? OpportunityCategory.scholarship;
    var isFeatured = existing?.isFeatured ?? false;
    final formKey = GlobalKey<FormState>();

    final saved = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      showDragHandle: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (sheetCtx) {
        return StatefulBuilder(
          builder: (ctx, setSheetState) {
            return Padding(
              padding: EdgeInsets.fromLTRB(
                20,
                4,
                20,
                MediaQuery.of(ctx).viewInsets.bottom + 24,
              ),
              child: Form(
                key: formKey,
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        isEditing ? 'Edit Scholarship' : 'Add Scholarship',
                        style: Theme.of(ctx).textTheme.headlineSmall,
                      ),
                      const SizedBox(height: 14),
                      TextFormField(
                        controller: titleCtrl,
                        validator: (v) =>
                            (v?.trim() ?? '').isEmpty ? 'Required' : null,
                        decoration: const InputDecoration(
                          labelText: 'Scholarship Title',
                          prefixIcon: Icon(Icons.school_outlined),
                        ),
                      ),
                      const SizedBox(height: 12),
                      TextFormField(
                        controller: providerCtrl,
                        validator: (v) =>
                            (v?.trim() ?? '').isEmpty ? 'Required' : null,
                        decoration: const InputDecoration(
                          labelText: 'Provider / Organization',
                          prefixIcon: Icon(Icons.account_balance_outlined),
                        ),
                      ),
                      const SizedBox(height: 12),
                      InputDecorator(
                        decoration: const InputDecoration(
                          labelText: 'Category',
                          prefixIcon: Icon(Icons.category_outlined),
                          contentPadding: EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 6,
                          ),
                        ),
                        child: DropdownButtonHideUnderline(
                          child: DropdownButton<OpportunityCategory>(
                            value: category,
                            isExpanded: true,
                            items: OpportunityCategory.values
                                .map(
                                  (c) => DropdownMenuItem(
                                    value: c,
                                    child: Text(c.label),
                                  ),
                                )
                                .toList(),
                            onChanged: (v) {
                              if (v != null) {
                                setSheetState(() => category = v);
                              }
                            },
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      TextFormField(
                        controller: benefitCtrl,
                        validator: (v) =>
                            (v?.trim() ?? '').isEmpty ? 'Required' : null,
                        decoration: const InputDecoration(
                          labelText: 'Benefit Highlight',
                          hintText: '₹75,000 / year',
                          prefixIcon: Icon(Icons.payments_outlined),
                        ),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(
                            child: TextFormField(
                              controller: regionCtrl,
                              decoration: const InputDecoration(
                                labelText: 'Region',
                              ),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: TextFormField(
                              controller: daysCtrl,
                              keyboardType: TextInputType.number,
                              inputFormatters: [
                                FilteringTextInputFormatter.digitsOnly,
                              ],
                              decoration: const InputDecoration(
                                labelText: 'Days Left',
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(
                            child: TextFormField(
                              controller: maxIncomeCtrl,
                              keyboardType: TextInputType.number,
                              inputFormatters: [
                                FilteringTextInputFormatter.digitsOnly,
                              ],
                              decoration: const InputDecoration(
                                labelText: 'Max Income (opt)',
                              ),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: TextFormField(
                              controller: minScoreCtrl,
                              keyboardType: TextInputType.number,
                              inputFormatters: [
                                FilteringTextInputFormatter.digitsOnly,
                              ],
                              decoration: const InputDecoration(
                                labelText: 'Min Score %',
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      TextFormField(
                        controller: summaryCtrl,
                        maxLines: 2,
                        decoration: const InputDecoration(
                          labelText: 'Summary',
                        ),
                      ),
                      SwitchListTile(
                        contentPadding: EdgeInsets.zero,
                        title: const Text('Mark as Featured'),
                        value: isFeatured,
                        onChanged: (v) => setSheetState(() => isFeatured = v),
                      ),
                      const SizedBox(height: 10),
                      FilledButton.icon(
                        onPressed: () {
                          if (!(formKey.currentState?.validate() ?? false)) {
                            return;
                          }
                          final days =
                              (int.tryParse(daysCtrl.text.trim()) ?? 30)
                                  .clamp(1, 365);
                          final minScore =
                              (double.tryParse(minScoreCtrl.text.trim()) ?? 0)
                                  .clamp(0, 100)
                                  .toDouble();
                          final maxIncomeText = maxIncomeCtrl.text.trim();
                          final maxIncome = maxIncomeText.isEmpty
                              ? null
                              : int.tryParse(maxIncomeText);

                          final now = DateTime.now();
                          final opp = Opportunity(
                            id: existing?.id ??
                                'admin-${now.millisecondsSinceEpoch}',
                            title: titleCtrl.text.trim(),
                            provider: providerCtrl.text.trim(),
                            category: category,
                            benefitHighlight: benefitCtrl.text.trim(),
                            summary: summaryCtrl.text.trim().isEmpty
                                ? 'Scholarship opportunity added via Admin Dashboard.'
                                : summaryCtrl.text.trim(),
                            deadline:
                                DateTime(now.year, now.month, now.day + days),
                            criteria: EligibilityCriteria(
                              allowedEducation:
                                  existing?.criteria.allowedEducation ??
                                      const [EducationLevel.undergraduate],
                              maxAnnualIncome: maxIncome,
                              minAge: existing?.criteria.minAge ?? 16,
                              maxAge: existing?.criteria.maxAge ?? 30,
                              minAcademicScore: minScore,
                              regionLabel: regionCtrl.text.trim().isEmpty
                                  ? 'All India'
                                  : regionCtrl.text.trim(),
                            ),
                            documents: existing?.documents ??
                                const [
                                  'Latest marksheet',
                                  'Government photo ID',
                                  'Bonafide letter',
                                ],
                            tags: existing?.tags ??
                                [category.label, 'Admin Added'],
                            applyUrlLabel: existing?.applyUrlLabel ??
                                'Official Portal',
                            isFeatured: isFeatured,
                          );

                          if (isEditing) {
                            widget.state.updateOpportunity(opp);
                          } else {
                            widget.state.addOpportunity(opp);
                          }
                          Navigator.of(ctx).pop(true);
                        },
                        icon: Icon(
                          isEditing ? Icons.save_rounded : Icons.add_rounded,
                        ),
                        label: Text(
                          isEditing ? 'Update Scholarship' : 'Add Scholarship',
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
    ).whenComplete(() {
      titleCtrl.dispose();
      providerCtrl.dispose();
      benefitCtrl.dispose();
      summaryCtrl.dispose();
      regionCtrl.dispose();
      maxIncomeCtrl.dispose();
      minScoreCtrl.dispose();
      daysCtrl.dispose();
    });

    if ((saved ?? false) && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          behavior: SnackBarBehavior.floating,
          content: Text(
            isEditing ? 'Scholarship updated.' : 'New scholarship added.',
          ),
        ),
      );
    }
  }

  Future<void> _confirmDelete(Opportunity opp) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogCtx) => AlertDialog(
        title: const Text('Delete Scholarship'),
        content: Text('Are you sure you want to remove "${opp.title}"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogCtx).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogCtx).pop(true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
    if ((confirmed ?? false) && mounted) {
      widget.state.deleteOpportunity(opp.id);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          behavior: SnackBarBehavior.floating,
          content: Text('Removed "${opp.title}".'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return ListenableBuilder(
      listenable: widget.state,
      builder: (context, _) {
        final query = _searchController.text.trim().toLowerCase();
        final all = widget.state.opportunities;
        final filtered = query.isEmpty
            ? all
            : all
                .where(
                  (o) =>
                      o.title.toLowerCase().contains(query) ||
                      o.provider.toLowerCase().contains(query) ||
                      o.category.label.toLowerCase().contains(query),
                )
                .toList();

        final featuredCount = all.where((o) => o.isFeatured).length;
        final closingCount = all.where((o) => o.isClosingSoon).length;

        return Scaffold(
          appBar: AppBar(
            title: const Text('Admin Dashboard'),
          ),
          floatingActionButton: FloatingActionButton.extended(
            onPressed: () => _openEditor(),
            icon: const Icon(Icons.add_rounded),
            label: const Text('Add Scholarship'),
          ),
          body: ListView(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 96),
            children: [
              Row(
                children: [
                  Expanded(
                    child: _AdminKpi(
                      label: 'Total',
                      value: '${all.length}',
                      color: scheme.primary,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: _AdminKpi(
                      label: 'Featured',
                      value: '$featuredCount',
                      color: scheme.secondary,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: _AdminKpi(
                      label: 'Closing Soon',
                      value: '$closingCount',
                      color: scheme.tertiary,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              TextField(
                controller: _searchController,
                onChanged: (_) => setState(() {}),
                decoration: const InputDecoration(
                  hintText: 'Filter scholarships to edit or delete...',
                  prefixIcon: Icon(Icons.search_rounded),
                ),
              ),
              const SizedBox(height: 14),
              ...filtered.map(
                (opp) => Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Card(
                    child: ListTile(
                      title: Text(
                        opp.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      subtitle: Text(
                        '${opp.category.label} · ${opp.benefitHighlight} · ${opp.provider}',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            tooltip: 'Edit scholarship',
                            icon: Icon(
                              Icons.edit_outlined,
                              color: scheme.primary,
                            ),
                            onPressed: () => _openEditor(existing: opp),
                          ),
                          IconButton(
                            tooltip: 'Delete scholarship',
                            icon: Icon(
                              Icons.delete_outline_rounded,
                              color: scheme.error,
                            ),
                            onPressed: () => _confirmDelete(opp),
                          ),
                        ],
                      ),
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

class _AdminKpi extends StatelessWidget {
  const _AdminKpi({
    required this.label,
    required this.value,
    required this.color,
  });

  final String label;
  final String value;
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
            Text(
              value,
              style: theme.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w800,
                color: color,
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
