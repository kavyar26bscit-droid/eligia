import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../models/opportunity.dart';
import '../state/eligia_state.dart';
import '../widgets/score_ring.dart';
import '../widgets/status_badge.dart';

void showOpportunityDetailSheet(
  BuildContext context, {
  required Opportunity opportunity,
  required EligiaState state,
}) {
  showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    showDragHandle: true,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
    ),
    builder: (context) {
      return ListenableBuilder(
        listenable: state,
        builder: (context, _) {
          final theme = Theme.of(context);
          final scheme = theme.colorScheme;
          final result = state.evaluate(opportunity);
          final isSaved = state.isSaved(opportunity.id);
          final status = state.statusOf(opportunity.id);
          final daysLeft = opportunity.daysRemaining;

          return DraggableScrollableSheet(
            expand: false,
            initialChildSize: 0.78,
            minChildSize: 0.5,
            maxChildSize: 0.94,
            builder: (context, controller) {
              return Column(
                children: [
                  Expanded(
                    child: ListView(
                      controller: controller,
                      padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    opportunity.category.label.toUpperCase(),
                                    style: theme.textTheme.labelSmall?.copyWith(
                                      color: scheme.primary,
                                      fontWeight: FontWeight.w800,
                                      letterSpacing: 0.9,
                                    ),
                                  ),
                                  const SizedBox(height: 6),
                                  Text(
                                    opportunity.title,
                                    style: theme.textTheme.headlineSmall,
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    opportunity.provider,
                                    style: theme.textTheme.bodyMedium?.copyWith(
                                      color: scheme.onSurfaceVariant,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 12),
                            ScoreRing(
                              score: result.score,
                              size: 74,
                              strokeWidth: 7,
                              progressColor: result.isEligible
                                  ? scheme.secondary
                                  : scheme.primary,
                              label: 'match',
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: [
                            MatchTierBadge(tier: result.tier, score: result.score),
                            if (status != null) ApplicationStatusBadge(status: status),
                            ActionChip(
                              avatar: Icon(
                                state.hasReminder(opportunity.id)
                                    ? Icons.notifications_active_rounded
                                    : Icons.notifications_none_rounded,
                                size: 16,
                                color: state.hasReminder(opportunity.id)
                                    ? scheme.tertiary
                                    : scheme.onSurfaceVariant,
                              ),
                              label: Text(
                                state.hasReminder(opportunity.id)
                                    ? 'Reminder On'
                                    : 'Remind Me',
                              ),
                              onPressed: () {
                                state.toggleReminder(opportunity.id);
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    behavior: SnackBarBehavior.floating,
                                    content: Text(
                                      state.hasReminder(opportunity.id)
                                          ? 'Deadline reminder enabled for ${opportunity.title}'
                                          : 'Deadline reminder turned off',
                                    ),
                                  ),
                                );
                              },
                            ),
                            Chip(
                              avatar: Icon(
                                Icons.public_rounded,
                                size: 16,
                                color: scheme.onSurfaceVariant,
                              ),
                              label: Text(opportunity.criteria.regionLabel),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: scheme.primaryContainer.withValues(alpha: 0.55),
                            borderRadius: BorderRadius.circular(18),
                          ),
                          child: Row(
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Estimated Benefit',
                                      style: theme.textTheme.labelSmall?.copyWith(
                                        color: scheme.onPrimaryContainer,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      opportunity.benefitHighlight,
                                      style: theme.textTheme.titleMedium?.copyWith(
                                        color: scheme.onPrimaryContainer,
                                        fontWeight: FontWeight.w800,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  Text(
                                    'Deadline',
                                    style: theme.textTheme.labelSmall?.copyWith(
                                      color: scheme.onPrimaryContainer,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    daysLeft <= 0 ? 'Due today' : '$daysLeft days left',
                                    style: theme.textTheme.titleSmall?.copyWith(
                                      color: scheme.onPrimaryContainer,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 20),
                        Text('Overview', style: theme.textTheme.titleMedium),
                        const SizedBox(height: 6),
                        Text(
                          opportunity.summary,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: scheme.onSurfaceVariant,
                          ),
                        ),
                        const SizedBox(height: 20),
                        Text('Eligibility Breakdown', style: theme.textTheme.titleMedium),
                        const SizedBox(height: 10),
                        ...result.matchedCriteria.map(
                          (item) => Padding(
                            padding: const EdgeInsets.only(bottom: 8),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Icon(
                                  Icons.check_circle_rounded,
                                  size: 18,
                                  color: scheme.secondary,
                                ),
                                const SizedBox(width: 10),
                                Expanded(child: Text(item)),
                              ],
                            ),
                          ),
                        ),
                        ...result.unmatchedCriteria.map(
                          (item) => Padding(
                            padding: const EdgeInsets.only(bottom: 8),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Icon(
                                  Icons.error_outline_rounded,
                                  size: 18,
                                  color: scheme.tertiary,
                                ),
                                const SizedBox(width: 10),
                                Expanded(child: Text(item)),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: 20),
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                'Required Documents',
                                style: theme.textTheme.titleMedium,
                              ),
                            ),
                            Text(
                              '${state.checkedDocumentCount(opportunity.id)} / ${opportunity.documents.length} ready',
                              style: theme.textTheme.labelMedium?.copyWith(
                                color: scheme.primary,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(999),
                          child: LinearProgressIndicator(
                            value: opportunity.documents.isEmpty
                                ? 0
                                : state.checkedDocumentCount(opportunity.id) /
                                    opportunity.documents.length,
                            minHeight: 6,
                            backgroundColor: scheme.surfaceContainerHighest,
                            color: scheme.secondary,
                          ),
                        ),
                        const SizedBox(height: 6),
                        ...opportunity.documents.map((doc) {
                          final checked =
                              state.isDocumentChecked(opportunity.id, doc);
                          return CheckboxListTile(
                            value: checked,
                            dense: true,
                            contentPadding: EdgeInsets.zero,
                            controlAffinity: ListTileControlAffinity.leading,
                            title: Text(
                              doc,
                              style: theme.textTheme.bodyMedium?.copyWith(
                                decoration: checked
                                    ? TextDecoration.lineThrough
                                    : null,
                                color: checked
                                    ? scheme.onSurfaceVariant
                                    : scheme.onSurface,
                              ),
                            ),
                            onChanged: (_) => state.toggleDocumentChecked(
                              opportunity.id,
                              doc,
                            ),
                          );
                        }),
                        const SizedBox(height: 20),
                        Text('Application Link', style: theme.textTheme.titleMedium),
                        const SizedBox(height: 10),
                        Card(
                          child: ListTile(
                            leading: Icon(
                              Icons.open_in_new_rounded,
                              color: scheme.primary,
                            ),
                            title: Text(
                              opportunity.applyUrlLabel,
                              style: theme.textTheme.titleSmall?.copyWith(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            subtitle: Text(
                              'https://eligia.app/apply/${opportunity.id}',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            trailing: IconButton(
                              tooltip: 'Copy application link',
                              icon: const Icon(Icons.copy_rounded, size: 18),
                              onPressed: () {
                                final url =
                                    'https://eligia.app/apply/${opportunity.id}';
                                Clipboard.setData(ClipboardData(text: url));
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    behavior: SnackBarBehavior.floating,
                                    content: Text('Copied $url'),
                                  ),
                                );
                              },
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Divider(),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
                    child: Row(
                      children: [
                        Expanded(
                          child: OutlinedButton.icon(
                            onPressed: () => state.toggleSaved(opportunity.id),
                            icon: Icon(
                              isSaved
                                  ? Icons.bookmark_rounded
                                  : Icons.bookmark_border_rounded,
                            ),
                            label: Text(isSaved ? 'Saved' : 'Save'),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          flex: 2,
                          child: FilledButton.icon(
                            onPressed: () {
                              state.cycleApplicationStatus(opportunity.id);
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  behavior: SnackBarBehavior.floating,
                                  content: Text(
                                    'Status updated to '
                                    '${state.statusOf(opportunity.id)?.label ?? "Saved"}',
                                  ),
                                ),
                              );
                            },
                            icon: const Icon(Icons.track_changes_rounded),
                            label: Text(
                              status == null
                                  ? 'Start Tracking'
                                  : 'Mark ${status.next.label}',
                            ),
                          ),
                        ),
                        const SizedBox(height: 20),
                        Text('Application Link', style: theme.textTheme.titleMedium),
                        const SizedBox(height: 10),
                        Card(
                          child: ListTile(
                            leading: Icon(
                              Icons.open_in_new_rounded,
                              color: scheme.primary,
                            ),
                            title: Text(
                              opportunity.applyUrlLabel,
                              style: theme.textTheme.titleSmall?.copyWith(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            subtitle: Text(
                              'https://eligia.app/apply/${opportunity.id}',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            trailing: IconButton(
                              tooltip: 'Copy application link',
                              icon: const Icon(Icons.copy_rounded, size: 18),
                              onPressed: () {
                                final url =
                                    'https://eligia.app/apply/${opportunity.id}';
                                Clipboard.setData(ClipboardData(text: url));
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    behavior: SnackBarBehavior.floating,
                                    content: Text('Copied $url'),
                                  ),
                                );
                              },
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              );
            },
          );
        },
      );
    },
  );
}
