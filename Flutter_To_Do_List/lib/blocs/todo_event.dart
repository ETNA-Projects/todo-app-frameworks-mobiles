import 'package:equatable/equatable.dart';

abstract class ToDoEvent extends Equatable {
  @override
  List<Object> get props => [];
}

class LoadTodos extends ToDoEvent {}

class AddToDo extends ToDoEvent {
  final String title;
  final String description;
  final bool isCompleted;
  final bool isImportant;
  final DateTime dueDate;
  AddToDo(this.title, this.isCompleted, this.description, this.dueDate, this.isImportant);
}

class ToggleToDo extends ToDoEvent {
  final int id;
  final bool isCompleted;
  ToggleToDo(this.id, this.isCompleted);
}

class RemoveToDo extends ToDoEvent {
  final int id;
  RemoveToDo(this.id);
}

class UpdateToDo extends ToDoEvent {
  final int id;
  final String title;
  final String description;
  final DateTime? dueDate;
  final bool isCompleted;
  final bool isImportant;
  UpdateToDo(this.id, this.title, this.description, this.dueDate, this.isCompleted, this.isImportant);
}
