enum MatchTier {
  eligible('Eligible'),
  likely('Likely Match'),
  review('Needs Review');

  const MatchTier(this.label);

  final String label;
}

class EligibilityResult {
  const EligibilityResult({
    required this.score,
    required this.tier,
    required this.matchedCriteria,
    required this.unmatchedCriteria,
  });

  final int score; // 0..100
  final MatchTier tier;
  final List<String> matchedCriteria;
  final List<String> unmatchedCriteria;

  bool get isEligible => tier == MatchTier.eligible;
}
