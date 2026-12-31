import 'opportunity.dart';

class UserProfile {
  const UserProfile({
    this.name = 'Kavya',
    this.age = 20,
    this.educationLevel = EducationLevel.undergraduate,
    this.annualFamilyIncome = 380000,
    this.academicScore = 82.0,
    this.state = 'Tamil Nadu',
    this.interests = const {'STEM', 'Merit', 'Need-Based', 'Research'},
  });

  final String name;
  final int age;
  final EducationLevel educationLevel;
  final int annualFamilyIncome;
  final double academicScore;
  final String state;
  final Set<String> interests;

  UserProfile copyWith({
    String? name,
    int? age,
    EducationLevel? educationLevel,
    int? annualFamilyIncome,
    double? academicScore,
    String? state,
    Set<String>? interests,
  }) {
    return UserProfile(
      name: name ?? this.name,
      age: age ?? this.age,
      educationLevel: educationLevel ?? this.educationLevel,
      annualFamilyIncome: annualFamilyIncome ?? this.annualFamilyIncome,
      academicScore: academicScore ?? this.academicScore,
      state: state ?? this.state,
      interests: interests ?? this.interests,
    );
  }
}
