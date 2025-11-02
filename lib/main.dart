import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:to_do_app/model/model_tasks.dart';
import 'package:to_do_app/screens/home_screen.dart';
import 'package:to_do_app/task_cubit/cubit_task.dart';

Future main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  Hive.registerAdapter(ModelTasksAdapter());
  Hive.registerAdapter(ModelCategoryAdapter());
  // await Hive.openBox('box hive');
  await Hive.openBox<ModelTasks>('box hive');
  await Hive.openBox<ModelCategory>('categoriesBox');

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => CubitTask()..getHiveData(),
      child: MaterialApp(debugShowCheckedModeBanner: false, home: HomeScreen()),
    );
  }
}
