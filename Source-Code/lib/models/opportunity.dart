enum OpportunityCategory {
  scholarship('Scholarship'),
  scheme('Scheme'),
  grant('Grant'),
  fellowship('Fellowship'),
  internship('Internship');

  const OpportunityCategory(this.label);

  final String label;
}

enum EducationLevel {
  highSchool('High School', 1),
  undergraduate('Undergraduate', 2),
  postgraduate('Postgraduate', 3),
  doctorate('Doctorate', 4),
  workingProfessional('Professional', 5);

  const EducationLevel(this.label, this.rank);

  final String label;
  final int rank;
}

enum ApplicationStatus {
  pending('Pending'),
  submitted('Submitted'),
  approved('Approved'),
  rejected('Rejected');

  const ApplicationStatus(this.label);

  final String label;

  ApplicationStatus get next {
    switch (this) {
      case ApplicationStatus.pending:
        return ApplicationStatus.submitted;
      case ApplicationStatus.submitted:
        return ApplicationStatus.approved;
      case ApplicationStatus.approved:
        return ApplicationStatus.rejected;
      case ApplicationStatus.rejected:
        return ApplicationStatus.pending;
    }
  }
}

class EligibilityCriteria {
  const EligibilityCriteria({
    required this.allowedEducation,
    this.maxAnnualIncome,
    this.minAge = 15,
    this.maxAge = 45,
    this.minAcademicScore = 0,
    this.requiredTags = const [],
    this.regionLabel = 'National / Open',
  });

  final List<EducationLevel> allowedEducation;
  final int? maxAnnualIncome; // in INR per year; null means no income cap
  final int minAge;
  final int maxAge;
  final double minAcademicScore; // percentage (0-100)
  final List<String> requiredTags;
  final String regionLabel;
}

class Opportunity {
  const Opportunity({
    required this.id,
    required this.title,
    required this.provider,
    required this.category,
    required this.benefitHighlight,
    required this.summary,
    required this.deadline,
    required this.criteria,
    required this.documents,
    required this.tags,
    required this.applyUrlLabel,
    this.isFeatured = false,
  });

  final String id;
  final String title;
  final String provider;
  final OpportunityCategory category;
  final String benefitHighlight;
  final String summary;
  final DateTime deadline;
  final EligibilityCriteria criteria;
  final List<String> documents;
  final List<String> tags;
  final String applyUrlLabel;
  final bool isFeatured;

  int get daysRemaining {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final due = DateTime(deadline.year, deadline.month, deadline.day);
    return due.difference(today).inDays;
  }

  bool get isClosingSoon => daysRemaining >= 0 && daysRemaining <= 21;
}
