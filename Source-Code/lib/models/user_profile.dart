import 'opportunity.dart';

class UserProfile {
  const UserProfile({
    this.name = 'Kavya',
    this.age = 20,
    this.educationLevel = EducationLevel.undergraduate,
    this.institution = 'KPR College of Arts Science & Research',
    this.course = 'B.Sc Information Technology',
    this.yearOfStudy = '2nd Year',
    this.annualFamilyIncome = 380000,
    this.academicScore = 82.0,
    this.city = 'Coimbatore',
    this.district = 'Coimbatore',
    this.state = 'Tamil Nadu',
    this.postalCode = '641014',
    this.interests = const {'STEM', 'Merit', 'Need-Based', 'Research'},
  });

  final String name;
  final int age;
  final EducationLevel educationLevel;
  final String institution;
  final String course;
  final String yearOfStudy;
  final int annualFamilyIncome;
  final double academicScore;
  final String city;
  final String district;
  final String state;
  final String postalCode;
  final Set<String> interests;

  String get firstName {
    final trimmed = name.trim();
    if (trimmed.isEmpty) return 'Student';
    return trimmed.split(RegExp(r'\s+')).first;
  }

  String get initials {
    final parts = name.trim().split(RegExp(r'\s+'));
    if (parts.isEmpty || parts.first.isEmpty) return 'S';
    if (parts.length == 1) return parts.first[0].toUpperCase();
    return '${parts.first[0]}${parts.last[0]}'.toUpperCase();
  }

  String get formattedLocation {
    final cityText = city.trim();
    final stateText = state.trim();
    if (cityText.isNotEmpty && stateText.isNotEmpty) {
      return '$cityText, $stateText';
    }
    return stateText.isNotEmpty ? stateText : cityText;
  }

  int get completionPercent {
    var filled = 0;
    const total = 10;
    if (name.trim().isNotEmpty) filled++;
    if (age >= 13 && age <= 99) filled++;
    filled++; // educationLevel is always selected
    if (institution.trim().isNotEmpty) filled++;
    if (course.trim().isNotEmpty) filled++;
    if (yearOfStudy.trim().isNotEmpty) filled++;
    if (annualFamilyIncome > 0) filled++;
    if (city.trim().isNotEmpty) filled++;
    if (state.trim().isNotEmpty) filled++;
    if (postalCode.trim().length == 6) filled++;
    return ((filled / total) * 100).round();
  }

  UserProfile copyWith({
    String? name,
    int? age,
    EducationLevel? educationLevel,
    String? institution,
    String? course,
    String? yearOfStudy,
    int? annualFamilyIncome,
    double? academicScore,
    String? city,
    String? district,
    String? state,
    String? postalCode,
    Set<String>? interests,
  }) {
    return UserProfile(
      name: name ?? this.name,
      age: age ?? this.age,
      educationLevel: educationLevel ?? this.educationLevel,
      institution: institution ?? this.institution,
      course: course ?? this.course,
      yearOfStudy: yearOfStudy ?? this.yearOfStudy,
      annualFamilyIncome: annualFamilyIncome ?? this.annualFamilyIncome,
      academicScore: academicScore ?? this.academicScore,
      city: city ?? this.city,
      district: district ?? this.district,
      state: state ?? this.state,
      postalCode: postalCode ?? this.postalCode,
      interests: interests ?? this.interests,
    );
  }
}
