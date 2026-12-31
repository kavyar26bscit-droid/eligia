import 'package:flutter/material.dart';

import '../data/database/eligia_database_schema.dart';
import '../data/database/secure_local_database.dart';
import '../l10n/app_strings.dart';
import '../models/app_notification.dart';
import '../models/auth_user.dart';
import '../models/opportunity.dart';
import '../models/uploaded_document.dart';
import '../data/sample_opportunities.dart';
import '../models/eligibility_result.dart';
import '../models/user_profile.dart';
import '../services/auth_service.dart';
import '../services/eligibility_engine.dart';

/// Shared application state powering all Eligia tabs and authentication.
class EligiaState extends ChangeNotifier {
  EligiaState({
    List<Opportunity>? opportunities,
    UserProfile? initialProfile,
    AuthService? authService,
    EligiaBackendRepository? repository,
  })  : _opportunities = opportunities ?? buildSampleOpportunities(),
        _profile = initialProfile ?? const UserProfile(),
        _authService = authService ?? AuthService(),
        _repository = repository ?? SecureLocalDatabase() {
    _savedStatuses['merit-bright-2027'] = ApplicationStatus.submitted;
    _savedStatuses['state-higher-ed-scheme'] = ApplicationStatus.pending;
    _seedRepository();
  }

  final List<Opportunity> _opportunities;
  final AuthService _authService;
  final EligiaBackendRepository _repository;
  SyncSnapshot? _lastSyncSnapshot;
  UserProfile _profile;
  ThemeMode _themeMode = ThemeMode.system;
  AppLanguage _language = AppLanguage.en;
  bool _guestMode = false;
  final Map<String, ApplicationStatus> _savedStatuses = {};
  final Map<String, Set<String>> _checkedDocuments = {};
  final Set<String> _reminderIds = {'merit-bright-2027', 'green-campus-grant'};
  final Set<String> _favoriteIds = {'merit-bright-2027'};
  final List<UploadedDocument> _uploadedDocuments = [
    UploadedDocument(
      id: 'doc-1',
      title: 'Aadhaar / Government Photo ID',
      fileName: 'aadhaar_kavya_verified.pdf',
      fileSizeLabel: '420 KB',
      uploadedAt: DateTime(2026, 12, 30),
    ),
    UploadedDocument(
      id: 'doc-2',
      title: 'Latest Semester Marksheet',
      fileName: 'sem4_marksheet.pdf',
      fileSizeLabel: '685 KB',
      uploadedAt: DateTime(2026, 12, 31),
    ),
  ];
  final List<AppNotification> _notifications = [
    AppNotification(
      id: 'notif-1',
      title: 'New Scholarship Added',
      message:
          'National Merit Scholars Program is open for applications — up to ₹75,000/year.',
      type: NotificationType.newScholarship,
      createdAt: DateTime(2026, 12, 31, 10, 30),
      opportunityId: 'merit-bright-2027',
    ),
    AppNotification(
      id: 'notif-2',
      title: 'Application Status: Submitted',
      message:
          'Your application for National Merit Scholars Program is marked Submitted.',
      type: NotificationType.applicationUpdate,
      createdAt: DateTime(2026, 12, 31, 14, 15),
      opportunityId: 'merit-bright-2027',
    ),
    AppNotification(
      id: 'notif-3',
      title: 'Closing Soon Reminder',
      message: 'Green Campus Seed Grant closes in 9 days. Review your documents!',
      type: NotificationType.deadlineReminder,
      createdAt: DateTime(2026, 12, 31, 16, 0),
      opportunityId: 'green-campus-grant',
      isRead: true,
    ),
  ];

  List<Opportunity> get opportunities => List.unmodifiable(_opportunities);
  UserProfile get profile => _profile;
  ThemeMode get themeMode => _themeMode;
  AppLanguage get language => _language;
  AppStrings get strings => AppStrings(_language);
  AuthUser? get currentUser => _authService.currentUser;
  bool get isAuthenticated => _authService.isAuthenticated;
  bool get isGuestMode => _guestMode;
  Map<String, ApplicationStatus> get savedStatuses => Map.unmodifiable(_savedStatuses);
  List<UploadedDocument> get uploadedDocuments =>
      List.unmodifiable(_uploadedDocuments);
  List<AppNotification> get notifications => List.unmodifiable(_notifications);
  int get unreadNotificationCount =>
      _notifications.where((n) => !n.isRead).length;

  void _pushNotification({
    required String title,
    required String message,
    required NotificationType type,
    String? opportunityId,
  }) {
    _notifications.insert(
      0,
      AppNotification(
        id: 'notif-${DateTime.now().microsecondsSinceEpoch}',
        title: title,
        message: message,
        type: type,
        createdAt: DateTime.now(),
        opportunityId: opportunityId,
      ),
    );
  }

  void markNotificationRead(String id) {
    final index = _notifications.indexWhere((n) => n.id == id);
    if (index == -1 || _notifications[index].isRead) return;
    _notifications[index] = _notifications[index].copyWith(isRead: true);
    notifyListeners();
  }

  void markAllNotificationsRead() {
    var changed = false;
    for (var i = 0; i < _notifications.length; i++) {
      if (!_notifications[i].isRead) {
        _notifications[i] = _notifications[i].copyWith(isRead: true);
        changed = true;
      }
    }
    if (changed) notifyListeners();
  }

  void clearNotifications() {
    if (_notifications.isEmpty) return;
    _notifications.clear();
    notifyListeners();
  }

  String get _activeUserId => _authService.currentUser?.id ?? 'guest-local';
  String get backendLabel => _repository.backendLabel;
  SyncSnapshot? get lastSyncSnapshot => _lastSyncSnapshot;

  Future<void> _seedRepository() async {
    await _repository.saveScholarships(_opportunities);
    await _repository.saveProfile(_activeUserId, _profile);
    for (final entry in _savedStatuses.entries) {
      await _repository.saveApplicationStatus(
        userId: _activeUserId,
        scholarshipId: entry.key,
        status: entry.value,
      );
    }
    for (final doc in _uploadedDocuments) {
      await _repository.saveDocument(_activeUserId, doc);
    }
    _lastSyncSnapshot = await _repository.syncAll();
  }

  Future<SyncSnapshot> syncWithBackend() async {
    await _repository.saveProfile(_activeUserId, _profile);
    await _repository.saveScholarships(_opportunities);
    for (final entry in _savedStatuses.entries) {
      await _repository.saveApplicationStatus(
        userId: _activeUserId,
        scholarshipId: entry.key,
        status: entry.value,
      );
    }
    for (final doc in _uploadedDocuments) {
      await _repository.saveDocument(_activeUserId, doc);
    }
    final snapshot = await _repository.syncAll();
    _lastSyncSnapshot = snapshot;
    notifyListeners();
    return snapshot;
  }

  Future<String> exportUserBackupJson() {
    return _repository.exportEncryptedSnapshotJson(_activeUserId);
  }

  void addOpportunity(Opportunity opportunity) {
    _opportunities.insert(0, opportunity);
    _repository.saveScholarships(_opportunities);
    _pushNotification(
      title: 'New Scholarship: ${opportunity.title}',
      message: '${opportunity.provider} · ${opportunity.benefitHighlight}',
      type: NotificationType.newScholarship,
      opportunityId: opportunity.id,
    );
    notifyListeners();
  }

  void updateOpportunity(Opportunity updated) {
    final index = _opportunities.indexWhere((o) => o.id == updated.id);
    if (index == -1) return;
    _opportunities[index] = updated;
    _repository.saveScholarships(_opportunities);
    notifyListeners();
  }

  void deleteOpportunity(String opportunityId) {
    _opportunities.removeWhere((o) => o.id == opportunityId);
    _savedStatuses.remove(opportunityId);
    _reminderIds.remove(opportunityId);
    _favoriteIds.remove(opportunityId);
    _checkedDocuments.remove(opportunityId);
    _repository.removeApplication(
      userId: _activeUserId,
      scholarshipId: opportunityId,
    );
    _repository.saveScholarships(_opportunities);
    notifyListeners();
  }

  void uploadDocument({
    required String title,
    required String fileName,
    String fileSizeLabel = '512 KB',
  }) {
    final doc = UploadedDocument(
      id: 'doc-${DateTime.now().millisecondsSinceEpoch}',
      title: title.trim(),
      fileName: fileName.trim(),
      fileSizeLabel: fileSizeLabel,
      uploadedAt: DateTime.now(),
    );
    _uploadedDocuments.insert(0, doc);
    _repository.saveDocument(_activeUserId, doc);
    notifyListeners();
  }

  void removeDocument(String id) {
    _uploadedDocuments.removeWhere((d) => d.id == id);
    _repository.removeDocument(_activeUserId, id);
    notifyListeners();
  }

  AuthResult register({
    required String fullName,
    required String email,
    required String password,
  }) {
    final result = _authService.register(
      fullName: fullName,
      email: email,
      password: password,
    );
    if (result.success && result.user != null) {
      _guestMode = false;
      final firstName = result.user!.fullName.split(' ').first;
      _profile = _profile.copyWith(name: firstName);
      notifyListeners();
    }
    return result;
  }

  AuthResult login({
    required String email,
    required String password,
  }) {
    final result = _authService.login(email: email, password: password);
    if (result.success && result.user != null) {
      _guestMode = false;
      final firstName = result.user!.fullName.split(' ').first;
      _profile = _profile.copyWith(name: firstName);
      notifyListeners();
    }
    return result;
  }

  AuthResult requestPasswordReset(String email) {
    return _authService.requestPasswordReset(email);
  }

  void enterGuestMode() {
    _guestMode = true;
    notifyListeners();
  }

  void logout() {
    _authService.logout();
    _guestMode = false;
    notifyListeners();
  }

  void updateProfile(UserProfile updated) {
    _profile = updated;
    _repository.saveProfile(_activeUserId, updated);
    notifyListeners();
  }

  void cycleThemeMode() {
    switch (_themeMode) {
      case ThemeMode.system:
        _themeMode = ThemeMode.light;
      case ThemeMode.light:
        _themeMode = ThemeMode.dark;
      case ThemeMode.dark:
        _themeMode = ThemeMode.system;
    }
    notifyListeners();
  }

  void setLanguage(AppLanguage language) {
    if (_language == language) return;
    _language = language;
    notifyListeners();
  }

  void toggleLanguage() {
    _language = _language.next;
    notifyListeners();
  }

  EligibilityResult evaluate(Opportunity opportunity) {
    return EligibilityEngine.evaluate(_profile, opportunity);
  }

  bool isSaved(String opportunityId) => _savedStatuses.containsKey(opportunityId);

  bool hasReminder(String opportunityId) => _reminderIds.contains(opportunityId);

  bool isFavorite(String opportunityId) => _favoriteIds.contains(opportunityId);

  void toggleFavorite(String opportunityId) {
    if (_favoriteIds.contains(opportunityId)) {
      _favoriteIds.remove(opportunityId);
    } else {
      _favoriteIds.add(opportunityId);
      if (!_savedStatuses.containsKey(opportunityId)) {
        _savedStatuses[opportunityId] = ApplicationStatus.pending;
        _repository.saveApplicationStatus(
          userId: _activeUserId,
          scholarshipId: opportunityId,
          status: ApplicationStatus.pending,
        );
      }
    }
    notifyListeners();
  }

  void toggleReminder(String opportunityId) {
    if (_reminderIds.contains(opportunityId)) {
      _reminderIds.remove(opportunityId);
    } else {
      _reminderIds.add(opportunityId);
    }
    notifyListeners();
  }

  bool isDocumentChecked(String opportunityId, String document) {
    return _checkedDocuments[opportunityId]?.contains(document) ?? false;
  }

  int checkedDocumentCount(String opportunityId) {
    return _checkedDocuments[opportunityId]?.length ?? 0;
  }

  void toggleDocumentChecked(String opportunityId, String document) {
    final docs = _checkedDocuments.putIfAbsent(opportunityId, () => <String>{});
    if (docs.contains(document)) {
      docs.remove(document);
    } else {
      docs.add(document);
    }
    notifyListeners();
  }

  ApplicationStatus? statusOf(String opportunityId) => _savedStatuses[opportunityId];

  void toggleSaved(String opportunityId) {
    if (_savedStatuses.containsKey(opportunityId)) {
      _savedStatuses.remove(opportunityId);
      _repository.removeApplication(
        userId: _activeUserId,
        scholarshipId: opportunityId,
      );
    } else {
      _savedStatuses[opportunityId] = ApplicationStatus.pending;
      _repository.saveApplicationStatus(
        userId: _activeUserId,
        scholarshipId: opportunityId,
        status: ApplicationStatus.pending,
      );
    }
    notifyListeners();
  }

  void setApplicationStatus(String opportunityId, ApplicationStatus status) {
    _savedStatuses[opportunityId] = status;
    _repository.saveApplicationStatus(
      userId: _activeUserId,
      scholarshipId: opportunityId,
      status: status,
    );
    final opp = _opportunities.where((o) => o.id == opportunityId).firstOrNull;
    _pushNotification(
      title: 'Application Status: ${status.label}',
      message: opp != null
          ? '${opp.title} is now marked ${status.label}.'
          : 'Application status updated to ${status.label}.',
      type: NotificationType.applicationUpdate,
      opportunityId: opportunityId,
    );
    notifyListeners();
  }

  void cycleApplicationStatus(String opportunityId) {
    final current = _savedStatuses[opportunityId];
    final next = current == null ? ApplicationStatus.pending : current.next;
    setApplicationStatus(opportunityId, next);
  }

  List<Opportunity> get rankedOpportunities {
    final items = List<Opportunity>.from(_opportunities);
    items.sort((a, b) => evaluate(b).score.compareTo(evaluate(a).score));
    return items;
  }

  List<Opportunity> get eligibleOpportunities {
    return rankedOpportunities.where((o) => evaluate(o).isEligible).toList();
  }

  List<Opportunity> get closingSoonOpportunities {
    final items = _opportunities.where((o) => o.isClosingSoon).toList();
    items.sort((a, b) => a.daysRemaining.compareTo(b.daysRemaining));
    return items;
  }

  List<Opportunity> get savedOpportunities {
    return _opportunities.where((o) => _savedStatuses.containsKey(o.id)).toList();
  }

  int get averageMatchScore {
    if (_opportunities.isEmpty) return 0;
    final total = _opportunities.fold<int>(0, (sum, o) => sum + evaluate(o).score);
    return (total / _opportunities.length).round();
  }
}
