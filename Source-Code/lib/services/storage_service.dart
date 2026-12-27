import 'package:shared_preferences/shared_preferences.dart';

/// Offline-first local persistence wrapper using shared_preferences.
class StorageService {
  StorageService._();

  static const String _checklistPrefix = 'applya_doc_checklist_v1_';

  /// Loads completed document labels saved locally for [serviceId].
  static Future<Set<String>> loadCompletedDocuments(String serviceId) async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getStringList('$_checklistPrefix$serviceId');
    return saved == null ? <String>{} : saved.toSet();
  }

  /// Saves completed document labels locally for [serviceId].
  static Future<void> saveCompletedDocuments(
    String serviceId,
    Set<String> completedDocs,
  ) async {
    final prefs = await SharedPreferences.getInstance();
    final sorted = completedDocs.toList()..sort();
    await prefs.setStringList('$_checklistPrefix$serviceId', sorted);
  }
}
