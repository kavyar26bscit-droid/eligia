/// Supported display languages in Eligia.
enum AppLanguage {
  en('English', 'EN'),
  ta('தமிழ்', 'தமிழ்');

  const AppLanguage(this.nativeName, this.shortLabel);

  final String nativeName;
  final String shortLabel;

  AppLanguage get next => this == AppLanguage.en ? AppLanguage.ta : AppLanguage.en;
}

/// Lightweight, zero-dependency localization helper for English and Tamil.
class AppStrings {
  const AppStrings(this.language);

  final AppLanguage language;

  bool get isTamil => language == AppLanguage.ta;

  String get appTagline => isTamil
      ? 'உங்களுக்கான வாய்ப்புகளைக் கண்டறியுங்கள்'
      : 'Discover what you qualify for';

  // Bottom navigation
  String get navHome => isTamil ? 'முகப்பு' : 'Home';
  String get navExplore => isTamil ? 'தேடல்' : 'Explore';
  String get navChecker => isTamil ? 'தகுதி' : 'Checker';
  String get navSaved => isTamil ? 'சேமிப்பு' : 'Saved';
  String get navProfile => isTamil ? 'சுயவிவரம்' : 'Profile';

  // Home screen
  String greeting(String firstName) =>
      isTamil ? 'வணக்கம், $firstName 👋' : 'Hello, $firstName 👋';

  String get homeSubtitle => isTamil
      ? 'உதவித்தொகைகள், அரசு சேவைகள் மற்றும் தகுதிச் சோதனைகளை ஆராயுங்கள்.'
      : 'Explore scholarships, essential govt. services, and instant checks.';

  String get eligibilityReadiness =>
      isTamil ? 'தகுதித் தயார்நிலை' : 'ELIGIBILITY READINESS';

  String strongMatchesReady(int count) => isTamil
      ? '$count சிறந்த பொருத்தங்கள் தயாராக உள்ளன'
      : '$count strong matches ready';

  String get updateProfile => isTamil ? 'சுயவிவரம்' : 'Update Profile';
  String get browseAll => isTamil ? 'அனைத்தும்' : 'Browse All';

  String get quickAccess => isTamil ? 'விரைவு அணுகல்' : 'Quick Access';
  String get quickAccessSubtitle => isTamil
      ? 'செயல்களை வேகமாக முடிக்க குறுக்குவழிகள்'
      : 'Shortcuts to get things done faster';

  String get dashboardTitle =>
      isTamil ? 'உதவித்தொகை டாஷ்போர்டு' : 'Scholarships Dashboard';
  String get dashboardSubtitle => isTamil
      ? 'கிடைக்கும் உதவித்தொகைகள் & பரிந்துரைகள்'
      : 'View available scholarships & personalized picks';

  String get assistantTitle => isTamil ? 'எலிஜியா AI உதவி' : 'Ask Eligia AI';
  String get assistantSubtitle => isTamil
      ? 'தகுதி, கடைசி தேதி & ஆவணங்கள் பற்றிய உடனடி பதில்'
      : 'Get instant answers on eligibility, deadlines & docs';

  String get guideTitle => isTamil ? 'விண்ணப்ப வழிகாட்டி' : 'Application Guide';
  String get guideSubtitle => isTamil
      ? 'உதவித்தொகைக்கு விண்ணப்பிக்க 5 எளிய படிகள்'
      : '5-step walkthrough to apply for scholarships';

  String get scholarshipCategories =>
      isTamil ? 'உதவித்தொகை வகைகள்' : 'Scholarship Categories';
  String get scholarshipCategoriesSubtitle => isTamil
      ? 'பொருந்தும் திட்டங்களைக் காண ஒரு வகையைத் தேர்வுசெய்க'
      : 'Pick a track to view matching programs';

  String get governmentServices =>
      isTamil ? 'அரசு சேவைகள்' : 'Government Services';
  String get governmentServicesSubtitle => isTamil
      ? 'விண்ணப்பிக்கத் தேவையான சான்றிதழ்கள் & திட்டங்கள்'
      : 'Certificates & schemes you need to apply';

  String get topMatches =>
      isTamil ? 'உங்களுக்குப் பொருத்தமானவை' : 'Top Matches for You';
  String get topMatchesSubtitle => isTamil
      ? 'உங்கள் சுயவிவரத்தின் அடிப்படையில் வரிசைப்படுத்தப்பட்டது'
      : 'Ranked highest by your profile';

  String get closingSoon =>
      isTamil ? 'விரைவில் முடிவடைபவை' : 'Closing Soon';
  String get closingSoonSubtitle => isTamil
      ? 'கடைசி தேதிக்குள் விண்ணப்பிக்கவும்'
      : 'Apply before these deadlines pass';

  String get suggestedScholarships =>
      isTamil ? 'பரிந்துரைக்கப்பட்ட உதவித்தொகைகள்' : 'Suggested Scholarships';
  String suggestedSubtitle(String firstName) => isTamil
      ? '$firstName சுயவிவரத்திற்கு ஏற்றவை'
      : 'Tailored to $firstName\'s profile';

  // Stats
  String get statEligible => isTamil ? 'தகுதியானவை' : 'Eligible';
  String get statClosingSoon => isTamil ? 'விரைவில் முடிவு' : 'Closing Soon';
  String get statSaved => isTamil ? 'சேமித்தவை' : 'Saved';

  // Actions
  String get seeAll => isTamil ? 'அனைத்தும்' : 'See all';
  String get viewAll => isTamil ? 'அனைத்தும்' : 'View all';
  String get explore => isTamil ? 'தேடல்' : 'Explore';
  String get view => isTamil ? 'காண்க' : 'View';
  String get dashboard => isTamil ? 'டாஷ்போர்டு' : 'Dashboard';
  String get languageLabel => isTamil ? 'மொழி' : 'Language';
  String get switchLanguageTooltip =>
      isTamil ? 'Change language to English' : 'தமிழ் மொழிக்கு மாற்றுக';
}
