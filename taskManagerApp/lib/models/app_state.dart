import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:uuid/uuid.dart';
import 'task_model.dart';
import 'note_model.dart';

class AppState extends ChangeNotifier {
  List<Task> _tasks = [];
  List<Note> _notes = [];
  static const _uuid = Uuid();

  List<Task> get tasks => _tasks;
  List<Note> get notes => _notes;

  List<Task> get todayTasks {
    final now = DateTime.now();
    return _tasks.where((t) {
      return t.dateTime.year == now.year &&
          t.dateTime.month == now.month &&
          t.dateTime.day == now.day;
    }).toList()
      ..sort((a, b) => a.dateTime.compareTo(b.dateTime));
  }

  List<Task> get upcomingTasks {
    final now = DateTime.now();
    final todayEnd = DateTime(now.year, now.month, now.day, 23, 59, 59);
    return _tasks.where((t) => t.dateTime.isAfter(todayEnd)).toList()
      ..sort((a, b) => a.dateTime.compareTo(b.dateTime));
  }

  AppState() {
    _loadData();
  }

  Future<void> _loadData() async {
    final prefs = await SharedPreferences.getInstance();

    final tasksJson = prefs.getStringList('tasks') ?? [];
    _tasks = tasksJson.map((s) => Task.fromJson(s)).toList();

    final notesJson = prefs.getStringList('notes') ?? [];
    _notes = notesJson.map((s) => Note.fromJson(s)).toList();

    notifyListeners();
  }

  Future<void> _saveTasks() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList('tasks', _tasks.map((t) => t.toJson()).toList());
  }

  Future<void> _saveNotes() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList('notes', _notes.map((n) => n.toJson()).toList());
  }

  // ─── TASKS ───────────────────────────────────────────
  void addTask(String title, String description, DateTime dateTime) {
    _tasks.add(Task(
      id: _uuid.v4(),
      title: title,
      description: description,
      dateTime: dateTime,
    ));
    _saveTasks();
    notifyListeners();
  }

  void toggleTask(String id) {
    final idx = _tasks.indexWhere((t) => t.id == id);
    if (idx != -1) {
      _tasks[idx] = _tasks[idx].copyWith(isCompleted: !_tasks[idx].isCompleted);
      _saveTasks();
      notifyListeners();
    }
  }

  void deleteTask(String id) {
    _tasks.removeWhere((t) => t.id == id);
    _saveTasks();
    notifyListeners();
  }

  // ─── NOTES ───────────────────────────────────────────
  void addNote(String title, String content, int colorIndex) {
    _notes.add(Note(
      id: _uuid.v4(),
      title: title,
      content: content,
      createdAt: DateTime.now(),
      colorIndex: colorIndex,
    ));
    _saveNotes();
    notifyListeners();
  }

  void updateNote(String id, String title, String content, int colorIndex) {
    final idx = _notes.indexWhere((n) => n.id == id);
    if (idx != -1) {
      _notes[idx] = _notes[idx].copyWith(
        title: title,
        content: content,
        colorIndex: colorIndex,
      );
      _saveNotes();
      notifyListeners();
    }
  }

  void deleteNote(String id) {
    _notes.removeWhere((n) => n.id == id);
    _saveNotes();
    notifyListeners();
  }
}
