// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'task.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class TaskAdapter extends TypeAdapter<Task> {
  @override
  final int typeId = 0;

  @override
  Task read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Task(
      id: fields[0] as String,
      title: fields[1] as String,
      subTitle: fields[2] as String,
      createdAtTime: fields[3] as DateTime,
      createdAtDate: fields[4] as DateTime,
      isCompleted: fields[5] as bool,
      iconCodePoint: fields[6] as int?,
      colorValue: fields[7] as int?,
      isArchived: fields[8] as bool,
      streak: fields[9] as int,
      lastStreakUpdate: fields[10] as DateTime?,
      bestStreak: fields[11] as int,
      isDeleted: fields[13] as bool,
      imagePath: fields[12] as String?,
      durationInMinutes: fields[14] as int,
      unit: fields[15] as String,
      dailyRecords: (fields[16] as Map?)?.cast<String, double>(),
    );
  }

  @override
  void write(BinaryWriter writer, Task obj) {
    writer
      ..writeByte(17)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.title)
      ..writeByte(2)
      ..write(obj.subTitle)
      ..writeByte(3)
      ..write(obj.createdAtTime)
      ..writeByte(4)
      ..write(obj.createdAtDate)
      ..writeByte(5)
      ..write(obj.isCompleted)
      ..writeByte(6)
      ..write(obj.iconCodePoint)
      ..writeByte(7)
      ..write(obj.colorValue)
      ..writeByte(8)
      ..write(obj.isArchived)
      ..writeByte(9)
      ..write(obj.streak)
      ..writeByte(10)
      ..write(obj.lastStreakUpdate)
      ..writeByte(11)
      ..write(obj.bestStreak)
      ..writeByte(12)
      ..write(obj.imagePath)
      ..writeByte(13)
      ..write(obj.isDeleted)
      ..writeByte(14)
      ..write(obj.durationInMinutes)
      ..writeByte(15)
      ..write(obj.unit)
      ..writeByte(16)
      ..write(obj.dailyRecords);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is TaskAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
