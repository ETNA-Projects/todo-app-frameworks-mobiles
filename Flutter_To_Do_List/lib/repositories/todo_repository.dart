import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/todo.dart';

class ToDoRepository {
  final String baseUrl = "http://85.31.237.14/todos";

  Future<List<ToDo>> fetchTodos() async {
    final response = await http.get(Uri.parse(baseUrl));
    if (response.statusCode == 200) {
      List<dynamic> data = jsonDecode(response.body);
      return data.map((json) => ToDo.fromJson(json)).toList();
    } else {
      throw Exception("Erreur lors du chargement des ToDos");
    }
  }

  Future<ToDo> addTodo(
    String title,
    String description,
    bool isCompleted,
    bool isImportant,
    DateTime? dueDate,
    DateTime createdAt,
  ) async {
    final response = await http.post(
      Uri.parse(baseUrl),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'title': title,
        'description': description,
        'isCompleted': isCompleted,
        'isImportant': isImportant,
        'dueDate': dueDate?.toIso8601String(),
        'createdAt': createdAt.toIso8601String(),
      }),
    );
    if (response.statusCode == 201) {
      return ToDo.fromJson(jsonDecode(response.body));
    } else {
      throw Exception("Erreur lors de l'ajout du ToDo");
    }
  }

  Future<void> toggleTodo(int id, bool isCompleted) async {
    await http.put(
      Uri.parse('$baseUrl/$id'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'isCompleted': isCompleted}),
    );
  }

  Future<void> updateTodo(int id, String title, String description, bool isCompleted, bool isImportant, DateTime? dueDate) async {
    await http.put(
      Uri.parse('$baseUrl/$id'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'title': title,
        'description': description,
        'isCompleted': isCompleted,
        'isImportant': isImportant,
        'dueDate': dueDate?.toIso8601String(),
      }),
    );
  }

  Future<void> deleteTodo(int id) async {
    await http.delete(Uri.parse('$baseUrl/$id'));
  }
}
