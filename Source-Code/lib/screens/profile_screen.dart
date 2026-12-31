import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../data/profile_options.dart';
import '../models/opportunity.dart';
import '../models/user_profile.dart';
import '../state/eligia_state.dart';
import '../widgets/profile/profile_widgets.dart';

class StudentProfileScreen extends StatefulWidget {
  const StudentProfileScreen({
    super.key,
    required this.state,
  });

  final EligiaState state;

  @override
  State<StudentProfileScreen> createState() => _StudentProfileScreenState();
}

class _StudentProfileScreenState extends State<StudentProfileScreen> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _nameController;
  late final TextEditingController _ageController;
  late final TextEditingController _institutionController;
  late final TextEditingController _courseController;
  late final TextEditingController _incomeController;
  late final TextEditingController _cityController;
  late final TextEditingController _districtController;
  late final TextEditingController _postalCodeController;

  late EducationLevel _educationLevel;
  late String _yearOfStudy;
  late double _academicScore;
  late String _selectedState;

  @override
  void initState() {
    super.initState();
    final p = widget.state.profile;
    _nameController = TextEditingController(text: p.name);
    _ageController = TextEditingController(text: p.age.toString());
    _institutionController = TextEditingController(text: p.institution);
    _courseController = TextEditingController(text: p.course);
    _incomeController = TextEditingController(
      text: p.annualFamilyIncome.toString(),
    );
    _cityController = TextEditingController(text: p.city);
    _districtController = TextEditingController(text: p.district);
    _postalCodeController = TextEditingController(text: p.postalCode);

    _educationLevel = p.educationLevel;
    _yearOfStudy = p.yearOfStudy;
    _academicScore = p.academicScore;
    _selectedState = ProfileOptions.states.contains(p.state)
        ? p.state
        : ProfileOptions.states.first;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _ageController.dispose();
    _institutionController.dispose();
    _courseController.dispose();
    _incomeController.dispose();
    _cityController.dispose();
    _districtController.dispose();
    _postalCodeController.dispose();
    super.dispose();
  }

  UserProfile _draftProfile() {
    final parsedAge = int.tryParse(_ageController.text.trim()) ?? widget.state.profile.age;
    final parsedIncome =
        int.tryParse(_incomeController.text.trim()) ?? widget.state.profile.annualFamilyIncome;

    return widget.state.profile.copyWith(
      name: _nameController.text.trim(),
      age: parsedAge.clamp(13, 99),
      educationLevel: _educationLevel,
      institution: _institutionController.text.trim(),
      course: _courseController.text.trim(),
      yearOfStudy: _yearOfStudy,
      annualFamilyIncome: parsedIncome < 0 ? 0 : parsedIncome,
      academicScore: _academicScore,
      city: _cityController.text.trim(),
      district: _districtController.text.trim(),
      state: _selectedState,
      postalCode: _postalCodeController.text.trim(),
    );
  }

  void _stepAge(int delta) {
    final current = int.tryParse(_ageController.text.trim()) ?? 20;
    final next = (current + delta).clamp(13, 99);
    setState(() => _ageController.text = next.toString());
  }

  void _saveProfile() {
    FocusScope.of(context).unfocus();
    if (!(_formKey.currentState?.validate() ?? false)) return;

    final updated = _draftProfile();
    widget.state.updateProfile(updated);

    final matches = widget.state.eligibleOpportunities.length;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        content: Text(
          'Profile saved! You now match $matches eligible opportunities.',
        ),
      ),
    );
  }

  void _resetDefaults() {
    const defaults = UserProfile();
    setState(() {
      _nameController.text = defaults.name;
      _ageController.text = defaults.age.toString();
      _institutionController.text = defaults.institution;
      _courseController.text = defaults.course;
      _incomeController.text = defaults.annualFamilyIncome.toString();
      _cityController.text = defaults.city;
      _districtController.text = defaults.district;
      _postalCodeController.text = defaults.postalCode;
      _educationLevel = defaults.educationLevel;
      _yearOfStudy = defaults.yearOfStudy;
      _academicScore = defaults.academicScore;
      _selectedState = defaults.state;
    });
    widget.state.updateProfile(defaults);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        behavior: SnackBarBehavior.floating,
        content: Text('Profile reset to default sample details.'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final draft = _draftProfile();
    final eligibleCount = widget.state.eligibleOpportunities.length;

    return SafeArea(
      child: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 36),
          children: [
            Text('Student Profile', style: theme.textTheme.headlineMedium),
            const SizedBox(height: 4),
            Text(
              'Keep your personal, education, income, and location details updated '
              'for accurate scholarship matches.',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: scheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 16),

            ProfileHeroCard(
              profile: draft,
              eligibleCount: eligibleCount,
              email: widget.state.currentUser?.email,
            ),
            const SizedBox(height: 18),

            // 1. Personal Details (Name & Age)
            ProfileSectionCard(
              icon: Icons.person_outline_rounded,
              title: 'Personal Details',
              subtitle: 'Your identity and age eligibility bracket',
              children: [
                TextFormField(
                  controller: _nameController,
                  textCapitalization: TextCapitalization.words,
                  onChanged: (_) => setState(() {}),
                  validator: (v) {
                    if ((v?.trim() ?? '').length < 2) {
                      return 'Enter your full name (min 2 characters)';
                    }
                    return null;
                  },
                  decoration: const InputDecoration(
                    labelText: 'Full Name',
                    hintText: 'Kavya R',
                    prefixIcon: Icon(Icons.badge_outlined),
                  ),
                ),
                const SizedBox(height: 14),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: TextFormField(
                        controller: _ageController,
                        keyboardType: TextInputType.number,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                          LengthLimitingTextInputFormatter(2),
                        ],
                        onChanged: (_) => setState(() {}),
                        validator: (v) {
                          final age = int.tryParse(v ?? '');
                          if (age == null || age < 13 || age > 99) {
                            return 'Age must be 13–99';
                          }
                          return null;
                        },
                        decoration: const InputDecoration(
                          labelText: 'Age (Years)',
                          prefixIcon: Icon(Icons.cake_outlined),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Padding(
                      padding: const EdgeInsets.only(top: 4),
                      child: Row(
                        children: [
                          IconButton.filledTonal(
                            tooltip: 'Decrease age',
                            onPressed: () => _stepAge(-1),
                            icon: const Icon(Icons.remove_rounded),
                          ),
                          const SizedBox(width: 6),
                          IconButton.filledTonal(
                            tooltip: 'Increase age',
                            onPressed: () => _stepAge(1),
                            icon: const Icon(Icons.add_rounded),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 14),

            // 2. Education Details
            ProfileSectionCard(
              icon: Icons.school_outlined,
              title: 'Education Details',
              subtitle: 'Current level, institution, and academic score',
              children: [
                Text('Education Level', style: theme.textTheme.labelLarge),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: EducationLevel.values.map((level) {
                    return ChoiceChip(
                      selected: _educationLevel == level,
                      label: Text(level.label),
                      onSelected: (_) => setState(() => _educationLevel = level),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 14),
                TextFormField(
                  controller: _institutionController,
                  textCapitalization: TextCapitalization.words,
                  onChanged: (_) => setState(() {}),
                  decoration: const InputDecoration(
                    labelText: 'School / College / University',
                    prefixIcon: Icon(Icons.account_balance_outlined),
                  ),
                ),
                const SizedBox(height: 14),
                TextFormField(
                  controller: _courseController,
                  textCapitalization: TextCapitalization.words,
                  onChanged: (_) => setState(() {}),
                  decoration: const InputDecoration(
                    labelText: 'Course / Degree / Stream',
                    prefixIcon: Icon(Icons.menu_book_outlined),
                  ),
                ),
                const SizedBox(height: 14),
                ProfileDropdownField(
                  label: 'Year of Study',
                  icon: Icons.calendar_today_outlined,
                  value: _yearOfStudy,
                  items: ProfileOptions.yearsOfStudy,
                  onChanged: (v) => setState(() => _yearOfStudy = v),
                ),
                const SizedBox(height: 14),
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        'Academic Percentage',
                        style: theme.textTheme.labelLarge,
                      ),
                    ),
                    Text(
                      '${_academicScore.toStringAsFixed(0)}%',
                      style: theme.textTheme.labelLarge?.copyWith(
                        color: scheme.primary,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),
                Slider(
                  value: _academicScore,
                  min: 40,
                  max: 100,
                  divisions: 60,
                  onChanged: (v) => setState(() => _academicScore = v),
                ),
              ],
            ),
            const SizedBox(height: 14),

            // 3. Income Details
            ProfileSectionCard(
              icon: Icons.payments_outlined,
              title: 'Income Details',
              subtitle: 'Annual family income determines need-based aid',
              children: [
                TextFormField(
                  controller: _incomeController,
                  keyboardType: TextInputType.number,
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  onChanged: (_) => setState(() {}),
                  validator: (v) {
                    final amt = int.tryParse(v ?? '');
                    if (amt == null || amt <= 0) {
                      return 'Enter a valid annual income amount';
                    }
                    return null;
                  },
                  decoration: const InputDecoration(
                    labelText: 'Annual Family Income (INR)',
                    hintText: '380000',
                    prefixIcon: Icon(Icons.currency_rupee_rounded),
                  ),
                ),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: ProfileOptions.incomePresets.map((preset) {
                    final selected =
                        (int.tryParse(_incomeController.text.trim()) ?? 0) ==
                            preset.$2;
                    return ChoiceChip(
                      selected: selected,
                      label: Text(preset.$1),
                      onSelected: (_) => setState(
                        () => _incomeController.text = preset.$2.toString(),
                      ),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 10),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: scheme.secondaryContainer.withValues(alpha: 0.65),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        Icons.verified_outlined,
                        size: 18,
                        color: scheme.onSecondaryContainer,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          'Stored strictly on-device for instant eligibility checks.',
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: scheme.onSecondaryContainer,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),

            // 4. Location Details
            ProfileSectionCard(
              icon: Icons.location_on_outlined,
              title: 'Location Details',
              subtitle: 'Helps match state and district-specific schemes',
              children: [
                ProfileDropdownField(
                  label: 'State / Union Territory',
                  icon: Icons.map_outlined,
                  value: _selectedState,
                  items: ProfileOptions.states,
                  onChanged: (v) => setState(() => _selectedState = v),
                ),
                const SizedBox(height: 14),
                TextFormField(
                  controller: _cityController,
                  textCapitalization: TextCapitalization.words,
                  onChanged: (_) => setState(() {}),
                  validator: (v) {
                    if ((v?.trim() ?? '').isEmpty) {
                      return 'Please enter your city or town';
                    }
                    return null;
                  },
                  decoration: const InputDecoration(
                    labelText: 'City / Town',
                    prefixIcon: Icon(Icons.location_city_outlined),
                  ),
                ),
                const SizedBox(height: 14),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      flex: 3,
                      child: TextFormField(
                        controller: _districtController,
                        textCapitalization: TextCapitalization.words,
                        onChanged: (_) => setState(() {}),
                        decoration: const InputDecoration(
                          labelText: 'District',
                          prefixIcon: Icon(Icons.apartment_outlined),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      flex: 2,
                      child: TextFormField(
                        controller: _postalCodeController,
                        keyboardType: TextInputType.number,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                          LengthLimitingTextInputFormatter(6),
                        ],
                        onChanged: (_) => setState(() {}),
                        validator: (v) {
                          final code = (v ?? '').trim();
                          if (code.isNotEmpty && code.length != 6) {
                            return '6 digits';
                          }
                          return null;
                        },
                        decoration: const InputDecoration(
                          labelText: 'PIN Code',
                          hintText: '641014',
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 22),

            // Save & Reset Actions
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: _resetDefaults,
                    icon: const Icon(Icons.restart_alt_rounded, size: 18),
                    label: const Text('Reset'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  flex: 2,
                  child: FilledButton.icon(
                    onPressed: _saveProfile,
                    icon: const Icon(Icons.save_rounded, size: 18),
                    label: const Text('Save Profile'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
