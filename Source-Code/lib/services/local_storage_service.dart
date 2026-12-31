import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/cue_card.dart';
import '../models/practice_recording.dart';

class PersistedAppState {
  const PersistedAppState({
    this.isDarkMode = false,
    this.completedLessons = const {},
    this.quizScores = const {},
    this.totalPracticeSeconds = 0,
    this.recordings = const [],
    this.cueCards,
    this.activeDayKeys = const {},
  });

  final bool isDarkMode;
  final Set<int> completedLessons;
  final Map<int, int> quizScores;
  final int totalPracticeSeconds;
  final List<PracticeRecording> recordings;
  final List<CueCard>? cueCards;
  final Set<String> activeDayKeys;
}

class LocalStorageService {
  LocalStorageService(this._prefs);

  static const String keyDarkMode = 'su_dark_mode_v1';
  static const String keyCompletedLessons = 'su_completed_lessons_v1';
  static const String keyQuizScores = 'su_quiz_scores_v1';
  static const String keyPracticeSeconds = 'su_practice_seconds_v1';
  static const String keyRecordings = 'su_recordings_v1';
  static const String keyCueCards = 'su_cue_cards_v1';
  static const String keyActiveDays = 'su_active_days_v1';
  static const String keySchemaVersion = 'su_schema_version';
  static const int currentSchemaVersion = 1;

  final SharedPreferences _prefs;

  static Future<LocalStorageService> create() async {
    final prefs = await SharedPreferences.getInstance();
    if (!prefs.containsKey(keySchemaVersion)) {
      await prefs.setInt(keySchemaVersion, currentSchemaVersion);
    }
    return LocalStorageService(prefs);
  }

  PersistedAppState loadState() {
    final isDarkMode = _prefs.getBool(keyDarkMode) ?? false;
    final totalPracticeSeconds = _prefs.getInt(keyPracticeSeconds) ?? 0;

    final completedRaw = _prefs.getStringList(keyCompletedLessons) ?? const [];
    final completedLessons = <int>{};
    for (final item in completedRaw) {
      final parsed = int.tryParse(item);
      if (parsed != null) completedLessons.add(parsed);
    }

    final quizScores = <int, int>{};
    final quizJson = _prefs.getString(keyQuizScores);
    if (quizJson != null && quizJson.isNotEmpty) {
      try {
        final decoded = jsonDecode(quizJson);
        if (decoded is Map<String, dynamic>) {
          for (final entry in decoded.entries) {
            final lessonNum = int.tryParse(entry.key);
            final score = (entry.value as num?)?.toInt();
            if (lessonNum != null && score != null) {
              quizScores[lessonNum] = score;
            }
          }
        }
      } catch (_) {
        // Fallback to empty quiz scores if stored JSON is corrupted.
      }
    }

    final recordings = <PracticeRecording>[];
    final recordingsJson = _prefs.getString(keyRecordings);
    if (recordingsJson != null && recordingsJson.isNotEmpty) {
      try {
        final decoded = jsonDecode(recordingsJson);
        if (decoded is List) {
          for (final item in decoded) {
            if (item is Map<String, dynamic>) {
              recordings.add(PracticeRecording.fromJson(item));
            }
          }
        }
      } catch (_) {
        // Fallback to empty recordings if stored JSON is corrupted.
      }
    }

    List<CueCard>? cueCards;
    final cueCardsJson = _prefs.getString(keyCueCards);
    if (cueCardsJson != null && cueCardsJson.isNotEmpty) {
      try {
        final decoded = jsonDecode(cueCardsJson);
        if (decoded is List) {
          cueCards = decoded
              .whereType<Map<String, dynamic>>()
              .map(CueCard.fromJson)
              .toList();
        }
      } catch (_) {
        // Fallback to starter cue cards if stored JSON is corrupted.
      }
    }

    final activeDayKeys = (_prefs.getStringList(keyActiveDays) ?? const []).toSet();

    return PersistedAppState(
      isDarkMode: isDarkMode,
      completedLessons: completedLessons,
      quizScores: quizScores,
      totalPracticeSeconds: totalPracticeSeconds < 0 ? 0 : totalPracticeSeconds,
      recordings: recordings,
      cueCards: cueCards,
      activeDayKeys: activeDayKeys,
    );
  }

  Future<void> saveDarkMode(bool isDarkMode) async {
    await _prefs.setBool(keyDarkMode, isDarkMode);
  }

  Future<void> saveCompletedLessons(Set<int> completedLessons) async {
    final encoded = completedLessons.map((n) => n.toString()).toList()..sort();
    await _prefs.setStringList(keyCompletedLessons, encoded);
  }

  Future<void> saveQuizScores(Map<int, int> quizScores) async {
    final encoded = <String, int>{};
    for (final entry in quizScores.entries) {
      encoded[entry.key.toString()] = entry.value;
    }
    await _prefs.setString(keyQuizScores, jsonEncode(encoded));
  }

  Future<void> savePracticeSeconds(int seconds) async {
    await _prefs.setInt(keyPracticeSeconds, seconds < 0 ? 0 : seconds);
  }

  Future<void> saveRecordings(List<PracticeRecording> recordings) async {
    final encoded = recordings.map((r) => r.toJson()).toList();
    await _prefs.setString(keyRecordings, jsonEncode(encoded));
  }

  Future<void> saveCueCards(List<CueCard> cueCards) async {
    final encoded = cueCards.map((c) => c.toJson()).toList();
    await _prefs.setString(keyCueCards, jsonEncode(encoded));
  }

  Future<void> saveActiveDays(Set<String> activeDayKeys) async {
    final sorted = activeDayKeys.toList()..sort();
    await _prefs.setStringList(keyActiveDays, sorted);
  }
}
