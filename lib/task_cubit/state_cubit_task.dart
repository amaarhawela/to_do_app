import 'package:to_do_app/model/model_tasks.dart';

abstract class StateTask {}

final class InitalState extends StateTask {}

final class LoadingState extends StateTask {}

final class SuccessState extends StateTask {
  SuccessState({required this.listTasks, required this.tasks,required this.categoryColors});
  final List<ModelTasks> tasks;
  final Map<String, List<ModelTasks>> listTasks;
  final Map<String, int> categoryColors;
}

final class FaliuerState extends StateTask {
  FaliuerState({required this.massage});
  String massage;
}
