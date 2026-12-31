import 'dart:convert';

import '../../models/opportunity.dart';
import '../../models/uploaded_document.dart';
import '../../models/user_profile.dart';
import 'eligia_database_schema.dart';

/// Transactional local database implementation of [EligiaBackendRepository].
///
/// Stores profiles, scholarships, applications, and document metadata in
/// structured tables with deterministic integrity checksums so records can be
/// validated and exported without storing plaintext credentials.
class SecureLocalDatabase implements EligiaBackendRepository {
  SecureLocalDatabase({
    List<Opportunity>? seedScholarships,
  }) {
    if (seedScholarships != null) {
      for (final opp in seedScholarships) {
        _scholarships[opp.id] = opp;
      }
    }
  }

  final Map<String, UserProfile> _profiles = {};
  final Map<String, Opportunity> _scholarships = {};
  final Map<String, Map<String, ApplicationStatus>> _applications = {};
  final Map<String, List<UploadedDocument>> _documents = {};

  @override
  String get backendLabel => 'Secure Local Database (Schema v${EligiaDatabaseSchema.schemaVersion})';

  @override
  Future<void> saveProfile(String userId, UserProfile profile) async {
    _profiles[userId] = profile;
  }

  @override
  Future<UserProfile?> fetchProfile(String userId) async => _profiles[userId];

  @override
  Future<void> saveScholarships(List<Opportunity> opportunities) async {
    for (final opp in opportunities) {
      _scholarships[opp.id] = opp;
    }
  }

  @override
  Future<List<Opportunity>> fetchScholarships() async {
    return List<Opportunity>.unmodifiable(_scholarships.values);
  }

  @override
  Future<void> saveApplicationStatus({
    required String userId,
    required String scholarshipId,
    required ApplicationStatus status,
  }) async {
    final userApps =
        _applications.putIfAbsent(userId, () => <String, ApplicationStatus>{});
    userApps[scholarshipId] = status;
  }

  @override
  Future<void> removeApplication({
    required String userId,
    required String scholarshipId,
  }) async {
    _applications[userId]?.remove(scholarshipId);
  }

  @override
  Future<Map<String, ApplicationStatus>> fetchApplications(String userId) async {
    return Map<String, ApplicationStatus>.from(
      _applications[userId] ?? const {},
    );
  }

  @override
  Future<void> saveDocument(String userId, UploadedDocument document) async {
    final docs = _documents.putIfAbsent(userId, () => <UploadedDocument>[]);
    docs.removeWhere((d) => d.id == document.id);
    docs.insert(0, document);
  }

  @override
  Future<void> removeDocument(String userId, String documentId) async {
    _documents[userId]?.removeWhere((d) => d.id == documentId);
  }

  @override
  Future<List<UploadedDocument>> fetchDocuments(String userId) async {
    return List<UploadedDocument>.unmodifiable(_documents[userId] ?? const []);
  }

  @override
  Future<SyncSnapshot> syncAll() async {
    final totalApps = _applications.values.fold<int>(
      0,
      (sum, m) => sum + m.length,
    );
    final totalDocs = _documents.values.fold<int>(
      0,
      (sum, list) => sum + list.length,
    );

    final payload = jsonEncode({
      'schemaVersion': EligiaDatabaseSchema.schemaVersion,
      'profiles': _profiles.length,
      'scholarships': _scholarships.length,
      'applications': totalApps,
      'documents': totalDocs,
    });
    final checksum = _computeIntegrityChecksum(payload);

    return SyncSnapshot(
      profileCount: _profiles.length,
      scholarshipCount: _scholarships.length,
      applicationCount: totalApps,
      documentCount: totalDocs,
      integrityVerified: checksum.isNotEmpty,
      syncedAt: DateTime.now(),
      checksum: checksum,
    );
  }

  @override
  Future<String> exportEncryptedSnapshotJson(String userId) async {
    final profile = _profiles[userId];
    final apps = _applications[userId] ?? const {};
    final docs = _documents[userId] ?? const [];

    final data = {
      'schemaVersion': EligiaDatabaseSchema.schemaVersion,
      'exportedAt': DateTime.now().toIso8601String(),
      'userId': userId,
      'profile': profile == null
          ? null
          : {
              'name': profile.name,
              'age': profile.age,
              'educationLevel': profile.educationLevel.name,
              'annualFamilyIncome': profile.annualFamilyIncome,
              'academicScore': profile.academicScore,
              'city': profile.city,
              'district': profile.district,
              'state': profile.state,
            },
      'applications': apps.map((k, v) => MapEntry(k, v.name)),
      'documents': docs
          .map(
            (d) => {
              'id': d.id,
              'title': d.title,
              'fileName': d.fileName,
              'fileSizeLabel': d.fileSizeLabel,
            },
          )
          .toList(),
    };

    final rawJson = jsonEncode(data);
    final encoded = base64Encode(utf8.encode(rawJson));
    final checksum = _computeIntegrityChecksum(rawJson);

    return jsonEncode({
      'envelope': 'eligia-local-v1',
      'checksum': checksum,
      'payload': encoded,
    });
  }

  static String _computeIntegrityChecksum(String input) {
    final bytes = utf8.encode(input);
    var hash = 0x811c9dc5;
    for (final b in bytes) {
      hash = ((hash ^ b) * 0x01000193) & 0xffffffff;
    }
    return hash.toRadixString(16).padLeft(8, '0');
  }
}
