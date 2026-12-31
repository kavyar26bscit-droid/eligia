import 'package:eligia/models/eligibility_result.dart';
import 'package:eligia/models/opportunity.dart';
import 'package:eligia/models/user_profile.dart';
import 'package:eligia/services/eligibility_engine.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final scholarship = Opportunity(
    id: 'test-merit',
    title: 'Test Merit Award',
    provider: 'Test Foundation',
    category: OpportunityCategory.scholarship,
    benefitHighlight: '₹50,000',
    summary: 'Merit test scholarship.',
    deadline: DateTime.now().add(const Duration(days: 10)),
    criteria: const EligibilityCriteria(
      allowedEducation: [EducationLevel.undergraduate],
      maxAnnualIncome: 500000,
      minAge: 17,
      maxAge: 25,
      minAcademicScore: 75,
    ),
    documents: const ['Marksheet'],
    tags: const ['STEM', 'Merit'],
    applyUrlLabel: 'Portal',
  );

  test('returns 100% eligible when all criteria match', () {
    const profile = UserProfile(
      age: 20,
      educationLevel: EducationLevel.undergraduate,
      annualFamilyIncome: 300000,
      academicScore: 85,
      interests: {'STEM'},
    );

    final result = EligibilityEngine.evaluate(profile, scholarship);

    expect(result.score, 100);
    expect(result.tier, MatchTier.eligible);
    expect(result.unmatchedCriteria, isEmpty);
  });

  test('penalizes education and income mismatches appropriately', () {
    const profile = UserProfile(
      age: 20,
      educationLevel: EducationLevel.highSchool,
      annualFamilyIncome: 900000,
      academicScore: 82,
      interests: {'STEM'},
    );

    final result = EligibilityEngine.evaluate(profile, scholarship);

    expect(result.score, 45);
    expect(result.tier, MatchTier.review);
    expect(result.unmatchedCriteria.length, 2);
  });

  test('returns likely match when only academic score falls slightly short', () {
    const profile = UserProfile(
      age: 20,
      educationLevel: EducationLevel.undergraduate,
      annualFamilyIncome: 350000,
      academicScore: 68,
      interests: {'Merit'},
    );

    final result = EligibilityEngine.evaluate(profile, scholarship);

    expect(result.score, 80);
    expect(result.tier, MatchTier.likely);
    expect(result.unmatchedCriteria.length, 1);
  });
}
