import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import '../models/project.dart';
import '../models/task.dart';

class ProjectTaskProvider with ChangeNotifier {
  List<Project> _projects = [];
  List<Task> _tasks = [];
  static const String _projectsKey = 'projects';
  static const String _tasksKey = 'tasks';

  List<Project> get projects => _projects;
  List<Task> get tasks => _tasks;

  // Initialize and load data from shared preferences
  Future<void> initialize() async {
    await loadProjects();
    await loadTasks();
    // Add some default data if empty
    if (_projects.isEmpty) {
      _addDefaultData();
    }
  }

  // Add default projects and tasks
  void _addDefaultData() {
    _projects = [
      Project(id: '1', name: 'Project 1'),
      Project(id: '2', name: 'Project 2'),
      Project(id: '3', name: 'Project 3'),
    ];
    _tasks = [
      Task(id: '1', name: 'Task 1'),
      Task(id: '2', name: 'Task 2'),
      Task(id: '3', name: 'Task 3'),
    ];
    _saveProjects();
    _saveTasks();
    notifyListeners();
  }

  // Load projects from shared preferences
  Future<void> loadProjects() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final String? projectsJson = prefs.getString(_projectsKey);
      if (projectsJson != null) {
        final List<dynamic> jsonList = jsonDecode(projectsJson);
        _projects = jsonList
            .map((json) => Project.fromJson(json as Map<String, dynamic>))
            .toList();
        notifyListeners();
      }
    } catch (e) {
      debugPrint('Error loading projects: $e');
    }
  }

  // Load tasks from shared preferences
  Future<void> loadTasks() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final String? tasksJson = prefs.getString(_tasksKey);
      if (tasksJson != null) {
        final List<dynamic> jsonList = jsonDecode(tasksJson);
        _tasks = jsonList
            .map((json) => Task.fromJson(json as Map<String, dynamic>))
            .toList();
        notifyListeners();
      }
    } catch (e) {
      debugPrint('Error loading tasks: $e');
    }
  }

  // Save projects to shared preferences
  Future<void> _saveProjects() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final jsonList = _projects.map((project) => project.toJson()).toList();
      await prefs.setString(_projectsKey, jsonEncode(jsonList));
    } catch (e) {
      debugPrint('Error saving projects: $e');
    }
  }

  // Save tasks to shared preferences
  Future<void> _saveTasks() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final jsonList = _tasks.map((task) => task.toJson()).toList();
      await prefs.setString(_tasksKey, jsonEncode(jsonList));
    } catch (e) {
      debugPrint('Error saving tasks: $e');
    }
  }

  void addProject(Project project) {
    _projects.add(project);
    _saveProjects();
    notifyListeners();
  }

  void deleteProject(String id) {
    _projects.removeWhere((project) => project.id == id);
    _saveProjects();
    notifyListeners();
  }

  void addTask(Task task) {
    _tasks.add(task);
    _saveTasks();
    notifyListeners();
  }

  void deleteTask(String id) {
    _tasks.removeWhere((task) => task.id == id);
    _saveTasks();
    notifyListeners();
  }

  // Get project name by ID
  String getProjectName(String projectId) {
    final project = _projects.firstWhere(
      (p) => p.id == projectId,
      orElse: () => Project(id: projectId, name: 'Unknown Project'),
    );
    return project.name;
  }

  // Get task name by ID
  String getTaskName(String taskId) {
    final task = _tasks.firstWhere(
      (t) => t.id == taskId,
      orElse: () => Task(id: taskId, name: 'Unknown Task'),
    );
    return task.name;
  }
}
