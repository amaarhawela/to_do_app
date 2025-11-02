import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:to_do_app/model/model_tasks.dart';
import 'package:to_do_app/task_cubit/state_cubit_task.dart';

class CubitTask extends Cubit<StateTask> {
  CubitTask() : super(InitalState());

  final String nameTaskBox = 'box hive';
  final String nameBoxCategory = 'categoriesBox';

  Future<void> setHiveData({
    required String title,
    required DateTime dateTime,
    required bool checked,
    required String category,
    int? colorValue,
    String? descripation,
  }) async {
    try {
      final box = Hive.box<ModelTasks>(nameTaskBox);
      final categoryBoxHive = Hive.box<ModelCategory>(nameBoxCategory);

      final exists = categoryBoxHive.values.any((cat) => cat.name == category);
      if (!exists) {
        await categoryBoxHive.add(ModelCategory(name: category));
      }

      final newTask = ModelTasks(
        title: title,
        checked: checked,
        dateTime: dateTime,
        category: category,
        descripation: descripation ?? '',
      );

      await box.add(newTask);
      getHiveData();
      final allTasks = box.values.toList();
      print('all tasks :${[allTasks]}');
      // emit(SuccessState(tasks: allTasks, list: ));
    } catch (e) {
      emit(FaliuerState(massage: e.toString()));
    }
  }

  Future<void> addCategory({required String name, required int color}) async {
    try {
      final categoryBox = Hive.box<ModelCategory>(nameBoxCategory);
      final exists = categoryBox.values.any((cat) => cat.name == name);
      if (!exists) {
        await categoryBox.add(ModelCategory(name: name, color: color));
      }
      getHiveData();
    } catch (e) {
      emit(FaliuerState(massage: e.toString()));
    }
  }

  Future<void> addDefaultCategory() async {
    final categoryBox = Hive.box<ModelCategory>(nameBoxCategory);
    if (categoryBox.isEmpty) {
      await categoryBox.addAll([
        ModelCategory(name: 'Work', color: Colors.green.value),
        ModelCategory(name: 'Personal', color: Colors.green.value),
        ModelCategory(name: 'Shopping', color: Colors.green.value),
      ]);
    }
  }

  void getHiveData() async {
    try {
      await addDefaultCategory();
      final box = Hive.box<ModelTasks>(nameTaskBox);
      final categoryBoxHive = Hive.box<ModelCategory>(nameBoxCategory);
      final allCategories = categoryBoxHive.values.toList();
      final allTasks = box.values.toList();
      final Map<String, List<ModelTasks>> groupedTasks = {};
      for (var cat in allCategories) {
        groupedTasks.putIfAbsent(cat.name, () => []);
      }
      for (var task in allTasks) {
        groupedTasks.putIfAbsent(task.category, () => []);
        groupedTasks[task.category]!.add(task);
      }
      final Map<String, int> categoryColors = {};
      for (var cat in allCategories) {
        categoryColors[cat.name] = cat.color;
      }

      emit(
        SuccessState(
          tasks: allTasks,
          listTasks: groupedTasks,
          categoryColors: categoryColors,
        ),
      );
    } catch (e) {
      emit(FaliuerState(massage: e.toString()));
    }
  }

  Future<void> putHiveData(ModelTasks task) async {
    final box = Hive.box<ModelTasks>(nameTaskBox);
    try {
      final key = box.keys.firstWhere(
        (k) => box.get(k) == task,
        orElse: () => null,
      );

      if (key != null) {
        task.checked = !task.checked;
        await box.put(key, task);
        getHiveData();
      }
      // final allTasks = box.values.toList();
      // emit(SuccessState(tasks: allTasks, list: {}));
    } catch (e) {
      emit(FaliuerState(massage: e.toString()));
    }
  }

  Future<void> removeHiveData(ModelTasks task) async {
    try {
      final box = Hive.box<ModelTasks>(nameTaskBox);
      final key = box.keys.firstWhere(
        (k) => box.get(k) == task,
        orElse: () => null,
      );

      if (key != null) {
        await box.delete(key);
        getHiveData();
      }
      // await box.deleteAt(index);
      // final allTasks = box.values.toList();
      // emit(SuccessState(tasks: allTasks, list: {}));
    } catch (e) {
      emit(FaliuerState(massage: e.toString()));
    }
  }
}
