import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:uuid/uuid.dart';

part 'task.g.dart';

@HiveType(typeId: 0)
class Task extends HiveObject {
  @HiveField(0)
  final String id;
  @HiveField(1)
  String title;
  @HiveField(2)
  String subTitle;
  @HiveField(3)
  DateTime createdAtTime;
  @HiveField(4)
  DateTime createdAtDate;
  @HiveField(5)
  bool isCompleted;
  @HiveField(6)
  int? iconCodePoint;
  @HiveField(7)
  int? colorValue;
  @HiveField(8)
  bool isArchived;
  @HiveField(9)
  int streak;
  @HiveField(10)
  DateTime? lastStreakUpdate;
  @HiveField(11)
  int bestStreak;
  @HiveField(12)
  String? imagePath;
  @HiveField(13)
  bool isDeleted;
  @HiveField(14)
  int durationInMinutes;
  @HiveField(15)
  String unit;
  @HiveField(16)
  Map<String, double>? dailyRecords;

  static final _uuid = const Uuid();

  Task({
    required this.id,
    required this.title,
    this.subTitle = "",
    required this.createdAtTime,
    required this.createdAtDate,
    this.isCompleted = false,
    this.iconCodePoint,
    this.colorValue,
    this.isArchived = false,
    this.streak = 0,
    this.lastStreakUpdate,
    this.bestStreak = 0,
    this.isDeleted = false,
    this.imagePath,
    this.durationInMinutes = 0,
    this.unit = "h",
    this.dailyRecords,
  });

  factory Task.create({
    required String title,
    String subTitle = "",
    int? iconCodePoint,
    int? colorValue,
    int durationInMinutes = 0,
    String unit = "h",
  }) {
    final now = DateTime.now();
    String dateKey = "${now.year}-${now.month}-${now.day}";

    double initialValue = unit == "h"
        ? durationInMinutes / 60.0
        : durationInMinutes.toDouble();

    return Task(
      id: _uuid.v4(),
      title: title,
      subTitle: subTitle,
      createdAtTime: now,
      createdAtDate: DateTime(now.year, now.month, now.day),
      iconCodePoint: iconCodePoint,
      colorValue: colorValue,
      durationInMinutes: durationInMinutes,
      unit: unit,
      dailyRecords: {},
    );
  }

  String get formattedDuration {
    if (unit == "L") return "$durationInMinutes L";
    int hrs = durationInMinutes ~/ 60;
    int mins = durationInMinutes % 60;
    return "$hrs hr $mins min";
  }

  IconData get icon => iconCodePoint != null
      ? IconData(iconCodePoint!, fontFamily: 'MaterialIcons')
      : Icons.water_drop;

  Color get color => colorValue != null ? Color(colorValue!) : Colors.green;
}
