import 'package:flutter/material.dart';

import '../models/home_section.dart';
import '../models/opportunity.dart';

/// Curated home screen sections for Eligia.
class HomeSectionsData {
  HomeSectionsData._();

  static const List<ScholarshipCategoryItem> scholarshipCategories = [
    ScholarshipCategoryItem(
      id: 'merit',
      title: 'Merit Awards',
      subtitle: 'Top scorers & honors',
      icon: Icons.emoji_events_rounded,
      accentColor: Color(0xFF3B49DF),
      searchKeyword: 'Merit',
    ),
    ScholarshipCategoryItem(
      id: 'need-based',
      title: 'Need-Based Aid',
      subtitle: 'Tuition & fee waivers',
      icon: Icons.volunteer_activism_rounded,
      accentColor: Color(0xFF0EA572),
      searchKeyword: 'Need-Based',
    ),
    ScholarshipCategoryItem(
      id: 'stem',
      title: 'STEM & Tech',
      subtitle: 'Coding, AI & science',
      icon: Icons.biotech_rounded,
      accentColor: Color(0xFF7C3AED),
      searchKeyword: 'STEM',
    ),
    ScholarshipCategoryItem(
      id: 'research',
      title: 'Research & PhD',
      subtitle: 'Fellowships & labs',
      icon: Icons.science_rounded,
      accentColor: Color(0xFF0284C7),
      categoryFilter: OpportunityCategory.fellowship,
    ),
    ScholarshipCategoryItem(
      id: 'grants',
      title: 'Seed Grants',
      subtitle: 'Projects & sustainability',
      icon: Icons.rocket_launch_rounded,
      accentColor: Color(0xFFD97706),
      categoryFilter: OpportunityCategory.grant,
    ),
    ScholarshipCategoryItem(
      id: 'internships',
      title: 'Paid Internships',
      subtitle: 'Design & civic tech',
      icon: Icons.work_rounded,
      accentColor: Color(0xFFE11D48),
      categoryFilter: OpportunityCategory.internship,
    ),
  ];

  static const List<GovernmentServiceItem> governmentServices = [
    GovernmentServiceItem(
      id: 'income-cert',
      title: 'Income Certificate',
      department: 'Revenue & e-District',
      summary:
          'Official annual family income certificate required for most need-based '
          'scholarships, tuition waivers, and welfare schemes.',
      turnaround: '5–7 working days',
      feeLabel: '₹60 Govt. Fee',
      icon: Icons.receipt_long_rounded,
      accentColor: Color(0xFF0EA572),
      isPopular: true,
      steps: [
        'Sign in on your State e-District portal with mobile OTP.',
        'Fill household income details and upload supporting proofs.',
        'Track application number until Revenue Inspector approval.',
        'Download the digitally signed PDF certificate.',
      ],
      documents: [
        'Aadhaar card & ration card',
        'Salary slip or self-declaration form',
        'Recent passport-size photograph',
        'Address proof (utility bill or voter ID)',
      ],
    ),
    GovernmentServiceItem(
      id: 'first-grad',
      title: 'First-Graduate Cert',
      department: 'Higher Education Desk',
      summary:
          'Confirms no prior graduate in the applicant’s immediate family to unlock '
          '100% tuition fee exemptions at participating institutions.',
      turnaround: '7–10 working days',
      feeLabel: 'Free / Nominal',
      icon: Icons.school_rounded,
      accentColor: Color(0xFF3B49DF),
      isPopular: true,
      steps: [
        'Submit family tree and educational qualification declaration.',
        'Upload parents’ and siblings’ school/transfer certificates.',
        'Complete Tahsildar office verification.',
        'Attach the approved certificate during counseling or scholarship upload.',
      ],
      documents: [
        'Self-declaration affidavit',
        'Applicant transfer certificate (TC)',
        'Parents’ Aadhaar & education proofs',
        'College admission allotment letter',
      ],
    ),
    GovernmentServiceItem(
      id: 'bonafide',
      title: 'Bonafide Certificate',
      department: 'Institution Office',
      summary:
          'Verifies active enrollment, course year, and academic status for external '
          'scholarship portals and fellowship disbursements.',
      turnaround: '1–3 working days',
      feeLabel: 'Free',
      icon: Icons.badge_rounded,
      accentColor: Color(0xFF7C3AED),
      steps: [
        'Submit a bonafide request at your department office or student ERP.',
        'Specify the exact scholarship or scheme name on the purpose field.',
        'Collect the stamped letter or signed digital copy.',
      ],
      documents: [
        'Student ID card',
        'Current semester fee receipt',
      ],
    ),
    GovernmentServiceItem(
      id: 'dbt-link',
      title: 'Bank DBT Linking',
      department: 'NPCI & Banking',
      summary:
          'Maps your Aadhaar to your active savings account so scholarship stipends '
          'and Direct Benefit Transfers arrive without failure.',
      turnaround: '2–4 working days',
      feeLabel: 'Free',
      icon: Icons.account_balance_wallet_rounded,
      accentColor: Color(0xFFD97706),
      steps: [
        'Verify your Aadhaar seeding status on the NPCI / bank portal.',
        'Visit your home branch with Aadhaar + passbook if unmapped.',
        'Submit the DBT consent mandate and confirm SMS activation.',
      ],
      documents: [
        'Bank passbook (front page)',
        'Aadhaar card copy',
        'Mobile number linked to Aadhaar',
      ],
    ),
    GovernmentServiceItem(
      id: 'ekyc',
      title: 'e-KYC Verification',
      department: 'National Scholar Portal',
      summary:
          'One-time digital identity authentication ensuring faster scholarship '
          'renewal and duplicate-entry prevention.',
      turnaround: 'Instant (OTP)',
      feeLabel: 'Free',
      icon: Icons.verified_user_rounded,
      accentColor: Color(0xFF0284C7),
      steps: [
        'Enter your OTR / application ID on the scholarship portal.',
        'Authenticate via Aadhaar OTP or face verification app.',
        'Save your verification receipt for annual renewals.',
      ],
      documents: [
        'Aadhaar-linked active mobile number',
        'One-Time Registration (OTR) ID',
      ],
    ),
    GovernmentServiceItem(
      id: 'grievance',
      title: 'Grievance Redressal',
      department: 'Public Citizen Helpdesk',
      summary:
          'Raise delayed disbursement, portal upload, or document mismatch tickets '
          'with official status tracking numbers.',
      turnaround: '7–14 working days',
      feeLabel: 'Free',
      icon: Icons.support_agent_rounded,
      accentColor: Color(0xFFE11D48),
      steps: [
        'Pick the scheme name and issue category.',
        'Attach your application ID and screenshot of the error.',
        'Track resolution updates with your grievance reference number.',
      ],
      documents: [
        'Scholarship application ID',
        'Relevant error screenshot or bank statement',
      ],
    ),
  ];

  static const List<QuickAccessItem> quickAccessItems = [
    QuickAccessItem(
      id: 'checker',
      label: 'Check Match',
      caption: 'Score live',
      icon: Icons.fact_check_rounded,
      accentColor: Color(0xFF3B49DF),
    ),
    QuickAccessItem(
      id: 'saved',
      label: 'Saved List',
      caption: 'Track status',
      icon: Icons.bookmark_added_rounded,
      accentColor: Color(0xFF0EA572),
    ),
    QuickAccessItem(
      id: 'documents',
      label: 'Doc Vault',
      caption: 'Checklist',
      icon: Icons.folder_copy_rounded,
      accentColor: Color(0xFFD97706),
    ),
    QuickAccessItem(
      id: 'deadlines',
      label: 'Deadlines',
      caption: 'Closing soon',
      icon: Icons.event_available_rounded,
      accentColor: Color(0xFFE11D48),
    ),
  ];

  static const List<String> starterDocumentChecklist = [
    'Aadhaar / Government Photo ID',
    'Latest Semester Marksheet',
    'Annual Family Income Certificate',
    'Institution Bonafide Letter',
    'Bank Passbook (DBT Linked)',
    'Passport-Size Photograph',
    'First-Graduate / Community Certificate',
    'Resume or Project Portfolio',
  ];
}
