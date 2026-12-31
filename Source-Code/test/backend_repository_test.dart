import 'dart:convert';

import 'package:eligia/data/database/eligia_database_schema.dart';
import 'package:eligia/data/database/secure_local_database.dart';
import 'package:eligia/data/sample_opportunities.dart';
import 'package:eligia/models/opportunity.dart';
import 'package:eligia/models/uploaded_document.dart';
import 'package:eligia/models/user_profile.dart';
import 'package:eligia/state/eligia_state.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('SecureLocalDatabase persists profiles, scholarships, applications, and docs', () async {
    final catalog = buildSampleOpportunities();
    final db = SecureLocalDatabase(seedScholarships: catalog);
    const userId = 'student-01';
    const profile = UserProfile(name: 'Kavya R', city: 'Coimbatore');

    await db.saveProfile(userId, profile);
    final loadedProfile = await db.fetchProfile(userId);
    expect(loadedProfile?.name, 'Kavya R');

    await db.saveApplicationStatus(
      userId: userId,
      scholarshipId: catalog.first.id,
      status: ApplicationStatus.submitted,
    );
    final apps = await db.fetchApplications(userId);
    expect(apps[catalog.first.id], ApplicationStatus.submitted);

    final doc = UploadedDocument(
      id: 'd1',
      title: 'Income Certificate',
      fileName: 'income.pdf',
      fileSizeLabel: '300 KB',
      uploadedAt: DateTime(2026, 12, 31),
    );
    await db.saveDocument(userId, doc);
    expect((await db.fetchDocuments(userId)).length, 1);

    final snapshot = await db.syncAll();
    expect(snapshot.profileCount, 1);
    expect(snapshot.scholarshipCount, catalog.length);
    expect(snapshot.applicationCount, 1);
    expect(snapshot.documentCount, 1);
    expect(snapshot.integrityVerified, isTrue);

    final backupJson = await db.exportEncryptedSnapshotJson(userId);
    final decoded = jsonDecode(backupJson) as Map<String, dynamic>;
    expect(decoded['envelope'], 'eligia-local-v1');
    expect(decoded['checksum'], isNotEmpty);
    expect(decoded['payload'], isNotEmpty);
  });

  test('EligiaDatabaseSchema defines all four core tables', () {
    expect(
      EligiaDatabaseSchema.tableNames,
      containsAll([
        'student_profiles',
        'scholarships',
        'applications',
        'uploaded_documents',
      ]),
    );
    expect(EligiaDatabaseSchema.createTablesSql, contains('CREATE TABLE'));
  });

  test('EligiaState syncs updates to repository', () async {
    final db = SecureLocalDatabase();
    final state = EligiaState(repository: db);
    final snap = await state.syncWithBackend();

    expect(snap.scholarshipCount, state.opportunities.length);
    expect(snap.applicationCount, state.savedStatuses.length);
    expect(snap.integrityVerified, isTrue);
  });
}
