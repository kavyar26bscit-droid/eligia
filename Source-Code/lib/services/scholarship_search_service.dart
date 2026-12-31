import '../models/opportunity.dart';

/// Filters scholarships and opportunities by name, state/region,
/// education level, and category.
class ScholarshipSearchService {
  const ScholarshipSearchService._();

  static List<Opportunity> search({
    required List<Opportunity> opportunities,
    String query = '',
    String? state,
    EducationLevel? educationLevel,
    OpportunityCategory? category,
    int? maxIncomeCap,
    bool noIncomeCapOnly = false,
    bool Function(Opportunity)? isEligible,
  }) {
    final normalizedQuery = query.trim().toLowerCase();
    final normalizedState = state?.trim().toLowerCase();

    return opportunities.where((opp) {
      if (category != null && opp.category != category) {
        return false;
      }

      if (educationLevel != null &&
          !opp.criteria.allowedEducation.contains(educationLevel)) {
        return false;
      }

      if (noIncomeCapOnly && opp.criteria.maxAnnualIncome != null) {
        return false;
      }

      if (maxIncomeCap != null &&
          opp.criteria.maxAnnualIncome != null &&
          opp.criteria.maxAnnualIncome! < maxIncomeCap) {
        return false;
      }

      if (normalizedState != null &&
          normalizedState.isNotEmpty &&
          normalizedState != 'all states') {
        final region = opp.criteria.regionLabel.toLowerCase();
        final isNational = region.contains('all india') ||
            region.contains('national') ||
            region.contains('remote');
        final matchesState = region.contains(normalizedState) ||
            (region.contains('state') && normalizedState.isNotEmpty);
        if (!isNational && !matchesState) {
          return false;
        }
      }

      if (isEligible != null && !isEligible(opp)) {
        return false;
      }

      if (normalizedQuery.isNotEmpty) {
        final haystack = [
          opp.title,
          opp.provider,
          opp.category.label,
          opp.benefitHighlight,
          opp.criteria.regionLabel,
          ...opp.tags,
        ].join(' ').toLowerCase();
        return haystack.contains(normalizedQuery);
      }

      return true;
    }).toList();
  }
}
