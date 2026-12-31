import '../models/opportunity.dart';
import '../models/uploaded_document.dart';
import '../models/user_profile.dart';

/// Relational database schema & contract for Eligia's backend storage.
///
/// Mirrors tables ready to deploy on PostgreSQL / Supabase or SQLite:
/// - `student_profiles`
/// - `scholarships`
/// - `applications`
/// - `uploaded_documents`
class EligiaDatabaseSchema {
  EligiaDatabaseSchema._();

  static const int schemaVersion = 1;

  static const List<String> tableNames = [
    'student_profiles',
    'scholarships',
    'applications',
    'uploaded_documents',
  ];

  static const String createTablesSql = '''
CREATE TABLE IF NOT EXISTS student_profiles (
  user_id TEXT PRIMARY KEY,
  full_name TEXT NOT NULL,
  age INTEGER NOT NULL CHECK (age BETWEEN 13 AND 99),
  education_level TEXT NOT NULL,
  institution TEXT,
  course TEXT,
  year_of_study TEXT,
  annual_family_income INTEGER NOT NULL CHECK (annual_family_income >= 0),
  academic_score REAL NOT NULL CHECK (academic_score BETWEEN 0 AND 100),
  city TEXT,
  district TEXT,
  state TEXT NOT NULL,
  postal_code TEXT,
  updated_at TEXT NOT NULL
);

CREATE TABLE IF NOT EXISTS scholarships (
  id TEXT PRIMARY KEY,
  title TEXT NOT NULL,
  provider TEXT NOT NULL,
  category TEXT NOT NULL,
  benefit_highlight TEXT NOT NULL,
  summary TEXT NOT NULL,
  deadline TEXT NOT NULL,
  region_label TEXT NOT NULL,
  max_annual_income INTEGER,
  min_age INTEGER NOT NULL,
  max_age INTEGER NOT NULL,
  min_academic_score REAL NOT NULL,
  apply_url_label TEXT NOT NULL
);

CREATE TABLE IF NOT EXISTS applications (
  id TEXT PRIMARY KEY,
  user_id TEXT NOT NULL REFERENCES student_profiles(user_id),
  scholarship_id TEXT NOT NULL REFERENCES scholarships(id),
  status TEXT NOT NULL CHECK (status IN ('pending','submitted','approved','rejected')),
  reminder_enabled INTEGER NOT NULL DEFAULT 0,
  updated_at TEXT NOT NULL,
  UNIQUE(user_id, scholarship_id)
);

CREATE TABLE IF NOT EXISTS uploaded_documents (
  id TEXT PRIMARY KEY,
  user_id TEXT NOT NULL REFERENCES student_profiles(user_id),
  title TEXT NOT NULL,
  file_name TEXT NOT NULL,
  file_size_label TEXT NOT NULL,
  uploaded_at TEXT NOT NULL
);
''';
}

class SyncSnapshot {
  const SyncSnapshot({
    required this.profileCount,
    required this.scholarshipCount,
    required this.applicationCount,
    required this.documentCount,
    required this.integrityVerified,
    required this.syncedAt,
    required this.checksum,
  });

  final int profileCount;
  final int scholarshipCount;
  final int applicationCount;
  final int documentCount;
  final bool integrityVerified;
  final DateTime syncedAt;
  final String checksum;
}

/// Abstract backend repository allowing drop-in swap between local secure store
/// and a remote cloud database (e.g., Supabase / Firebase / REST API).
abstract class EligiaBackendRepository {
  String get backendLabel;

  Future<void> saveProfile(String userId, UserProfile profile);
  Future<UserProfile?> fetchProfile(String userId);

  Future<void> saveScholarships(List<Opportunity> opportunities);
  Future<List<Opportunity>> fetchScholarships();

  Future<void> saveApplicationStatus({
    required String userId,
    required String scholarshipId,
    required ApplicationStatus status,
  });
  Future<void> removeApplication({
    required String userId,
    required String scholarshipId,
  });
  Future<Map<String, ApplicationStatus>> fetchApplications(String userId);

  Future<void> saveDocument(String userId, UploadedDocument document);
  Future<void> removeDocument(String userId, String documentId);
  Future<List<UploadedDocument>> fetchDocuments(String userId);

  Future<SyncSnapshot> syncAll();
  Future<String> exportEncryptedSnapshotJson(String userId);
}
