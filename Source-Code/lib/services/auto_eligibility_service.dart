import '../models/eligibility_result.dart';
import '../models/opportunity.dart';
import '../models/user_profile.dart';
import 'eligibility_engine.dart';

class CheckedOpportunity {
  const CheckedOpportunity({
    required this.opportunity,
    required this.result,
  });

  final Opportunity opportunity;
  final EligibilityResult result;
}

class AutoEligibilityReport {
  const AutoEligibilityReport({
    required this.eligible,
    required this.likely,
    required this.review,
    required this.averageScore,
  });

  final List<CheckedOpportunity> eligible;
  final List<CheckedOpportunity> likely;
  final List<CheckedOpportunity> review;
  final int averageScore;

  int get totalCount => eligible.length + likely.length + review.length;
}

/// Automatically evaluates all scholarships & opportunities against
/// the student's saved profile information.
class AutoEligibilityService {
  const AutoEligibilityService._();

  static AutoEligibilityReport run({
    required UserProfile profile,
    required List<Opportunity> opportunities,
  }) {
    final eligible = <CheckedOpportunity>[];
    final likely = <CheckedOpportunity>[];
    final review = <CheckedOpportunity>[];
    var scoreSum = 0;

    for (final opp in opportunities) {
      final result = EligibilityEngine.evaluate(profile, opp);
      scoreSum += result.score;
      final entry = CheckedOpportunity(opportunity: opp, result: result);
      switch (result.tier) {
        case MatchTier.eligible:
          eligible.add(entry);
        case MatchTier.likely:
          likely.add(entry);
        case MatchTier.review:
          review.add(entry);
      }
    }

    int byScoreDesc(CheckedOpportunity a, CheckedOpportunity b) =>
        b.result.score.compareTo(a.result.score);

    eligible.sort(byScoreDesc);
    likely.sort(byScoreDesc);
    review.sort(byScoreDesc);

    final avg =
        opportunities.isEmpty ? 0 : (scoreSum / opportunities.length).round();

    return AutoEligibilityReport(
      eligible: eligible,
      likely: likely,
      review: review,
      averageScore: avg,
    );
  }
}
