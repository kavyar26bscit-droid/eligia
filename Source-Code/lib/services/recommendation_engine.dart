import '../models/eligibility_result.dart';
import '../models/opportunity.dart';
import '../models/user_profile.dart';
import 'eligibility_engine.dart';

class RecommendedOpportunity {
  const RecommendedOpportunity({
    required this.opportunity,
    required this.result,
    required this.reasons,
  });

  final Opportunity opportunity;
  final EligibilityResult result;
  final List<String> reasons;
}

/// Generates personalized scholarship & opportunity recommendations
/// with human-readable match reasons for the Dashboard.
class RecommendationEngine {
  const RecommendationEngine._();

  static List<RecommendedOpportunity> recommend({
    required UserProfile profile,
    required List<Opportunity> opportunities,
    int limit = 5,
  }) {
    final scored = opportunities.map((opp) {
      final result = EligibilityEngine.evaluate(profile, opp);
      final reasons = _buildReasons(profile, opp, result);
      return RecommendedOpportunity(
        opportunity: opp,
        result: result,
        reasons: reasons,
      );
    }).toList();

    scored.sort((a, b) {
      final scoreCmp = b.result.score.compareTo(a.result.score);
      if (scoreCmp != 0) return scoreCmp;
      return a.opportunity.daysRemaining.compareTo(b.opportunity.daysRemaining);
    });

    return scored.take(limit).toList();
  }

  static List<String> _buildReasons(
    UserProfile profile,
    Opportunity opp,
    EligibilityResult result,
  ) {
    final reasons = <String>[];
    if (opp.criteria.allowedEducation.contains(profile.educationLevel)) {
      reasons.add('Matches ${profile.educationLevel.label}');
    }
    if (opp.criteria.maxAnnualIncome == null ||
        profile.annualFamilyIncome <= opp.criteria.maxAnnualIncome!) {
      reasons.add('Fits income criteria');
    }
    final overlap = profile.interests.intersection(opp.tags.toSet());
    if (overlap.isNotEmpty) {
      reasons.add('${overlap.first} focus');
    }
    if (opp.isClosingSoon) {
      reasons.add('Closing in ${opp.daysRemaining}d');
    }
    if (reasons.isEmpty && result.matchedCriteria.isNotEmpty) {
      reasons.add(result.matchedCriteria.first);
    }
    return reasons.take(3).toList();
  }
}
