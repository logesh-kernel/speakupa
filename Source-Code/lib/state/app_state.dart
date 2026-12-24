import 'package:flutter/material.dart';

import '../core/constants/app_constants.dart';
import '../data/seed_checklist.dart';
import '../data/seed_examples.dart';
import '../data/seed_prompts.dart';
import '../data/seed_topics.dart';
import '../models/checklist_item.dart';
import '../models/practice_prompt.dart';
import '../models/speech_example.dart';
import '../models/speech_outline.dart';
import '../models/topic.dart';
import '../services/storage_service.dart';

class AppState extends ChangeNotifier {
  AppState(this._storage) {
    _studiedTopicIds = _storage.loadStudiedTopics();
    _bookmarkedTopicIds = _storage.loadBookmarkedTopics();
    _bookmarkedExampleIds = _storage.loadBookmarkedExamples();
    _checkedChecklistIds = _storage.loadCheckedChecklist();
    _recentSearches = _storage.loadRecentSearches();
    _practiceSessions = _storage.loadPracticeSessions();
    _themeMode = _storage.loadThemeMode();
    _speechOutline = _storage.loadSpeechOutline();
  }

  final StorageService _storage;

  late Set<String> _studiedTopicIds;
  late Set<String> _bookmarkedTopicIds;
  late Set<String> _bookmarkedExampleIds;
  late Set<String> _checkedChecklistIds;
  late List<String> _recentSearches;
  late int _practiceSessions;
  late ThemeMode _themeMode;
  late SpeechOutline _speechOutline;

  List<Topic> get topics => seedTopics;
  List<SpeechExample> get examples => seedExamples;
  List<ChecklistItem> get checklist => seedChecklist;
  List<PracticePrompt> get prompts => seedPrompts;

  Set<String> get studiedTopicIds => Set.unmodifiable(_studiedTopicIds);
  Set<String> get bookmarkedTopicIds => Set.unmodifiable(_bookmarkedTopicIds);
  Set<String> get bookmarkedExampleIds =>
      Set.unmodifiable(_bookmarkedExampleIds);
  Set<String> get checkedChecklistIds => Set.unmodifiable(_checkedChecklistIds);
  List<String> get recentSearches => List.unmodifiable(_recentSearches);
  int get practiceSessions => _practiceSessions;
  ThemeMode get themeMode => _themeMode;
  SpeechOutline get speechOutline => _speechOutline;

  double get topicProgress =>
      topics.isEmpty ? 0 : _studiedTopicIds.length / topics.length;

  double get checklistProgress =>
      checklist.isEmpty ? 0 : _checkedChecklistIds.length / checklist.length;

  List<Topic> get bookmarkedTopics =>
      topics.where((t) => _bookmarkedTopicIds.contains(t.id)).toList();

  List<SpeechExample> get bookmarkedExamples =>
      examples.where((e) => _bookmarkedExampleIds.contains(e.id)).toList();

  bool isTopicStudied(String id) => _studiedTopicIds.contains(id);
  bool isTopicBookmarked(String id) => _bookmarkedTopicIds.contains(id);
  bool isExampleBookmarked(String id) => _bookmarkedExampleIds.contains(id);
  bool isChecklistChecked(String id) => _checkedChecklistIds.contains(id);

  Future<void> toggleTopicStudied(String id) async {
    if (_studiedTopicIds.contains(id)) {
      _studiedTopicIds.remove(id);
    } else {
      _studiedTopicIds.add(id);
    }
    notifyListeners();
    await _storage.saveStudiedTopics(_studiedTopicIds);
  }

  Future<void> toggleTopicBookmark(String id) async {
    if (_bookmarkedTopicIds.contains(id)) {
      _bookmarkedTopicIds.remove(id);
    } else {
      _bookmarkedTopicIds.add(id);
    }
    notifyListeners();
    await _storage.saveBookmarkedTopics(_bookmarkedTopicIds);
  }

  Future<void> toggleExampleBookmark(String id) async {
    if (_bookmarkedExampleIds.contains(id)) {
      _bookmarkedExampleIds.remove(id);
    } else {
      _bookmarkedExampleIds.add(id);
    }
    notifyListeners();
    await _storage.saveBookmarkedExamples(_bookmarkedExampleIds);
  }

  Future<void> toggleChecklistItem(String id) async {
    if (_checkedChecklistIds.contains(id)) {
      _checkedChecklistIds.remove(id);
    } else {
      _checkedChecklistIds.add(id);
    }
    notifyListeners();
    await _storage.saveCheckedChecklist(_checkedChecklistIds);
  }

  Future<void> resetChecklist() async {
    _checkedChecklistIds.clear();
    notifyListeners();
    await _storage.saveCheckedChecklist(_checkedChecklistIds);
  }

  Future<void> recordPracticeSession() async {
    _practiceSessions += 1;
    notifyListeners();
    await _storage.savePracticeSessions(_practiceSessions);
  }

  Future<void> addRecentSearch(String query) async {
    final trimmed = query.trim();
    if (trimmed.isEmpty) return;
    _recentSearches.removeWhere(
      (item) => item.toLowerCase() == trimmed.toLowerCase(),
    );
    _recentSearches.insert(0, trimmed);
    if (_recentSearches.length > AppConstants.maxRecentSearches) {
      _recentSearches = _recentSearches.sublist(
        0,
        AppConstants.maxRecentSearches,
      );
    }
    notifyListeners();
    await _storage.saveRecentSearches(_recentSearches);
  }

  Future<void> clearRecentSearches() async {
    _recentSearches.clear();
    notifyListeners();
    await _storage.saveRecentSearches(_recentSearches);
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    if (_themeMode == mode) return;
    _themeMode = mode;
    notifyListeners();
    await _storage.saveThemeMode(mode);
  }

  Future<void> saveSpeechOutline(SpeechOutline outline) async {
    _speechOutline = outline;
    notifyListeners();
    await _storage.saveSpeechOutline(outline);
  }

  Future<void> clearSpeechOutline() async {
    _speechOutline = const SpeechOutline();
    notifyListeners();
    await _storage.saveSpeechOutline(_speechOutline);
  }

  Future<void> resetAllProgress() async {
    _studiedTopicIds.clear();
    _bookmarkedTopicIds.clear();
    _bookmarkedExampleIds.clear();
    _checkedChecklistIds.clear();
    _recentSearches.clear();
    _practiceSessions = 0;
    _speechOutline = const SpeechOutline();
    notifyListeners();
    await _storage.clearAllProgress();
  }
}
