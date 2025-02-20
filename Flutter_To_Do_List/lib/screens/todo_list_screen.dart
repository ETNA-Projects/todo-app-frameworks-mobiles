import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:to_do_list/screens/add_task_screen.dart';
import 'package:to_do_list/screens/view_task_screen.dart';

import '../blocs/todo_bloc.dart';
import '../blocs/todo_event.dart';
import '../blocs/todo_state.dart';
import '../models/todo.dart';

class ToDoListScreen extends StatelessWidget {
  const ToDoListScreen({super.key});

  Widget _buildSectionImportant(BuildContext context, List<ToDo> todos) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          color: const Color.fromARGB(255, 255, 255, 255),
          padding: const EdgeInsets.all(8),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 8.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Padding(
                  padding: EdgeInsets.all(8.0),
                  child: Row(
                    children: [
                      Icon(Icons.warning, color: Colors.orange),
                      SizedBox(width: 8),
                      Text(
                        "Tâches importantes",
                        style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.orange),
                      ),
                    ],
                  ),
                ),
                Text('${todos.length} tâches',style: const TextStyle(color: Colors.grey)),
              ],
            ),
          ),
        ),
        ...todos
            .map((todo) => Card(
                  color: const Color.fromARGB(255, 255, 255, 255),
                  shadowColor: const Color.fromARGB(255, 224, 224, 224),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                    side: const BorderSide(
                      color: Colors.orange,
                      width: 2,
                    ),
                  ),
                  elevation: 3,
                  margin: const EdgeInsets.symmetric(vertical: 8),
                  child: ListTile(
                    contentPadding: const EdgeInsets.all(12),
                    leading: Checkbox(
                      value: todo.isCompleted,
                      onChanged: (_) {
                        context
                            .read<ToDoBloc>()
                            .add(ToggleToDo(todo.id, !todo.isCompleted));
                      },
                    ),
                    title: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      spacing: 6,
                      children: [
                        Text(
                          todo.title,
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            decoration: todo.isCompleted
                                ? TextDecoration.lineThrough
                                : null,
                          ),
                        ),
                        Row(
                          spacing: 6,
                          children: [
                            const Icon(Icons.warning,
                                color: Colors.orange, size: 16),
                            Text(
                              "Échéance: ${DateFormat('dd/MM/yyyy').format(todo.dueDate)}",
                              style: const TextStyle(fontSize: 12),
                            ),
                          ],
                        )
                      ],
                    ),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.arrow_forward_ios, color: Colors.grey,size: 16),
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) =>
                                      ViewTaskScreen(todo: todo)),
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                  
                ))
            .toList(),
      ],
    );
  }

  Widget _buildSectionEnCours(BuildContext context, List<ToDo> todos) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          color: const Color.fromARGB(255, 255, 255, 255),
          padding: const EdgeInsets.all(18),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 8.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  "Tâches en cours",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                Text('${todos.length} tâches',style: const TextStyle(color: Colors.grey)),
              ],
            ),
          ),
        ),
        ...todos
            .map((todo) => Card(
                  color: const Color.fromARGB(255, 255, 255, 255),
                  shadowColor: const Color.fromARGB(255, 255, 255, 255),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                  elevation: 3,
                  margin: const EdgeInsets.symmetric(vertical: 8),
                  child: ListTile(
                    contentPadding: const EdgeInsets.all(12),
                    leading: Checkbox(
                      value: todo.isCompleted,
                      onChanged: (_) {
                        context
                            .read<ToDoBloc>()
                            .add(ToggleToDo(todo.id, !todo.isCompleted));
                      },
                    ),
                    title: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          todo.title,
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            decoration: todo.isCompleted
                                ? TextDecoration.lineThrough
                                : null,
                          ),
                        ),
                        Text(
                          "Échéance: ${DateFormat('dd/MM/yyyy').format(todo.dueDate)}",
                          style: const TextStyle(fontSize: 12),
                        ),
                      ],
                    ),
                    trailing: IconButton(
                      icon: const Icon(Icons.arrow_forward_ios, color: Colors.grey,size: 16,),
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => ViewTaskScreen(todo: todo)),
                        );
                      },
                    ),
                  ),
                ))
            .toList(),
      ],
    );
  }

  Widget _buildSectionComplete(BuildContext context, List<ToDo> todos) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          color: const Color.fromARGB(255, 255, 255, 255),
          padding: const EdgeInsets.all(18),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 8.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  "Tâches complétées",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text('${todos.length} tâches',
                    style: const TextStyle(color: Colors.grey)),
              ],
            ),
          ),
        ),
        ...todos
            .map((todo) => Card(
                  color: const Color.fromARGB(255, 255, 255, 255),
                  shadowColor: const Color.fromARGB(255, 224, 224, 224),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                    side: const BorderSide(
                      color: Colors.green,
                      width: 2,
                    ),
                  ),
                  elevation: 3,
                  margin: const EdgeInsets.symmetric(vertical: 8),
                  child: ListTile(
                    contentPadding: const EdgeInsets.all(12),
                    leading: Checkbox(
                      value: todo.isCompleted,
                      activeColor: Colors.green,
                      onChanged: (_) {
                        context
                            .read<ToDoBloc>()
                            .add(ToggleToDo(todo.id, !todo.isCompleted));
                      },
                    ),
                    title: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          todo.title,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const Text(
                          "Complétée",
                          style: TextStyle(
                            color: Colors.green,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                    trailing: IconButton(
                      icon: const Icon(Icons.arrow_forward_ios, color: Colors.grey,size: 16),
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => ViewTaskScreen(todo: todo)),
                        );
                      },
                    ),
                  ),
                ))
            .toList(),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        elevation: 4,
        backgroundColor: const Color.fromARGB(255, 255, 255, 255),
        title: const Text('Mes tâches'),
      ),
      body: BlocBuilder<ToDoBloc, ToDoState>(
        builder: (context, state) {
          if (state is ToDoLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is ToDoLoaded) {
            final importantTodos = state.todos
                .where((todo) => todo.isImportant && !todo.isCompleted)
                .toList();
            final regularTodos = state.todos
                .where((todo) => !todo.isImportant && !todo.isCompleted)
                .toList();
            final completedTodos =
                state.todos.where((todo) => todo.isCompleted).toList();

            return ListView(
              padding: const EdgeInsets.all(20),
                children: [
                if (importantTodos.isNotEmpty) ...[
                  _buildSectionImportant(
                  context,
                  importantTodos,
                  ),
                  const SizedBox(height: 20),
                ],
                if (regularTodos.isNotEmpty) ...[
                  _buildSectionEnCours(
                  context,
                  regularTodos,
                  ),
                  const SizedBox(height: 20),
                ],
                if (completedTodos.isNotEmpty)
                  _buildSectionComplete(
                  context,
                  completedTodos,
                  ),
                ],
            );
          }
          return const Center(child: Text("Aucune tâche"));
        },
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.blue,
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const AddTaskScreen()),
          );
        },
        child: const Icon(Icons.add,color: Colors.white, ),
      ),
    );
  }
}
