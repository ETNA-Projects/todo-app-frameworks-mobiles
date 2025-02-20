import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:to_do_list/blocs/todo_bloc.dart';
import 'package:to_do_list/models/todo.dart';
import 'package:to_do_list/repositories/todo_repository.dart';
import 'package:to_do_list/screens/view_task_screen.dart';

import 'home_screen_test.dart';

void main() {
  ToDoRepository repository = ToDoRepository();

  final ToDo taskToView = ToDo(
    id: 1,
    title: 'Tâche existante',
    description: 'Description de la tâche existante',
    isCompleted: false,
    isImportant: true,
    dueDate: DateTime.now().add(const Duration(days: 1)),
    createdAt: DateTime.now(),
  );

  testWidgets("L'écran Visualisation d'une Tâche a un titre",
      (WidgetTester tester) async {
    final fakeBloc = FakeToDoBloc(repository);

    await tester.pumpWidget(
      BlocProvider<ToDoBloc>.value(
        value: fakeBloc,
        child: MaterialApp(
          home: ViewTaskScreen(todo: taskToView),
        ),
      ),
    );
    final titleFinder = find.text('Détails de la tâche');
    expect(titleFinder, findsOneWidget);
  });

  testWidgets("L'écran Visualisation d'une Tâche a un bouton de suppression",
      (WidgetTester tester) async {
    final fakeBloc = FakeToDoBloc(repository);

    await tester.pumpWidget(
      BlocProvider<ToDoBloc>.value(
        value: fakeBloc,
        child: MaterialApp(
          home: ViewTaskScreen(todo: taskToView),
        ),
      ),
    );
    final buttonFinder = find.byKey(const Key('delete_button'));
    expect(buttonFinder, findsOneWidget);
  });

  testWidgets("L'écran Visualisation d'une Tâche a un bouton de modification",
      (WidgetTester tester) async {
    final fakeBloc = FakeToDoBloc(repository);

    await tester.pumpWidget(
      BlocProvider<ToDoBloc>.value(
        value: fakeBloc,
        child: MaterialApp(
          home: ViewTaskScreen(todo: taskToView),
        ),
      ),
    );
    final buttonFinder = find.byKey(const Key('edit_button'));
    expect(buttonFinder, findsOneWidget);
  });

  testWidgets("L'écran Visualisation d'une Tâche affiche le titre de la tâche",
      (WidgetTester tester) async {
    final fakeBloc = FakeToDoBloc(repository);

    await tester.pumpWidget(
      BlocProvider<ToDoBloc>.value(
        value: fakeBloc,
        child: MaterialApp(
          home: ViewTaskScreen(todo: taskToView),
        ),
      ),
    );
    final titleFinder = find.text('Tâche existante');
    expect(titleFinder, findsOneWidget);
  });

  testWidgets(
      "L'écran Visualisation d'une Tâche affiche la description de la tâche",
      (WidgetTester tester) async {
    final fakeBloc = FakeToDoBloc(repository);

    await tester.pumpWidget(
      BlocProvider<ToDoBloc>.value(
        value: fakeBloc,
        child: MaterialApp(
          home: ViewTaskScreen(todo: taskToView),
        ),
      ),
    );
    final descriptionFinder = find.text('Description de la tâche existante');
    expect(descriptionFinder, findsOneWidget);
  });

  testWidgets(
      "L'écran Visualisation d'une Tâche affiche la date d'échéance de la tâche",
      (WidgetTester tester) async {
    final fakeBloc = FakeToDoBloc(repository);

    await tester.pumpWidget(
      BlocProvider<ToDoBloc>.value(
        value: fakeBloc,
        child: MaterialApp(
          home: ViewTaskScreen(todo: taskToView),
        ),
      ),
    );
    final dateFinder = find.text('${taskToView.dueDate.day.toString().padLeft(2, '0')}/${taskToView.dueDate.month.toString().padLeft(2, '0')}/${taskToView.dueDate.year}');
    expect(dateFinder, findsOneWidget);
  });

  testWidgets(
      "L'écran Visualisation d'une Tâche affiche si la tâche est importante",
      (WidgetTester tester) async {
    final fakeBloc = FakeToDoBloc(repository);

    await tester.pumpWidget(
      BlocProvider<ToDoBloc>.value(
        value: fakeBloc,
        child: MaterialApp(
          home: ViewTaskScreen(todo: taskToView),
        ),
      ),
    );
    final importantFinder = find.text('Tâche importante');
    expect(importantFinder, findsOneWidget);
  });
}
