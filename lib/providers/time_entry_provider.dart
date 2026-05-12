import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import '../models/time_entry.dart';

class TimeEntryProvider with ChangeNotifier {
  List<TimeEntry> _entries = [];
  static const String _entriesKey = 'time_entries';

  List<TimeEntry> get entries => _entries;

  // Initialize and load data from shared preferences
  Future<void> initialize() async {
    await loadEntries();
  }

  // Load entries from shared preferences
  Future<void> loadEntries() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final String? entriesJson = prefs.getString(_entriesKey);
      if (entriesJson != null) {
        final List<dynamic> jsonList = jsonDecode(entriesJson);
        _entries = jsonList
            .map((json) => TimeEntry.fromJson(json as Map<String, dynamic>))
            .toList();
        notifyListeners();
      }
    } catch (e) {
      debugPrint('Error loading entries: $e');
    }
  }

  // Save entries to shared preferences
  Future<void> _saveEntries() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final jsonList = _entries.map((entry) => entry.toJson()).toList();
      await prefs.setString(_entriesKey, jsonEncode(jsonList));
    } catch (e) {
      debugPrint('Error saving entries: $e');
    }
  }

  void addTimeEntry(TimeEntry entry) {
    _entries.add(entry);
    _saveEntries();
    notifyListeners();
  }

  void deleteTimeEntry(String id) {
    _entries.removeWhere((entry) => entry.id == id);
    _saveEntries();
    notifyListeners();
  }

  // Group entries by project
  Map<String, List<TimeEntry>> get entriesGroupedByProject {
    Map<String, List<TimeEntry>> grouped = {};
    for (var entry in _entries) {
      if (grouped[entry.projectId] == null) {
        grouped[entry.projectId] = [];
      }
      grouped[entry.projectId]!.add(entry);
    }
    return grouped;
  }

  // Get total time for a project
  double getTotalTimeForProject(String projectId) {
    return _entries
        .where((entry) => entry.projectId == projectId)
        .fold(0.0, (sum, entry) => sum + entry.totalTime);
  }
}
