import 'package:flutter/material.dart';

import '../models/eligibility_result.dart';
import '../models/opportunity.dart';
import 'status_badge.dart';

class OpportunityCard extends StatelessWidget {
  const OpportunityCard({
    super.key,
    required this.opportunity,
    required this.result,
    required this.isSaved,
    required this.onTap,
    required this.onToggleSave,
    this.statusBadge,
    this.compact = false,
  });

  final Opportunity opportunity;
  final EligibilityResult result;
  final bool isSaved;
  final VoidCallback onTap;
  final VoidCallback onToggleSave;
  final Widget? statusBadge;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final daysLeft = opportunity.daysRemaining;
    final deadlineLabel = daysLeft < 0
        ? 'Closed'
        : daysLeft == 0
            ? 'Due today'
            : '$daysLeft days left';

    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: EdgeInsets.all(compact ? 14 : 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: compact ? 40 : 44,
                    height: compact ? 40 : 44,
                    decoration: BoxDecoration(
                      color: scheme.primaryContainer,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Icon(
                      CategoryIconHelper.iconFor(opportunity.category),
                      color: scheme.onPrimaryContainer,
                      size: compact ? 20 : 22,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          opportunity.category.label.toUpperCase(),
                          style: theme.textTheme.labelSmall?.copyWith(
                            color: scheme.primary,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 0.7,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          opportunity.title,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w700,
                            height: 1.25,
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    tooltip: isSaved ? 'Remove bookmark' : 'Save opportunity',
                    onPressed: onToggleSave,
                    visualDensity: VisualDensity.compact,
                    icon: Icon(
                      isSaved ? Icons.bookmark_rounded : Icons.bookmark_border_rounded,
                      color: isSaved ? scheme.primary : scheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Text(
                opportunity.provider,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: scheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Icon(Icons.payments_outlined, size: 16, color: scheme.secondary),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(
                      opportunity.benefitHighlight,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.labelLarge?.copyWith(
                        color: scheme.onSurface,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              // Eligibility Percentage Indicator
              Row(
                children: [
                  Expanded(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(999),
                      child: LinearProgressIndicator(
                        value: result.score.clamp(0, 100) / 100.0,
                        minHeight: 6,
                        backgroundColor: scheme.surfaceContainerHighest,
                        color: result.isEligible
                            ? scheme.secondary
                            : result.score >= 60
                                ? scheme.primary
                                : scheme.tertiary,
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Text(
                    '${result.score}% match',
                    style: theme.textTheme.labelSmall?.copyWith(
                      fontWeight: FontWeight.w800,
                      color: result.isEligible
                          ? scheme.secondary
                          : result.score >= 60
                              ? scheme.primary
                              : scheme.tertiary,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  MatchTierBadge(tier: result.tier, score: result.score),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                    decoration: BoxDecoration(
                      color: opportunity.isClosingSoon
                          ? scheme.tertiaryContainer
                          : scheme.surfaceContainerHighest,
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.schedule_rounded,
                          size: 13,
                          color: opportunity.isClosingSoon
                              ? scheme.onTertiaryContainer
                              : scheme.onSurfaceVariant,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          deadlineLabel,
                          style: theme.textTheme.labelSmall?.copyWith(
                            color: opportunity.isClosingSoon
                                ? scheme.onTertiaryContainer
                                : scheme.onSurfaceVariant,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (statusBadge != null) statusBadge!,
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
