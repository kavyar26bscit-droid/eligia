/// Reference presets used in the Student Profile editor.
class ProfileOptions {
  ProfileOptions._();

  static const List<String> states = [
    'Andhra Pradesh',
    'Assam',
    'Bihar',
    'Chhattisgarh',
    'Delhi',
    'Goa',
    'Gujarat',
    'Haryana',
    'Himachal Pradesh',
    'Jharkhand',
    'Karnataka',
    'Kerala',
    'Madhya Pradesh',
    'Maharashtra',
    'Odisha',
    'Punjab',
    'Rajasthan',
    'Tamil Nadu',
    'Telangana',
    'Uttar Pradesh',
    'Uttarakhand',
    'West Bengal',
  ];

  static const List<String> yearsOfStudy = [
    '1st Year',
    '2nd Year',
    '3rd Year',
    '4th Year',
    'Final Year',
    'Completed / Alumni',
  ];

  static const List<(String label, int amount)> incomePresets = [
    ('₹2 Lakh', 200000),
    ('₹4 Lakh', 400000),
    ('₹6 Lakh', 600000),
    ('₹10 Lakh', 1000000),
  ];
}
