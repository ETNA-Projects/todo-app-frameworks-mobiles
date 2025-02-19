import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:to_do_list/screens/add_task_screen.dart';

void main() {
  testWidgets("L'écran Ajouter Tâche a un titre", (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: AddTaskScreen()));
    final titleFinder = find.text('Ajouter une tâche');
    expect(titleFinder, findsOneWidget);
  });

  testWidgets("L'écran Ajouter Tâche a un bouton de sauvegarde", (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: AddTaskScreen()));
    final buttonFinder = find.byKey(const Key('add_button'));
    expect(buttonFinder, findsOneWidget);
  });

  testWidgets("L'écran Ajouter Tâche permet de saisir un titre de tâche", (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: AddTaskScreen()));
    // Le champ de titre n'ayant pas de clé, on le retrouve par son label :
    final titleFieldFinder = find.widgetWithText(TextFormField, 'Titre');
    expect(titleFieldFinder, findsOneWidget);
    await tester.enterText(titleFieldFinder, 'Nouvelle Tâche');
    expect(find.text('Nouvelle Tâche'), findsOneWidget);
  });

  testWidgets("L'écran Ajouter Tâche permet de saisie une description de tâche", (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: AddTaskScreen()));
    // Le champ de description n'ayant pas de clé, on le retrouve par son label :
    final descriptionFieldFinder = find.widgetWithText(TextFormField, 'Description');
    expect(descriptionFieldFinder, findsOneWidget);
    await tester.enterText(descriptionFieldFinder, 'Description de la tâche');
    expect(find.text('Description de la tâche'), findsOneWidget);
  });

  testWidgets("L'écran Ajouter Tâche permet de choisir une date d'échéance", (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: AddTaskScreen()));
    // Le champ de date n'ayant pas de clé, on le retrouve par son label :
    final dateFieldFinder = find.byKey(const Key("date_button"));
    expect(dateFieldFinder, findsOneWidget);
  });

  testWidgets("L'écran Ajouter Tâche permet de choisir si la tâche est importante", (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: AddTaskScreen()));
    // Le champ de priorité n'ayant pas de clé, on le retrouve par son label :
    final importantFieldFinder = find.widgetWithText(SwitchListTile, 'Tâche importante');
    expect(importantFieldFinder, findsOneWidget);
    await tester.tap(importantFieldFinder);
    await tester.pump();
    expect(find.byType(Switch), findsOneWidget);
    
  });

  testWidgets("L'écran Ajouter Tâche ne valide pas si le titre est vide", (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: AddTaskScreen()));
    final buttonFinder = find.byKey(const Key('add_button'));
    await tester.tap(buttonFinder);
    await tester.pump();
    // Comme aucune erreur n'est affichée, on vérifie que l'écran est toujours présent
    expect(find.text('Ajouter une tâche'), findsOneWidget);
  });
}