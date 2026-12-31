import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

/// Lightweight JSON persistence service backed by SharedPreferences.
class LocalStorageService {
  static const String _papersKey = 'rr_papers_v1';
  static const String _topicsKey = 'rr_topics_v1';
  static const String _annotationsKey = 'rr_annotations_v1';
  static const String _readingListsKey = 'rr_reading_lists_v1';
  static const String _deadlinesKey = 'rr_deadlines_v1';
  static const String _remindersKey = 'rr_reminders_v1';

  Future<void> saveJsonList(String key, List<Map<String, dynamic>> items) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(key, jsonEncode(items));
  }

  Future<List<Map<String, dynamic>>> loadJsonList(String key) async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(key);
    if (raw == null || raw.isEmpty) return [];
    final decoded = jsonDecode(raw) as List<dynamic>;
    return decoded.cast<Map<String, dynamic>>();
  }

  String get papersKey => _papersKey;
  String get topicsKey => _topicsKey;
  String get annotationsKey => _annotationsKey;
  String get readingListsKey => _readingListsKey;
  String get deadlinesKey => _deadlinesKey;
  String get remindersKey => _remindersKey;
}
