import 'package:flutter/material.dart';

class _GuideStep {
  const _GuideStep({
    required this.number,
    required this.title,
    required this.summary,
    required this.checklist,
    required this.tip,
    required this.icon,
  });

  final int number;
  final String title;
  final String summary;
  final List<String> checklist;
  final String tip;
  final IconData icon;
}

class ApplicationGuideScreen extends StatefulWidget {
  const ApplicationGuideScreen({super.key});

  @override
  State<ApplicationGuideScreen> createState() => _ApplicationGuideScreenState();
}

class _ApplicationGuideScreenState extends State<ApplicationGuideScreen> {
  final Set<int> _completedSteps = {1};

  static const List<_GuideStep> _steps = [
    _GuideStep(
      number: 1,
      title: 'Verify Profile & Eligibility',
      summary:
          'Ensure your education level, academic percentage, family income, and '
          'location match the scholarship criteria before starting.',
      checklist: [
        'Complete your Student Profile in Eligia (100% completeness).',
        'Review your match score and any missing criteria.',
        'Check deadline urgency and bookmark the scholarship.',
      ],
      tip: 'Apply to 3–5 high-match scholarships rather than only one.',
      icon: Icons.fact_check_rounded,
    ),
    _GuideStep(
      number: 2,
      title: 'Prepare Required Documents',
      summary:
          'Scan clear, legible PDFs/JPEGs of your certificates and keep file sizes '
          'under portal limits (usually 200 KB – 2 MB).',
      checklist: [
        'Aadhaar / Government Photo ID & Passport Photo',
        'Latest semester marksheet & Institution Bonafide letter',
        'Valid Annual Family Income Certificate',
        'DBT-linked Bank Passbook front page',
      ],
      tip: 'Use the Doc Vault checklist on Home to track ready documents.',
      icon: Icons.folder_copy_rounded,
    ),
    _GuideStep(
      number: 3,
      title: 'Register & Complete e-KYC',
      summary:
          'Create your One-Time Registration (OTR) or portal account using your '
          'Aadhaar-linked mobile number and active email.',
      checklist: [
        'Verify mobile number and email via OTP.',
        'Complete Aadhaar e-KYC / face authentication if prompted.',
        'Save your Application ID and password securely.',
      ],
      tip: 'Never share your OTP or portal password with anyone.',
      icon: Icons.verified_user_rounded,
    ),
    _GuideStep(
      number: 4,
      title: 'Fill Form, Upload & Submit',
      summary:
          'Enter academic and bank details carefully, upload documents, preview '
          'every field, and download the confirmation receipt.',
      checklist: [
        'Double-check IFSC code and bank account number.',
        'Preview uploaded documents to ensure they are not blurry.',
        'Submit before the deadline and save the acknowledgement PDF.',
      ],
      tip: 'Submit at least 3 days before the deadline to avoid server traffic.',
      icon: Icons.send_rounded,
    ),
    _GuideStep(
      number: 5,
      title: 'Track Verification & Disbursement',
      summary:
          'Monitor institute verification, district/state approval, and DBT bank '
          'credit status in Eligia.',
      checklist: [
        'Update status to Submitted in Eligia\'s Saved & Tracker tab.',
        'Inform your college scholarship cell if institute verification is pending.',
        'Check NPCI DBT linking if disbursement is delayed.',
      ],
      tip: 'Keep your bank account active with minimum balance requirements met.',
      icon: Icons.track_changes_rounded,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final progress = _completedSteps.length / _steps.length;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Application Guide'),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
        children: [
          Text(
            'Step-by-Step Scholarship Guide',
            style: theme.textTheme.headlineSmall,
          ),
          const SizedBox(height: 4),
          Text(
            'Follow these 5 steps to submit error-free scholarship applications.',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: scheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 14),
          Card(
            color: scheme.primaryContainer.withValues(alpha: 0.6),
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          '${_completedSteps.length} of ${_steps.length} steps completed',
                          style: theme.textTheme.labelLarge?.copyWith(
                            color: scheme.onPrimaryContainer,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                      Text(
                        '${(progress * 100).round()}%',
                        style: theme.textTheme.labelLarge?.copyWith(
                          color: scheme.onPrimaryContainer,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(999),
                    child: LinearProgressIndicator(
                      value: progress,
                      minHeight: 7,
                      backgroundColor: scheme.surface,
                      color: scheme.primary,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          ..._steps.map((step) {
            final done = _completedSteps.contains(step.number);
            return Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          CircleAvatar(
                            radius: 18,
                            backgroundColor: done
                                ? scheme.secondaryContainer
                                : scheme.primaryContainer,
                            child: Icon(
                              done ? Icons.check_rounded : step.icon,
                              size: 18,
                              color: done
                                  ? scheme.onSecondaryContainer
                                  : scheme.onPrimaryContainer,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'STEP ${step.number}',
                                  style: theme.textTheme.labelSmall?.copyWith(
                                    color: scheme.primary,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                                Text(
                                  step.title,
                                  style: theme.textTheme.titleMedium?.copyWith(
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Checkbox(
                            value: done,
                            onChanged: (v) {
                              setState(() {
                                if (v ?? false) {
                                  _completedSteps.add(step.number);
                                } else {
                                  _completedSteps.remove(step.number);
                                }
                              });
                            },
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Text(
                        step.summary,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: scheme.onSurfaceVariant,
                        ),
                      ),
                      const SizedBox(height: 10),
                      ...step.checklist.map(
                        (item) => Padding(
                          padding: const EdgeInsets.only(bottom: 6),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Icon(
                                Icons.arrow_right_rounded,
                                size: 18,
                                color: scheme.primary,
                              ),
                              const SizedBox(width: 6),
                              Expanded(child: Text(item)),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: scheme.surfaceContainerHighest,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          'Tip: ${step.tip}',
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: scheme.onSurfaceVariant,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          }),
        ],
      ),
    );
  }
}
