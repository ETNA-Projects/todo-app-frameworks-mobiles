import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:to_do_list/main.dart';
import 'package:to_do_list/repositories/todo_repository.dart';
void main() {

  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('Ajout d\'une nouvelle tâche', (WidgetTester tester) async {

    //Init mon app
    await tester.pumpWidget(
      MyApp(
      todoRepository: ToDoRepository(),
      ),
    );

    // Vérifie que l'écran principal est affiché
    expect(find.text('Mes tâches'), findsOneWidget);

    // Appuie sur le bouton d'ajout
    await tester.tap(find.byIcon(Icons.add));
    await tester.pumpAndSettle();

    // Remplit le formulaire
    await tester.enterText(find.byKey(Key('title_field')), 'Nouvelle tâche');
    await tester.enterText(find.byKey(Key('desc_field')), 'Faire les courses');
    await tester.tap(find.byKey(Key('add_button')));
    await tester.pumpAndSettle();
    
    // Vérifie que la tâche est bien ajoutée à la liste
    expect(find.text('Nouvelle tâche'), findsOneWidget);
  });
}
