import 'package:flutter_bloc/flutter_bloc.dart';
import 'todo_event.dart';
import 'todo_state.dart';
import '../repositories/todo_repository.dart';

class ToDoBloc extends Bloc<ToDoEvent, ToDoState> {
  final ToDoRepository repository;

  ToDoBloc(this.repository) : super(ToDoInitial()) {
    on<LoadTodos>((event, emit) async {
      emit(ToDoLoading());
      try {
        final todos = await repository.fetchTodos();
        emit(ToDoLoaded(todos));
      } catch (e) {
        emit(ToDoError("Erreur lors du chargement des données"));
      }
    });

    on<AddToDo>((event, emit) async {
      try {
        final newTodo = await repository.addTodo(
            event.title, event.description, event.isCompleted, event.isImportant, event.dueDate, DateTime.now());
        final currentState = state;
        if (currentState is ToDoLoaded) {
          emit(ToDoLoaded([...currentState.todos, newTodo]));
        }
      } catch (e) {
        emit(ToDoError("Erreur lors de l'ajout"));
      }
    });

    on<ToggleToDo>((event, emit) async {
      if (state is ToDoLoaded) {
        final updatedTodos = (state as ToDoLoaded).todos.map((todo) {
          if (todo.id == event.id) {
            return todo.copyWith(isCompleted: event.isCompleted);
          }
          return todo;
        }).toList();
        emit(ToDoLoaded(updatedTodos));
        await repository.toggleTodo(event.id, event.isCompleted);
      }
    });

    on<RemoveToDo>((event, emit) async {
      if (state is ToDoLoaded) {
        final updatedTodos = (state as ToDoLoaded)
            .todos
            .where((todo) => todo.id != event.id)
            .toList();
        emit(ToDoLoaded(updatedTodos));
        await repository.deleteTodo(event.id);
      }
    });

    on<UpdateToDo>((event, emit) async {
      if (state is ToDoLoaded) {
        final updatedTodos = (state as ToDoLoaded).todos.map((todo) {
          if (todo.id == event.id) {
            return todo.copyWith(
              title: event.title,
              description: event.description,
              dueDate: event.dueDate,
              isCompleted: event.isCompleted,
              isImportant: event.isImportant,
            );
          }
          return todo;
        }).toList();
        emit(ToDoLoaded(updatedTodos));
        await repository.updateTodo(event.id, event.title, event.description, event.isCompleted, event.isImportant, event.dueDate);
      }
    });
  }
}
