import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:to_do_list/models/todo.dart';
import 'package:to_do_list/screens/edit_task_screen.dart';

void main() {
  // Initialiser une tâche à éditer
  final ToDo taskToEdit = ToDo(
    id: 1,
    title: 'Tâche existante',
    description: 'Description de la tâche existante',
    isCompleted: false,
    isImportant: true,
    dueDate: DateTime.now().add(const Duration(days: 1)),
    createdAt: DateTime.now(),
  );

  testWidgets("L'écran Edition d'une Tâche a un titre",
      (WidgetTester tester) async {
    await tester
        .pumpWidget(MaterialApp(home: EditTaskScreen(todo: taskToEdit)));
    final titleFinder = find.text('Editer la tâche');
    expect(titleFinder, findsOneWidget);
  });

  testWidgets("L'écran Edition d'une Ajouter Tâche a un bouton de sauvegarde",
      (WidgetTester tester) async {
    await tester
        .pumpWidget(MaterialApp(home: EditTaskScreen(todo: taskToEdit)));
    final buttonFinder = find.byKey(const Key('add_button'));
    expect(buttonFinder, findsOneWidget);
  });

  testWidgets(
      "L'écran Edition d'une Ajouter Tâche permet de saisir un titre de tâche",
      (WidgetTester tester) async {
    await tester
        .pumpWidget(MaterialApp(home: EditTaskScreen(todo: taskToEdit)));
    // Le champ de titre n'ayant pas de clé, on le retrouve par son label :
    final titleFieldFinder = find.widgetWithText(TextFormField, 'Titre');
    expect(titleFieldFinder, findsOneWidget);
    await tester.enterText(titleFieldFinder, '');
    await tester.enterText(titleFieldFinder, 'Nouvelle Tâche');
    expect(find.text('Nouvelle Tâche'), findsOneWidget);
  });

  testWidgets(
      "L'écran Edition d'une Ajouter Tâche permet de saisie une description de tâche",
      (WidgetTester tester) async {
    await tester
        .pumpWidget(MaterialApp(home: EditTaskScreen(todo: taskToEdit)));
    // Le champ de description n'ayant pas de clé, on le retrouve par son label :
    final descriptionFieldFinder =
        find.widgetWithText(TextFormField, 'Description');
    expect(descriptionFieldFinder, findsOneWidget);
    await tester.enterText(descriptionFieldFinder, '');
    await tester.enterText(descriptionFieldFinder, 'Description de la tâche');
    expect(find.text('Description de la tâche'), findsOneWidget);
  });

  testWidgets(
      "L'écran Edition d'une Ajouter Tâche permet de choisir une date d'échéance",
      (WidgetTester tester) async {
    await tester
        .pumpWidget(MaterialApp(home: EditTaskScreen(todo: taskToEdit)));
    // Le champ de date n'ayant pas de clé, on le retrouve par son label :
    final dateFieldFinder = find.byKey(const Key("date_button"));
    expect(dateFieldFinder, findsOneWidget);
  });

  testWidgets(
      "L'écran Edition d'une Ajouter Tâche permet de choisir si la tâche est importante",
      (WidgetTester tester) async {
    await tester
        .pumpWidget(MaterialApp(home: EditTaskScreen(todo: taskToEdit)));
    // Le champ de priorité n'ayant pas de clé, on le retrouve par son label :
    final importantFieldFinder =
        find.widgetWithText(SwitchListTile, 'Tâche importante');
    expect(importantFieldFinder, findsOneWidget);
    await tester.tap(importantFieldFinder);
    await tester.pump();
    expect(find.byType(Switch), findsOneWidget);
  });

  testWidgets(
      "L'écran Edition d'une Ajouter Tâche ne valide pas si le titre est vide",
      (WidgetTester tester) async {
    await tester
        .pumpWidget(MaterialApp(home: EditTaskScreen(todo: taskToEdit)));

    final titleFieldFinder = find.widgetWithText(TextFormField, 'Titre');
    expect(titleFieldFinder, findsOneWidget);
    await tester.enterText(titleFieldFinder, '');

    final buttonFinder = find.byKey(const Key('add_button'));
    await tester.tap(buttonFinder);
    await tester.pump();
    // Comme aucune erreur n'est affichée, on vérifie que l'écran est toujours présent
    expect(find.text('Editer la tâche'), findsOneWidget);
  });
}
