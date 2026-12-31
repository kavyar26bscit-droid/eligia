import '../models/eligibility_result.dart';
import '../models/opportunity.dart';
import '../models/user_profile.dart';

/// Deterministic rule-based eligibility scoring engine for Eligia.
class EligibilityEngine {
  const EligibilityEngine._();

  static EligibilityResult evaluate(UserProfile profile, Opportunity opportunity) {
    final c = opportunity.criteria;
    final matched = <String>[];
    final unmatched = <String>[];

    var earnedWeight = 0.0;
    const totalWeight = 100.0;

    // 1. Education level (30%)
    if (c.allowedEducation.contains(profile.educationLevel)) {
      earnedWeight += 30;
      matched.add('Education level matches (${profile.educationLevel.label})');
    } else {
      final allowedLabels = c.allowedEducation.map((e) => e.label).join(', ');
      unmatched.add('Requires education level: $allowedLabels');
    }

    // 2. Annual family income (25%)
    if (c.maxAnnualIncome == null) {
      earnedWeight += 25;
      matched.add('No income ceiling restriction');
    } else if (profile.annualFamilyIncome <= c.maxAnnualIncome!) {
      earnedWeight += 25;
      matched.add(
        'Income within limit (up to ${_formatInr(c.maxAnnualIncome!)})',
      );
    } else {
      unmatched.add(
        'Family income exceeds ${_formatInr(c.maxAnnualIncome!)} limit',
      );
    }

    // 3. Age bracket (15%)
    if (profile.age >= c.minAge && profile.age <= c.maxAge) {
      earnedWeight += 15;
      matched.add('Age ${profile.age} is within ${c.minAge}–${c.maxAge} years');
    } else {
      unmatched.add('Age must be between ${c.minAge} and ${c.maxAge} years');
    }

    // 4. Academic score (20%)
    if (c.minAcademicScore <= 0) {
      earnedWeight += 20;
      matched.add('No minimum percentage cutoff');
    } else if (profile.academicScore >= c.minAcademicScore) {
      earnedWeight += 20;
      matched.add(
        'Academic score ${profile.academicScore.toStringAsFixed(0)}% meets '
        '${c.minAcademicScore.toStringAsFixed(0)}% minimum',
      );
    } else {
      unmatched.add(
        'Requires at least ${c.minAcademicScore.toStringAsFixed(0)}% academic score',
      );
    }

    // 5. Profile interest / focus alignment (10%)
    final tagUniverse = {...c.requiredTags, ...opportunity.tags};
    final overlap = profile.interests.intersection(tagUniverse);
    if (tagUniverse.isEmpty || overlap.isNotEmpty) {
      earnedWeight += 10;
      if (overlap.isNotEmpty) {
        matched.add('Aligns with your focus: ${overlap.take(2).join(', ')}');
      } else {
        matched.add('Open across all focus areas');
      }
    } else {
      unmatched.add('Focus tags differ from your selected interests');
    }

    final score = ((earnedWeight / totalWeight) * 100).round().clamp(0, 100);
    final tier = score >= 85
        ? MatchTier.eligible
        : score >= 60
            ? MatchTier.likely
            : MatchTier.review;

    return EligibilityResult(
      score: score,
      tier: tier,
      matchedCriteria: matched,
      unmatchedCriteria: unmatched,
    );
  }

  static String _formatInr(int amount) {
    if (amount >= 100000) {
      final lakhs = amount / 100000;
      final formatted = lakhs % 1 == 0 ? lakhs.toStringAsFixed(0) : lakhs.toStringAsFixed(1);
      return '₹$formatted Lakh';
    }
    return '₹$amount';
  }
}
