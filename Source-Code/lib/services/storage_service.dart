import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../core/constants/app_constants.dart';
import '../models/speech_outline.dart';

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

  SpeechOutline loadSpeechOutline() {
    final fields = _prefs.getStringList(AppConstants.keyOutlineFields);
    if (fields == null || fields.length < 6) {
      return const SpeechOutline();
    }
    return SpeechOutline(
      title: fields[0],
      hook: fields[1],
      point1: fields[2],
      point2: fields[3],
      point3: fields[4],
      close: fields[5],
    );
  }

  Future<void> saveSpeechOutline(SpeechOutline outline) => _prefs.setStringList(
        AppConstants.keyOutlineFields,
        [
          outline.title,
          outline.hook,
          outline.point1,
          outline.point2,
          outline.point3,
          outline.close,
        ],
      );

  Future<void> clearAllProgress() async {
    await _prefs.remove(AppConstants.keyStudiedTopics);
    await _prefs.remove(AppConstants.keyBookmarkedTopics);
    await _prefs.remove(AppConstants.keyBookmarkedExamples);
    await _prefs.remove(AppConstants.keyCheckedChecklist);
    await _prefs.remove(AppConstants.keyRecentSearches);
    await _prefs.remove(AppConstants.keyPracticeSessions);
    await _prefs.remove(AppConstants.keyOutlineFields);
  }
}
