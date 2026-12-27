import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/application_record.dart';

/// Locally persisted user profile details.
class LocalUserProfile {
  const LocalUserProfile({
    required this.fullName,
    required this.email,
    required this.mobile,
  });

  final String fullName;
  final String email;
  final String mobile;

  Map<String, dynamic> toJson() {
    return {
      'fullName': fullName,
      'email': email,
      'mobile': mobile,
    };
  }

  factory LocalUserProfile.fromJson(Map<String, dynamic> json) {
    return LocalUserProfile(
      fullName: json['fullName'] as String? ?? '',
      email: json['email'] as String? ?? '',
      mobile: json['mobile'] as String? ?? '',
    );
  }
}

/// Offline-first local persistence wrapper using shared_preferences.
class StorageService {
  StorageService._();

  static const String _checklistPrefix = 'applya_doc_checklist_v1_';
  static const String _userProfileKey = 'applya_user_profile_v1';
  static const String _applicationsKey = 'applya_applications_v1';
  static const String _readNotificationsKey = 'applya_read_notifications_v1';

  static Future<SharedPreferences?> _getPrefs() async {
    try {
      return await SharedPreferences.getInstance();
    } on MissingPluginException {
      return null;
    }
  }

  /// Loads saved user profile details, or null if not saved yet.
  static Future<LocalUserProfile?> loadUserProfile() async {
    final prefs = await _getPrefs();
    final raw = prefs?.getString(_userProfileKey);
    if (raw == null || raw.isEmpty) {
      return null;
    }
    try {
      final decoded = jsonDecode(raw);
      if (decoded is Map<String, dynamic>) {
        return LocalUserProfile.fromJson(decoded);
      }
    } catch (_) {
      return null;
    }
    return null;
  }

  /// Saves user profile details locally.
  static Future<void> saveUserProfile(LocalUserProfile profile) async {
    final prefs = await _getPrefs();
    if (prefs == null) {
      return;
    }
    await prefs.setString(_userProfileKey, jsonEncode(profile.toJson()));
  }

  /// Loads completed document labels saved locally for [serviceId].
  static Future<Set<String>> loadCompletedDocuments(String serviceId) async {
    final prefs = await _getPrefs();
    final saved = prefs?.getStringList('$_checklistPrefix$serviceId');
    return saved == null ? <String>{} : saved.toSet();
  }

  /// Saves completed document labels locally for [serviceId].
  static Future<void> saveCompletedDocuments(
    String serviceId,
    Set<String> completedDocs,
  ) async {
    final prefs = await _getPrefs();
    if (prefs == null) {
      return;
    }
    final sorted = completedDocs.toList()..sort();
    await prefs.setStringList('$_checklistPrefix$serviceId', sorted);
  }

  /// Loads saved application records, or returns null if none are stored yet.
  static Future<List<ApplicationRecord>?> loadApplications() async {
    final prefs = await _getPrefs();
    final raw = prefs?.getString(_applicationsKey);
    if (raw == null || raw.isEmpty) {
      return null;
    }
    try {
      final decoded = jsonDecode(raw);
      if (decoded is List) {
        return decoded
            .whereType<Map<String, dynamic>>()
            .map(ApplicationRecord.fromJson)
            .toList();
      }
    } catch (_) {
      return null;
    }
    return null;
  }

  /// Saves application records locally as JSON.
  static Future<void> saveApplications(
    List<ApplicationRecord> applications,
  ) async {
    final prefs = await _getPrefs();
    if (prefs == null) {
      return;
    }
    final encoded = jsonEncode(
      applications.map((item) => item.toJson()).toList(),
    );
    await prefs.setString(_applicationsKey, encoded);
  }

  /// Loads IDs of notifications marked as read.
  static Future<Set<String>?> loadReadNotificationIds() async {
    final prefs = await _getPrefs();
    final saved = prefs?.getStringList(_readNotificationsKey);
    return saved?.toSet();
  }

  /// Saves IDs of notifications marked as read.
  static Future<void> saveReadNotificationIds(Set<String> readIds) async {
    final prefs = await _getPrefs();
    if (prefs == null) {
      return;
    }
    final sorted = readIds.toList()..sort();
    await prefs.setStringList(_readNotificationsKey, sorted);
  }
}
