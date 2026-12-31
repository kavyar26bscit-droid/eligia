import '../models/opportunity.dart';
import '../models/user_profile.dart';
import 'auto_eligibility_service.dart';
import 'recommendation_engine.dart';

class AssistantReply {
  const AssistantReply({
    required this.text,
    this.suggestedOpportunities = const [],
  });

  final String text;
  final List<Opportunity> suggestedOpportunities;
}

/// Context-aware scholarship assistant powered by the student's profile,
/// eligibility engine, and curated opportunity catalog.
class ScholarshipAssistantService {
  const ScholarshipAssistantService._();

  static const List<String> starterPrompts = [
    'What scholarships do I qualify for?',
    'Which deadlines are closing soon?',
    'What documents do I need?',
    'How can I improve my match?',
  ];

  static AssistantReply respond({
    required String question,
    required UserProfile profile,
    required List<Opportunity> opportunities,
  }) {
    final q = question.trim().toLowerCase();
    final report = AutoEligibilityService.run(
      profile: profile,
      opportunities: opportunities,
    );
    final recs = RecommendationEngine.recommend(
      profile: profile,
      opportunities: opportunities,
      limit: 3,
    );

    if (q.isEmpty) {
      return const AssistantReply(
        text: 'Ask me anything about scholarships, eligibility, deadlines, or required documents!',
      );
    }

    if (q.contains('qualify') ||
        q.contains('eligible') ||
        q.contains('recommend') ||
        q.contains('suggest') ||
        q.contains('match')) {
      final top = report.eligible.take(3).map((e) => e.opportunity).toList();
      if (top.isEmpty) {
        final fallback = recs.map((r) => r.opportunity).toList();
        return AssistantReply(
          text:
              'Based on your ${profile.educationLevel.label} profile in ${profile.formattedLocation}, '
              'you have ${report.likely.length} likely matches. Here are the closest options to explore:',
          suggestedOpportunities: fallback,
        );
      }
      return AssistantReply(
        text:
            'Hi ${profile.firstName}! You currently qualify for ${report.eligible.length} '
            'opportunities (${report.averageScore}% average readiness). '
            'Top picks for your ${profile.educationLevel.label} profile:',
        suggestedOpportunities: top,
      );
    }

    if (q.contains('deadline') || q.contains('closing') || q.contains('due') || q.contains('soon')) {
      final closing = opportunities.where((o) => o.isClosingSoon).toList()
        ..sort((a, b) => a.daysRemaining.compareTo(b.daysRemaining));
      if (closing.isEmpty) {
        return const AssistantReply(
          text: 'No opportunities are closing within the next 21 days.',
        );
      }
      return AssistantReply(
        text:
            'There are ${closing.length} opportunities closing within 21 days. '
            'The most urgent is "${closing.first.title}" (${closing.first.daysRemaining} days left).',
        suggestedOpportunities: closing.take(3).toList(),
      );
    }

    if (q.contains('document') ||
        q.contains('certificate') ||
        q.contains('income') ||
        q.contains('bonafide') ||
        q.contains('proof')) {
      return const AssistantReply(
        text:
            'Most scholarships require:\n'
            '• Aadhaar / Government Photo ID\n'
            '• Latest semester marksheet\n'
            '• Annual family income certificate (for need-based aid)\n'
            '• Institution bonafide letter\n'
            '• DBT-linked bank passbook\n\n'
            'Tip: Open "Doc Vault" on the Home screen to check off your ready documents.',
      );
    }

    if (q.contains('improve') || q.contains('score') || q.contains('profile') || q.contains('tips')) {
      return AssistantReply(
        text:
            'Your profile is ${profile.completionPercent}% complete. '
            'To unlock more matches:\n'
            '1. Keep your academic percentage (${profile.academicScore.toStringAsFixed(0)}%) updated.\n'
            '2. Add relevant focus tags (e.g., STEM, Research, Need-Based) in the Checker tab.\n'
            '3. Complete your city, district, and PIN code in the Profile tab for regional schemes.',
      );
    }

    return AssistantReply(
      text:
          'I can help you check eligibility, find closing-soon deadlines, or list required documents. '
          'For your ${profile.educationLevel.label} profile, here are your top ${recs.length} matches:',
      suggestedOpportunities: recs.map((r) => r.opportunity).toList(),
    );
  }
}
