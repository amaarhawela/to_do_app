import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive/hive.dart';
import 'package:intl/intl.dart';
import 'package:to_do_app/model/model_tasks.dart';
// import 'package:to_do_app/model/model_tasks.dart';
import 'package:to_do_app/task_cubit/cubit_task.dart';
import 'package:to_do_app/task_cubit/state_cubit_task.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    context.read<CubitTask>().getHiveData();
  }

  // final List<String> _addToList = [];
  // final Map<String, List<DateTime>> _dateTime = {
  //   'work': [],
  //   'personal': [],
  //   'favourite': [],
  // };
  // final Map<String, List<String>> _taskByCategort = {
  //   'work': [],
  //   'personal': [],
  //   'favourite': [],
  // };
  // final Map<String, List<bool>> _checkTask = {
  //   'work': [],
  //   'personal': [],
  //   'favourite': [],
  // };
  // final List<bool> _checked = [];
  // final List<String> _category = ['work', 'personal', 'favourite'];
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _controller = TextEditingController();
  final TextEditingController _controllerDescripation = TextEditingController();
  final TextEditingController _categoryController = TextEditingController();
  String? _dropdownValue;
  Color selectedColor = Colors.green;
  final Map<String, Color> availableColors = {
    'Red': Colors.red,
    'Green': Colors.green,
    'Blue': Colors.blue,
    'Orange': Colors.orange,
    'Purple': Colors.purple,
    'Teal': Colors.teal,
    'Pink': Colors.pink,
    'Brown': Colors.brown,
  };

  void _addTask() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        content: Form(
          key: _formKey,
          child: SizedBox(
            height: 250,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Align(
                  alignment: AlignmentGeometry.centerLeft,
                  child: Text('title : '),
                ),

                TextFormField(
                  validator: (value) {
                    if (value!.isEmpty) {
                      return 'A name must be added to the task';
                    } else if (value.length < 2 && value.contains(' ')) {
                      return 'A correct task name must be added';
                    }
                    return null;
                  },
                  controller: _controller,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(borderSide: BorderSide()),
                  ),
                ),
                SizedBox(height: 20),
                Align(
                  alignment: AlignmentGeometry.centerLeft,
                  child: Text('Descripation : '),
                ),
                TextFormField(
                  controller: _controllerDescripation,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(borderSide: BorderSide()),
                  ),
                ),
                SizedBox(height: 20),
                Row(
                  children: [
                    MaterialButton(
                      color: Colors.blueAccent,
                      onPressed: () {
                        Navigator.pop(context);
                        _controller.clear();
                      },
                      child: Text('cancel'),
                    ),
                    Spacer(),
                    MaterialButton(
                      color: Colors.blueAccent,
                      onPressed: () {
                        // setState(() {
                        //   _taskByCategort[_dropdownValue]!.add(_controller.text);
                        //   _checkTask[_dropdownValue]!.add(false);
                        //   _addToList.add(_controller.text);
                        //   _checked.add(false);
                        //   _dateTime[_dropdownValue]!.add(DateTime.now());
                        // });
                        if (_formKey.currentState!.validate()) {
                          if (_controller.text.isNotEmpty &&
                              _dropdownValue != null) {
                            context.read<CubitTask>().setHiveData(
                              title: _controller.text,
                              dateTime: DateTime.now(),
                              checked: false,
                              category: _dropdownValue!,
                              descripation: _controllerDescripation.text,
                            );
                          }
                          _controller.clear();
                          Navigator.pop(context);
                        }

                        // print(_addToList);
                      },
                      child: Text('add'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _addCategory() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Add to type tasks'),
        content: StatefulBuilder(
          builder: (context, setDilogState) => Form(
            key: _formKey,
            child: SizedBox(
              height: 200,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  TextFormField(
                    validator: (value) {
                      if (value!.isEmpty) {
                        return 'A name must be added to the category';
                      } else if (value.length < 3 && value.contains(' ')) {
                        return 'A correct category name must be added';
                      }
                      return null;
                    },
                    controller: _categoryController,
                    decoration: InputDecoration(
                      border: OutlineInputBorder(borderSide: BorderSide()),
                    ),
                  ),
                  SizedBox(height: 20),
                  Row(
                    children: [
                      Expanded(
                        child: const Text(
                          "Select Color:",
                          style: TextStyle(fontSize: 16),
                        ),
                      ),
                      Expanded(
                        child: DropdownButton<Color>(
                          value: selectedColor,
                          hint: const Text("Choose color"),
                          isExpanded: true,
                          items: availableColors.entries.map((entry) {
                            return DropdownMenuItem<Color>(
                              value: entry.value,
                              child: Row(
                                children: [
                                  CircleAvatar(
                                    backgroundColor: entry.value,
                                    radius: 10,
                                  ),
                                  const SizedBox(width: 10),
                                  Text(entry.key),
                                ],
                              ),
                            );
                          }).toList(),
                          onChanged: (color) {
                            setDilogState(() {
                              selectedColor = color!;
                            });
                          },
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 20),
                  Row(
                    children: [
                      MaterialButton(
                        color: Colors.blueAccent,
                        onPressed: () {
                          Navigator.pop(context);
                          _categoryController.clear();
                        },
                        child: const Text("Cancel"),
                      ),
                      Spacer(),
                      MaterialButton(
                        color: Colors.blueAccent,
                        onPressed: () {
                          final newCategory = _categoryController.text;
                          if (_formKey.currentState!.validate()) {
                            if (newCategory.isNotEmpty) {
                              context.read<CubitTask>().addCategory(
                                name: newCategory,
                                color: selectedColor.value,
                              );
                              _dropdownValue = newCategory;
                              setState(() => _dropdownValue = newCategory);
                            }

                            _categoryController.clear();
                            Navigator.pop(context);
                          }
                        },
                        child: const Text("Add"),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    /// final List<String> listView = [..._addToList];
    // final task = _taskByCategort[_dropdownValue]!;
    // final checked = _checkTask[_dropdownValue]!;
    // final time = _dateTime[_dropdownValue] ?? [];
    return BlocBuilder<CubitTask, StateTask>(
      builder: (context, state) {
        if (state is SuccessState) {
          // Map<String, List<ModelTasks>> listTasks = {};
          // final tasks = state.tasks;
          // final listTask = listTasks[_dropdownValue] ?? [];
          final listTasks = state.listTasks;
          final categories = listTasks.keys.toList();
          if (_dropdownValue == null || !categories.contains(_dropdownValue)) {
            _dropdownValue = categories.isNotEmpty ? categories.first : null;
          }
          final listTask = _dropdownValue != null
              ? listTasks[_dropdownValue] ?? []
              : [];
          return Scaffold(
            appBar: AppBar(
              backgroundColor: Colors.green,
              leading: Icon(Icons.check_circle),
              titleSpacing: 5,
              title: DropdownButton<String>(
                focusColor: Colors.amber,
                dropdownColor: Colors.green,
                value: _dropdownValue,
                icon: const Icon(Icons.arrow_drop_down_outlined),
                elevation: 10,
                style: const TextStyle(color: Colors.black),
                onChanged: (String? value) {
                  setState(() {
                    _dropdownValue = value!;
                  });
                },
                items: categories
                    .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                    .toList(),
              ),
              actions: [
                IconButton(
                  onPressed: () => _addCategory(),
                  icon: Icon(Icons.add_box_outlined),
                ),
              ],
            ),

            body: listTasks[_dropdownValue]!.isEmpty
                ? Center(
                    child: Text(
                      'No tasks yet',
                      style: TextStyle(color: Colors.green, fontSize: 30),
                    ),
                  )
                : ListView.builder(
                    itemCount: listTask.length,
                    itemBuilder: (context, index) {
                      final task = listTask[index];
                      return Padding(
                        padding: const EdgeInsets.all(10.0),
                        child: Container(
                          decoration: BoxDecoration(
                            color: state.categoryColors[_dropdownValue] != null
                                ? Color(state.categoryColors[_dropdownValue]!)
                                : Colors.grey,
                            borderRadius: BorderRadius.circular(15),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.only(left: 10),
                            child: Row(
                              children: [
                                Expanded(
                                  child: Column(
                                    children: [
                                      Text(
                                        task.title,
                                        style: TextStyle(
                                          decoration: task.checked
                                              ? TextDecoration.lineThrough
                                              : null,
                                        ),
                                      ),
                                      Text(
                                        task.descripation,
                                        style: TextStyle(
                                          decoration: task.checked
                                              ? TextDecoration.lineThrough
                                              : null,
                                        ),
                                      ),
                                      Text(
                                        DateFormat(
                                          'dd/MM/yyyy HH:mm',
                                        ).format(task.dateTime),
                                        style: TextStyle(
                                          decoration: task.checked
                                              ? TextDecoration.lineThrough
                                              : null,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                Expanded(
                                  child: Checkbox(
                                    value: task.checked,
                                    onChanged: (value) {
                                      context.read<CubitTask>().putHiveData(
                                        task,
                                      );
                                      // setState(() {

                                      //   task.checked = value!;
                                      //   checkIndex = value;
                                      // });
                                    },
                                  ),
                                ),
                                IconButton(
                                  onPressed: () async {
                                    final shouldDelete = await showDialog<bool>(
                                      context: context,
                                      builder: (context) => AlertDialog(
                                        title: const Text("Confirm Deletion"),
                                        content: const Text(
                                          "Are you sure you want to delete this task?",
                                        ),
                                        actions: [
                                          TextButton(
                                            onPressed: () {
                                              Navigator.pop(context, false);
                                            },
                                            child: const Text("Cancel"),
                                          ),
                                          TextButton(
                                            onPressed: () {
                                              Navigator.pop(context, true);
                                            },
                                            child: const Text("Delete"),
                                          ),
                                        ],
                                      ),
                                    );

                                    if (shouldDelete == true) {
                                      context.read<CubitTask>().removeHiveData(
                                        task,
                                      );
                                    }
                                  },
                                  icon: const Icon(Icons.dangerous_outlined),
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
            floatingActionButton: FloatingActionButton(
              onPressed: () => _addTask(),
              child: Icon(Icons.add),
            ),
          );
        } else if (state is FaliuerState) {
          return Center(child: Text('Error: ${state.massage}'));
        } else {
          return const Center(child: CircularProgressIndicator());
        }
      },
    );
  }
}
