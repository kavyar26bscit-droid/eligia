import 'package:flutter/material.dart';

import '../models/eligibility_result.dart';
import '../models/opportunity.dart';

class MatchTierBadge extends StatelessWidget {
  const MatchTierBadge({
    super.key,
    required this.tier,
    required this.score,
  });

  final MatchTier tier;
  final int score;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    final (Color bg, Color fg, IconData icon) = switch (tier) {
      MatchTier.eligible => (
          scheme.secondaryContainer,
          scheme.onSecondaryContainer,
          Icons.verified_rounded,
        ),
      MatchTier.likely => (
          scheme.primaryContainer,
          scheme.onPrimaryContainer,
          Icons.trending_up_rounded,
        ),
      MatchTier.review => (
          scheme.tertiaryContainer,
          scheme.onTertiaryContainer,
          Icons.info_outline_rounded,
        ),
    };

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: fg),
          const SizedBox(width: 4),
          Text(
            '$score% · ${tier.label}',
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: fg,
                  fontWeight: FontWeight.w700,
                ),
          ),
        ],
      ),
    );
  }
}

class ApplicationStatusBadge extends StatelessWidget {
  const ApplicationStatusBadge({
    super.key,
    required this.status,
  });

  final ApplicationStatus status;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    final (Color bg, Color fg, IconData icon) = switch (status) {
      ApplicationStatus.pending => (
          scheme.tertiaryContainer,
          scheme.onTertiaryContainer,
          Icons.hourglass_top_rounded,
        ),
      ApplicationStatus.submitted => (
          scheme.primaryContainer,
          scheme.onPrimaryContainer,
          Icons.send_rounded,
        ),
      ApplicationStatus.approved => (
          scheme.secondaryContainer,
          scheme.onSecondaryContainer,
          Icons.verified_rounded,
        ),
      ApplicationStatus.rejected => (
          scheme.errorContainer,
          scheme.onErrorContainer,
          Icons.cancel_outlined,
        ),
    };

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: fg),
          const SizedBox(width: 4),
          Text(
            status.label,
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: fg,
                  fontWeight: FontWeight.w700,
                ),
          ),
        ],
      ),
    );
  }
}

class CategoryIconHelper {
  const CategoryIconHelper._();

  static IconData iconFor(OpportunityCategory category) {
    return switch (category) {
      OpportunityCategory.scholarship => Icons.school_rounded,
      OpportunityCategory.scheme => Icons.account_balance_rounded,
      OpportunityCategory.grant => Icons.rocket_launch_rounded,
      OpportunityCategory.fellowship => Icons.workspace_premium_rounded,
      OpportunityCategory.internship => Icons.work_outline_rounded,
    };
  }
}
