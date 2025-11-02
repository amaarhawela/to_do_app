// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'model_tasks.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class ModelTasksAdapter extends TypeAdapter<ModelTasks> {
  @override
  final int typeId = 0;

  @override
  ModelTasks read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return ModelTasks(
      title: fields[0] as String,
      checked: fields[1] as bool,
      dateTime: fields[2] as DateTime,
      category: fields[3] as String,
      descripation: fields[4] as String,
    );
  }

  @override
  void write(BinaryWriter writer, ModelTasks obj) {
    writer
      ..writeByte(5)
      ..writeByte(0)
      ..write(obj.title)
      ..writeByte(1)
      ..write(obj.checked)
      ..writeByte(2)
      ..write(obj.dateTime)
      ..writeByte(3)
      ..write(obj.category)
      ..writeByte(4)
      ..write(obj.descripation);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ModelTasksAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class ModelCategoryAdapter extends TypeAdapter<ModelCategory> {
  @override
  final int typeId = 1;

  @override
  ModelCategory read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return ModelCategory(
      name: fields[0] as String,
      color: fields[1] as int?,
    );
  }

  @override
  void write(BinaryWriter writer, ModelCategory obj) {
    writer
      ..writeByte(2)
      ..writeByte(0)
      ..write(obj.name)
      ..writeByte(1)
      ..write(obj.color);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ModelCategoryAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
