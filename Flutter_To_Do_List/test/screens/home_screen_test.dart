import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:to_do_list/blocs/todo_bloc.dart';
import 'package:to_do_list/blocs/todo_state.dart';
import 'package:to_do_list/models/todo.dart';
import 'package:to_do_list/repositories/todo_repository.dart';
import 'package:to_do_list/screens/todo_list_screen.dart';

class FakeToDoBloc extends ToDoBloc {
  FakeToDoBloc(super.repository) {
    // Directement émettre un état chargé avec des todos de test
    emit(ToDoLoaded([
      ToDo(
        id: 1,
        title: 'Test Task 1',
        description: 'Description 1',
        isCompleted: false,
        isImportant: false,
        dueDate: DateTime.now().add(const Duration(days: 1)),
        createdAt: DateTime.now(),
      ),
      ToDo(
        id: 2,
        title: 'Test Task 2',
        description: 'Description 2',
        isCompleted: false,
        isImportant: true,
        dueDate: DateTime.now().add(const Duration(days: 2)),
        createdAt: DateTime.now(),
      ),
    ]));
  }

  @override
  void add(event) {
    // Optionnel si vous voulez intercepter les événements
  }
}

void main() {
  ToDoRepository repository = ToDoRepository();

    testWidgets("Verifier si le titre de la AppBar = Mes taches",
    (WidgetTester tester) async {
    final fakeBloc = FakeToDoBloc(repository);
    await tester.pumpWidget(
      BlocProvider<ToDoBloc>.value(
        value: fakeBloc,
        child: const MaterialApp(
          home: ToDoListScreen(),
        ),
      ),
    );
    await tester.pumpAndSettle();

    // Vérifier que le titre de l'AppBar est correct
    expect(find.text('Mes tâches'), findsOneWidget);
  });

  testWidgets("Vérifier si y'a bien une section avec Tâches importante avec la task importante", (WidgetTester tester) async {
    final fakeBloc = FakeToDoBloc(repository);
    await tester.pumpWidget(
      BlocProvider<ToDoBloc>.value(
        value: fakeBloc,
        child: const MaterialApp(
          home: ToDoListScreen(),
        ),
      ),
    );
    await tester.pumpAndSettle();

    // Vérifier que la section des tâches importantes est présente
    expect(find.text('Tâches importantes'), findsOneWidget);
    // Vérifier que la tâche importante est présente
    expect(find.text('Test Task 2'), findsOneWidget);

    // Vérifier que la section des tâches complétées n'est pas présente
    expect(find.text('Tâches complétées'), findsNothing);

    // Vérifier que la tâche en cours est présente

    expect(find.text("Tâches en cours"), findsOneWidget);

    expect(find.text('Test Task 1'), findsOneWidget);
  });

    testWidgets('Vérifier le chargement des todos dans ToDoListScreen',
      (WidgetTester tester) async {
    // Fournir le fake bloc à l'écran
    final fakeBloc = FakeToDoBloc(repository);
    await tester.pumpWidget(
      BlocProvider<ToDoBloc>.value(
        value: fakeBloc,
        child: const MaterialApp(
          home: ToDoListScreen(),
        ),
      ),
    );
    // Attendre que l'écran termine de charger tout (animation, futures, etc.)
    await tester.pumpAndSettle();

    // Vérifier que la liste affiche bien les todos
    expect(find.text('Test Task 1'), findsOneWidget);
    expect(find.text('Test Task 2'), findsOneWidget);
  });

  testWidgets("Verifier si y'a un bouton en bas a droite pour ajouter une tâche",
    (WidgetTester tester) async {
    final fakeBloc = FakeToDoBloc(repository);
    await tester.pumpWidget(
      BlocProvider<ToDoBloc>.value(
        value: fakeBloc,
        child: const MaterialApp(
          home: ToDoListScreen(),
        ),
      ),
    );
    await tester.pumpAndSettle();

    // Vérifier que le bouton d'ajout est présent
    expect(find.byIcon(Icons.add), findsOneWidget);
  });
}
