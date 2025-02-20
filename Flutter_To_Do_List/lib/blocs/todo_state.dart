import 'package:equatable/equatable.dart';
import '../models/todo.dart';

abstract class ToDoState extends Equatable {
  @override
  List<Object> get props => [];
}

class ToDoInitial extends ToDoState {}

class ToDoLoading extends ToDoState {}

class ToDoLoaded extends ToDoState {
  final List<ToDo> todos;
  ToDoLoaded(this.todos);

  @override
  List<Object> get props => [todos];
}

class ToDoError extends ToDoState {
  final String message;
  ToDoError(this.message);

  @override
  List<Object> get props => [message];
}
