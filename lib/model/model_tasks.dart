import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
part 'model_tasks.g.dart';

@HiveType(typeId: 0)
class ModelTasks extends HiveObject {
  @HiveField(0)
  String title;

  @HiveField(1)
  bool checked;

  @HiveField(2)
  DateTime dateTime;

  @HiveField(3)
  String category;

  @HiveField(4)
  String descripation;

  ModelTasks({
    required this.title,
    required this.checked,
    required this.dateTime,
    required this.category,
    required this.descripation,
  });
}

@HiveType(typeId: 1)
class ModelCategory extends HiveObject {
  @HiveField(0)
  String name;

  @HiveField(1)
  int color;

  ModelCategory({required this.name, int? color})
    : color = color ?? Colors.blue.value;
}
