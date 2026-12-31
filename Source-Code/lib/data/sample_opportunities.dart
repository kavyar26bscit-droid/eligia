import '../models/opportunity.dart';

/// Curated offline catalog of realistic opportunities for Eligia.
List<Opportunity> buildSampleOpportunities() {
  final now = DateTime.now();
  DateTime inDays(int days) => DateTime(now.year, now.month, now.day + days);

  return [
    Opportunity(
      id: 'merit-bright-2027',
      title: 'National Merit Scholars Program',
      provider: 'Higher Education Foundation',
      category: OpportunityCategory.scholarship,
      benefitHighlight: '₹75,000 / year',
      summary:
          'Annual tuition and laptop stipend supporting high-achieving undergraduate '
          'students pursuing degrees in science, technology, engineering, and analytics.',
      deadline: inDays(12),
      criteria: const EligibilityCriteria(
        allowedEducation: [EducationLevel.undergraduate],
        maxAnnualIncome: 800000,
        minAge: 17,
        maxAge: 25,
        minAcademicScore: 75,
        regionLabel: 'All India',
      ),
      documents: const [
        'Latest semester marksheet',
        'Bonafide college enrollment letter',
        'Annual family income certificate',
        'Government photo ID & bank passbook',
      ],
      tags: const ['STEM', 'Merit', 'Undergraduate'],
      applyUrlLabel: 'Official Scholar Portal',
      isFeatured: true,
    ),
    Opportunity(
      id: 'women-tech-fellowship',
      title: 'Future Innovators Tech Fellowship',
      provider: 'Digital India Alliance',
      category: OpportunityCategory.fellowship,
      benefitHighlight: '₹1,20,000 + Mentorship',
      summary:
          'Six-month guided fellowship combining project grants, industry mentors, '
          'and cloud credits for students building impactful community software.',
      deadline: inDays(19),
      criteria: const EligibilityCriteria(
        allowedEducation: [
          EducationLevel.undergraduate,
          EducationLevel.postgraduate,
        ],
        maxAnnualIncome: null,
        minAge: 18,
        maxAge: 28,
        minAcademicScore: 70,
        regionLabel: 'National / Hybrid',
      ),
      documents: const [
        'Updated resume / CV',
        'Short project proposal (2 pages)',
        'College ID card',
      ],
      tags: const ['STEM', 'Research', 'Innovation'],
      applyUrlLabel: 'Fellowship Hub',
      isFeatured: true,
    ),
    Opportunity(
      id: 'state-higher-ed-scheme',
      title: 'First-Generation Graduate Aid Scheme',
      provider: 'State Welfare Directorate',
      category: OpportunityCategory.scheme,
      benefitHighlight: '100% Tuition Waiver',
      summary:
          'Direct benefit tuition waiver scheme designed to eliminate financial '
          'barriers for first-generation learners enrolled in accredited colleges.',
      deadline: inDays(28),
      criteria: const EligibilityCriteria(
        allowedEducation: [EducationLevel.undergraduate],
        maxAnnualIncome: 500000,
        minAge: 16,
        maxAge: 26,
        minAcademicScore: 60,
        regionLabel: 'State Resident',
      ),
      documents: const [
        'First-graduate declaration certificate',
        'Income certificate from Revenue Office',
        'Admission allotment order',
        'Aadhaar-linked bank account details',
      ],
      tags: const ['Need-Based', 'Tuition', 'Undergraduate'],
      applyUrlLabel: 'e-District Portal',
      isFeatured: true,
    ),
    Opportunity(
      id: 'green-campus-grant',
      title: 'Green Campus Seed Grant',
      provider: 'CleanTech Youth Fund',
      category: OpportunityCategory.grant,
      benefitHighlight: '₹2,50,000 Project Grant',
      summary:
          'Micro-grant empowering student teams to prototype sustainable water, solar, '
          'or waste-management solutions on campus and in local neighborhoods.',
      deadline: inDays(9),
      criteria: const EligibilityCriteria(
        allowedEducation: [
          EducationLevel.highSchool,
          EducationLevel.undergraduate,
          EducationLevel.postgraduate,
        ],
        maxAnnualIncome: null,
        minAge: 16,
        maxAge: 30,
        minAcademicScore: 0,
        regionLabel: 'National',
      ),
      documents: const [
        'Team roster & faculty mentor endorsement',
        'Budget breakdown sheet',
        'Impact pitch deck (max 8 slides)',
      ],
      tags: const ['Sustainability', 'Research', 'Innovation'],
      applyUrlLabel: 'CleanTech Grant Desk',
      isFeatured: false,
    ),
    Opportunity(
      id: 'global-summer-intern',
      title: 'Civic Tech Summer Research Internship',
      provider: 'Open Governance Institute',
      category: OpportunityCategory.internship,
      benefitHighlight: '₹30,000 / month Stipend',
      summary:
          'Eight-week remote-friendly internship collaborating with designers, '
          'engineers, and policy researchers on public accessibility tools.',
      deadline: inDays(16),
      criteria: const EligibilityCriteria(
        allowedEducation: [
          EducationLevel.undergraduate,
          EducationLevel.postgraduate,
        ],
        maxAnnualIncome: null,
        minAge: 18,
        maxAge: 29,
        minAcademicScore: 65,
        regionLabel: 'Remote / Hybrid',
      ),
      documents: const [
        'Portfolio or GitHub profile link',
        'Statement of purpose (300 words)',
        'Academic transcript',
      ],
      tags: const ['STEM', 'Research', 'Public Policy'],
      applyUrlLabel: 'Institute Careers Page',
      isFeatured: true,
    ),
    Opportunity(
      id: 'postgrad-ai-excellence',
      title: 'Postgraduate AI & Data Excellence Award',
      provider: 'National Research Board',
      category: OpportunityCategory.scholarship,
      benefitHighlight: '₹1,50,000 / year',
      summary:
          'Merit-based support for master’s candidates conducting applied research in '
          'machine learning, healthcare analytics, or vernacular computing.',
      deadline: inDays(45),
      criteria: const EligibilityCriteria(
        allowedEducation: [
          EducationLevel.postgraduate,
          EducationLevel.doctorate,
        ],
        maxAnnualIncome: 1200000,
        minAge: 21,
        maxAge: 35,
        minAcademicScore: 78,
        regionLabel: 'All India',
      ),
      documents: const [
        'Undergraduate degree certificate',
        'Research abstract',
        'Two academic recommendation letters',
      ],
      tags: const ['STEM', 'Research', 'Merit'],
      applyUrlLabel: 'Research Board Portal',
      isFeatured: false,
    ),
    Opportunity(
      id: 'skill-boost-voucher',
      title: 'Cloud & Mobile Skills Certification Voucher',
      provider: 'National Skill Mission',
      category: OpportunityCategory.scheme,
      benefitHighlight: '100% Exam Fee Covered',
      summary:
          'Subsidized examination vouchers and guided exam prep courses covering '
          'Android development, cloud fundamentals, and cybersecurity basics.',
      deadline: inDays(34),
      criteria: const EligibilityCriteria(
        allowedEducation: [
          EducationLevel.undergraduate,
          EducationLevel.postgraduate,
          EducationLevel.workingProfessional,
        ],
        maxAnnualIncome: 600000,
        minAge: 18,
        maxAge: 35,
        minAcademicScore: 0,
        regionLabel: 'All India',
      ),
      documents: const [
        'Identity verification proof',
        'Course completion badge (optional)',
        'Self-declared income document',
      ],
      tags: const ['STEM', 'Need-Based', 'Skill'],
      applyUrlLabel: 'Skill Mission Portal',
      isFeatured: false,
    ),
    Opportunity(
      id: 'highschool-science-olymp',
      title: 'Young Scientists Discovery Scholarship',
      provider: 'National Science Council',
      category: OpportunityCategory.scholarship,
      benefitHighlight: '₹40,000 + Lab Kit',
      summary:
          'Early encouragement grant for school students demonstrating curiosity in '
          'physics, biology, mathematics, and computing.',
      deadline: inDays(22),
      criteria: const EligibilityCriteria(
        allowedEducation: [EducationLevel.highSchool],
        maxAnnualIncome: 900000,
        minAge: 14,
        maxAge: 19,
        minAcademicScore: 80,
        regionLabel: 'All India',
      ),
      documents: const [
        'School Principal endorsement letter',
        'Previous academic year report card',
        'Parent / guardian consent form',
      ],
      tags: const ['STEM', 'Merit', 'School'],
      applyUrlLabel: 'Science Council Portal',
      isFeatured: false,
    ),
    Opportunity(
      id: 'community-arts-grant',
      title: 'Creative Media & Heritage Micro-Grant',
      provider: 'Cultural Innovation Trust',
      category: OpportunityCategory.grant,
      benefitHighlight: '₹60,000 One-Time Grant',
      summary:
          'Supports young storytellers, UI designers, and filmmakers creating '
          'accessible digital archives for local heritage and regional languages.',
      deadline: inDays(40),
      criteria: const EligibilityCriteria(
        allowedEducation: [
          EducationLevel.highSchool,
          EducationLevel.undergraduate,
          EducationLevel.postgraduate,
          EducationLevel.workingProfessional,
        ],
        maxAnnualIncome: null,
        minAge: 17,
        maxAge: 32,
        minAcademicScore: 0,
        regionLabel: 'National',
      ),
      documents: const [
        'Sample creative work or link',
        'Project timeline (3 months)',
      ],
      tags: const ['Design', 'Culture', 'Innovation'],
      applyUrlLabel: 'Heritage Trust Portal',
      isFeatured: false,
    ),
    Opportunity(
      id: 'rural-connectivity-aid',
      title: 'Digital Device & Broadband Assistance',
      provider: 'Equitable Learning Initiative',
      category: OpportunityCategory.scheme,
      benefitHighlight: '₹25,000 Device Subsidy',
      summary:
          'One-time hardware and annual broadband voucher helping students from '
          'low-income households access online labs, libraries, and coursework.',
      deadline: inDays(14),
      criteria: const EligibilityCriteria(
        allowedEducation: [
          EducationLevel.highSchool,
          EducationLevel.undergraduate,
        ],
        maxAnnualIncome: 400000,
        minAge: 15,
        maxAge: 25,
        minAcademicScore: 55,
        regionLabel: 'National',
      ),
      documents: const [
        'Valid family income certificate',
        'Institution enrollment proof',
        'Address verification',
      ],
      tags: const ['Need-Based', 'STEM', 'Access'],
      applyUrlLabel: 'Learning Aid Desk',
      isFeatured: false,
    ),
    Opportunity(
      id: 'doctoral-fellowship-2027',
      title: 'National Doctoral Research Fellowship',
      provider: 'University Grants Commission',
      category: OpportunityCategory.fellowship,
      benefitHighlight: '₹37,000 / month + HRA',
      summary:
          'Full-time research fellowship funding doctoral scholars across sciences, '
          'humanities, and interdisciplinary engineering labs.',
      deadline: inDays(60),
      criteria: const EligibilityCriteria(
        allowedEducation: [EducationLevel.doctorate],
        maxAnnualIncome: null,
        minAge: 22,
        maxAge: 35,
        minAcademicScore: 70,
        regionLabel: 'All India',
      ),
      documents: const [
        'PhD registration letter',
        'Supervisor consent & synopsis',
        'Postgraduate final marksheet',
      ],
      tags: const ['Research', 'Merit', 'Fellowship'],
      applyUrlLabel: 'UGC Fellowship Portal',
      isFeatured: false,
    ),
    Opportunity(
      id: 'ux-product-intern',
      title: 'Product Design & Accessibility Internship',
      provider: 'Inclusive Web Collective',
      category: OpportunityCategory.internship,
      benefitHighlight: '₹22,000 / month Stipend',
      summary:
          'Paid 10-week mentorship program focused on mobile UI systems, usability '
          'testing, and WCAG-compliant interactive prototypes.',
      deadline: inDays(25),
      criteria: const EligibilityCriteria(
        allowedEducation: [
          EducationLevel.undergraduate,
          EducationLevel.postgraduate,
        ],
        maxAnnualIncome: null,
        minAge: 18,
        maxAge: 28,
        minAcademicScore: 0,
        regionLabel: 'Remote',
      ),
      documents: const [
        'Design case study or Behance/Figma link',
        'Short introduction note',
      ],
      tags: const ['Design', 'Innovation', 'Access'],
      applyUrlLabel: 'Collective Portal',
      isFeatured: false,
    ),
  ];
}
