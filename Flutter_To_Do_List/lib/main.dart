import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'blocs/todo_bloc.dart';
import 'blocs/todo_event.dart';
import 'repositories/todo_repository.dart';
import 'screens/home_screen.dart';

void main() {
  final ToDoRepository todoRepository = ToDoRepository();
  final startTime = DateTime.now();  // Capture le temps au début du démarrage

  runApp(MyApp(todoRepository: todoRepository));
  final endTime = DateTime.now();  // Capture le temps après l'initialisation
  final time = endTime.difference(startTime);
  print('start time: ${time.inMilliseconds} ms');
}

class MyApp extends StatelessWidget {
  final ToDoRepository todoRepository;

  const MyApp({super.key, required this.todoRepository});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ToDoBloc(todoRepository)..add(LoadTodos()),
      child: MaterialApp(
        theme: ThemeData(
          primarySwatch: Colors.blue,
          visualDensity: VisualDensity.adaptivePlatformDensity,
          fontFamily: 'Helvetica',

        ),
        debugShowCheckedModeBanner: false,
        home: HomeScreen(),
      ),
    );
  }
}
