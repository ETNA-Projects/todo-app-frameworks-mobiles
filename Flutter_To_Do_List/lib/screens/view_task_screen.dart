import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:to_do_list/screens/edit_task_screen.dart';

import '../blocs/todo_bloc.dart';
import '../blocs/todo_event.dart';
import '../blocs/todo_state.dart';
import '../models/todo.dart';

class ViewTaskScreen extends StatefulWidget {
  final ToDo todo;

  const ViewTaskScreen({Key? key, required this.todo}) : super(key: key);

  @override
  _ViewTaskScreenState createState() => _ViewTaskScreenState();
}

class _ViewTaskScreenState extends State<ViewTaskScreen> {
  late ToDo _todo;

  @override
  void initState() {
    super.initState();
    _todo = widget.todo;
  }

  @override
  void dispose() {
    super.dispose();
  }

  Future<void> _editTask() async {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => EditTaskScreen(todo: _todo)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<ToDoBloc, ToDoState>(
      listener: (context, state) {
        if (state is ToDoLoaded) {
          final updatedTodo = state.todos.firstWhere((todo) => todo.id == _todo.id, orElse: () => _todo);
          setState(() {
            _todo = updatedTodo;
          });
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: const Text("Détails de la tâche"),
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Card(
                child: ListTile(
                  leading: const Icon(Icons.title),
                  title: const Text("Titre"),
                  subtitle: Text(
                    _todo.title,
                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Card(
                child: ListTile(
                  leading: const Icon(Icons.description),
                  title: const Text("Description"),
                  subtitle: Text(
                    _todo.description,
                    style: const TextStyle(fontSize: 16),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Card(
                child: ListTile(
                  leading: const Icon(Icons.calendar_today),
                  title: const Text("Échéance"),
                  subtitle: Text(
                    DateFormat('dd/MM/yyyy').format(_todo.dueDate),
                    style: const TextStyle(fontSize: 16),
                  ),
                ),
              ),
              Card(
                child: ListTile(
                  leading: const Icon(Icons.priority_high),
                  title: const Text("Tâche importante"),
                  trailing: Icon(
                    Icons.check_circle,
                    color: _todo.isImportant ? Colors.blue : Colors.grey,
                  ),
                ),
              ),
              const SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Expanded(
                    child: ElevatedButton.icon(
                      key: const Key('edit_button'),
                      onPressed: _editTask,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      icon: const Icon(Icons.edit, color: Colors.white),
                      label: const Text("Modifier",
                          style: TextStyle(color: Colors.white, fontSize: 16)),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: ElevatedButton.icon(
                      key: const Key('delete_button'),
                      onPressed: () {
                        context.read<ToDoBloc>().add(RemoveToDo(_todo.id));
                        Navigator.pop(context, true);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      icon: const Icon(Icons.delete, color: Colors.white),
                      label: const Text("Supprimer",
                          style: TextStyle(color: Colors.white, fontSize: 16)),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}