import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../core/constants/app_constants.dart';

class StorageService {
  StorageService(this._prefs);

  final SharedPreferences _prefs;

  Set<String> loadStudiedTopics() =>
      (_prefs.getStringList(AppConstants.keyStudiedTopics) ?? []).toSet();

  Future<void> saveStudiedTopics(Set<String> ids) =>
      _prefs.setStringList(AppConstants.keyStudiedTopics, ids.toList());

  Set<String> loadBookmarkedTopics() =>
      (_prefs.getStringList(AppConstants.keyBookmarkedTopics) ?? []).toSet();

  Future<void> saveBookmarkedTopics(Set<String> ids) =>
      _prefs.setStringList(AppConstants.keyBookmarkedTopics, ids.toList());

  Set<String> loadBookmarkedExamples() =>
      (_prefs.getStringList(AppConstants.keyBookmarkedExamples) ?? []).toSet();

  Future<void> saveBookmarkedExamples(Set<String> ids) =>
      _prefs.setStringList(AppConstants.keyBookmarkedExamples, ids.toList());

  Set<String> loadCheckedChecklist() =>
      (_prefs.getStringList(AppConstants.keyCheckedChecklist) ?? []).toSet();

  Future<void> saveCheckedChecklist(Set<String> ids) =>
      _prefs.setStringList(AppConstants.keyCheckedChecklist, ids.toList());

  List<String> loadRecentSearches() =>
      _prefs.getStringList(AppConstants.keyRecentSearches) ?? [];

  Future<void> saveRecentSearches(List<String> queries) =>
      _prefs.setStringList(AppConstants.keyRecentSearches, queries);

  int loadPracticeSessions() =>
      _prefs.getInt(AppConstants.keyPracticeSessions) ?? 0;

  Future<void> savePracticeSessions(int count) =>
      _prefs.setInt(AppConstants.keyPracticeSessions, count);

  ThemeMode loadThemeMode() {
    final value = _prefs.getString(AppConstants.keyThemeMode);
    switch (value) {
      case 'light':
        return ThemeMode.light;
      case 'dark':
        return ThemeMode.dark;
      default:
        return ThemeMode.system;
    }
  }

  Future<void> saveThemeMode(ThemeMode mode) {
    final value = switch (mode) {
      ThemeMode.light => 'light',
      ThemeMode.dark => 'dark',
      ThemeMode.system => 'system',
    };
    return _prefs.setString(AppConstants.keyThemeMode, value);
  }

  Future<void> clearAllProgress() async {
    await _prefs.remove(AppConstants.keyStudiedTopics);
    await _prefs.remove(AppConstants.keyBookmarkedTopics);
    await _prefs.remove(AppConstants.keyBookmarkedExamples);
    await _prefs.remove(AppConstants.keyCheckedChecklist);
    await _prefs.remove(AppConstants.keyRecentSearches);
    await _prefs.remove(AppConstants.keyPracticeSessions);
  }
}
