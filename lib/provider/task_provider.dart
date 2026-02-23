import 'dart:io';
import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:image_picker/image_picker.dart';
import '../features/habits/models/task.dart';

class TaskProvider extends ChangeNotifier {
  late Box<Task> _taskBox;
  late Box _settingsBox;
  List<Task> _tasks = [];
  DateTime _selectedDate = DateTime.now();
  DateTime _focusedDay = DateTime.now();
  File? _profileImage;
  final Map<String, List<double>> _weeklyCache = {};
  final Map<String, List<bool>> _heatmapCache = {};
  DateTime get selectedDate => _selectedDate;
  DateTime get focusedDay => _focusedDay;
  File? get profileImage => _profileImage;

  String _formatDateKey(DateTime date) {
    return "${date.year}-"
        "${date.month.toString().padLeft(2, '0')}-"
        "${date.day.toString().padLeft(2, '0')}";
  }

  List<Task> get dailyTasks {
    final selected = DateTime(
      _selectedDate.year,
      _selectedDate.month,
      _selectedDate.day,
    );

    return _tasks.where((task) {
      final created = DateTime(
        task.createdAtDate.year,
        task.createdAtDate.month,
        task.createdAtDate.day,
      );

      return (created.isBefore(selected) || _isSameDay(created, selected)) &&
          !task.isArchived &&
          !task.isDeleted;
    }).toList();
  }

  List<Task> get archivedTasks =>
      _tasks.where((t) => t.isArchived && !t.isDeleted).toList();

  List<Task> get historyTasks => List.unmodifiable(_tasks);

  TaskProvider() {
    _init();
  }

  Future<void> _init() async {
    _taskBox = Hive.box<Task>('taskBox');
    _settingsBox = await Hive.openBox('settings');
    _tasks = _taskBox.values.toList();
    String? savedPath = _settingsBox.get('profile_image_path');
    if (savedPath != null && savedPath.isNotEmpty) {
      File savedFile = File(savedPath);
      if (savedFile.existsSync()) {
        _profileImage = savedFile;
      }
    }
    await _autoResetDaily();
    notifyListeners();
  }

  void _refresh() {
    _tasks = _taskBox.values.toList();
  }

  List<bool> getHeatMapData(Task task) {
    List<bool> history = [];
    DateTime today = DateTime.now();

    int weekday = today.weekday;
    DateTime gridStartDate = today.subtract(Duration(days: weekday + 20));

    for (int i = 0; i < 28; i++) {
      DateTime currentDay = gridStartDate.add(Duration(days: i));
      String key = _formatDateKey(currentDay);

      double value = task.dailyRecords?[key] ?? 0.0;
      history.add(value > 0);
    }

    return history;
  }
  List<double> getWeeklyData(Task task) {
    List<double> data = List.filled(7, 0.0);
    DateTime now = DateTime.now();
    DateTime mondayOfThisWeek = now.subtract(Duration(days: now.weekday - 1));

    for (int i = 0; i < 7; i++) {
      DateTime day = DateTime(mondayOfThisWeek.year, mondayOfThisWeek.month, mondayOfThisWeek.day)
          .add(Duration(days: i));
      String key = _formatDateKey(day);
      if (task.dailyRecords != null && task.dailyRecords!.containsKey(key)) {
        data[i] = task.dailyRecords![key]!;
      } else {
        data[i] = 0.0;
      }
    }
    return data;
  }

  Future<void> toggleTask(Task task, bool value) async {
    task.isCompleted = value;
    final String key = _formatDateKey(DateTime.now());


    if (value) {
      task.dailyRecords ??= {};
      double graphValue = task.unit == "h"
          ? task.durationInMinutes / 60.0
          : task.durationInMinutes.toDouble();

      task.dailyRecords![key] = graphValue;
      _updateStreak(task);
    }

    await task.save();
    _weeklyCache.remove(task.id);
    _heatmapCache.remove(task.id);

    _refresh();
    notifyListeners();
  }

  Future<void> saveHabit({
    Task? existingTask,
    required String title,
    required String subTitle,
    required int iconCode,
    required int colorVal,
    required int amount,
    required String unit,
  }) async {
    final now = DateTime.now();
    final dateKey = _formatDateKey(now);

    double valForGraph = (unit == "h" && amount > 0) ? amount / 60.0 : (amount > 0 ? amount.toDouble() : 0.5);

    if (existingTask == null) {
      final newTask = Task.create(
        title: title,
        subTitle: subTitle,
        iconCodePoint: iconCode,
        colorValue: colorVal,
        durationInMinutes: amount,
        unit: unit,
      );
      newTask.dailyRecords = {dateKey: valForGraph};
      await _taskBox.put(newTask.id, newTask);
    } else {
      existingTask.title = title;
      existingTask.subTitle = subTitle;
      existingTask.iconCodePoint = iconCode;
      existingTask.colorValue = colorVal;
      existingTask.unit = unit;
      existingTask.durationInMinutes = amount;

      existingTask.dailyRecords ??= {};
      existingTask.dailyRecords![dateKey] = valForGraph;

      await existingTask.save();
    }

    _weeklyCache.clear();
    _heatmapCache.clear();

    _refresh();
    notifyListeners();
  }

  void _updateStreak(Task task) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);

    if (task.lastStreakUpdate == null) {
      task.streak = 1;
    } else {
      final last = DateTime(
        task.lastStreakUpdate!.year,
        task.lastStreakUpdate!.month,
        task.lastStreakUpdate!.day,
      );

      final diff = today.difference(last).inDays;

      if (diff == 1) {
        task.streak += 1;
      } else if (diff > 1) {
        task.streak = 1;
      }
    }

    task.lastStreakUpdate = today;
    if (task.streak > task.bestStreak) {
      task.bestStreak = task.streak;
    }
  }

  Future<void> _autoResetDaily() async {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    _selectedDate = today;

    for (final task in _tasks) {
      final lastUpdate = task.lastStreakUpdate;
      if (lastUpdate == null || !_isSameDay(lastUpdate, today)) {
        task.isCompleted = false;
        await task.save();
      }
    }
    notifyListeners();
  }

  void setDate(DateTime date) {
    _selectedDate = DateTime(date.year, date.month, date.day);
    notifyListeners();
  }

  void setFocusedDay(DateTime day) {
    _focusedDay = day;
    notifyListeners();
  }

  bool _isSameDay(DateTime a, DateTime b) {
    return a.year == b.year && a.month == b.month && a.day == b.day;
  }

  Future<void> addOrUpdateTask(Task task) async {
    await _taskBox.put(task.id, task);
    _refresh();
    notifyListeners();
  }

  Future<void> archiveTask(Task task) async {
    task.isArchived = true;
    await task.save();
    _refresh();
    notifyListeners();
  }

  Future<void> restoreTask(Task task) async {
    task.isArchived = false;
    task.isDeleted = false;
    await task.save();
    _refresh();
    notifyListeners();
  }

  Future<void> softDeleteTask(Task task) async {
    task.isDeleted = true;
    await task.save();
    _refresh();
    notifyListeners();
  }

  Future<void> pickProfileImage(ImageSource source) async {
    final picked = await ImagePicker().pickImage(source: source);
    if (picked != null) {
      _profileImage = File(picked.path);
      await _settingsBox.put('profile_image_path', picked.path);
      notifyListeners();
    }
  }
}
