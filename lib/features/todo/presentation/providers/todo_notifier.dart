import 'dart:developer';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:uuid/uuid.dart';

import '../../domain/entities/todo.dart';

import '../../../../injection.dart';

import '../../domain/usecases/get_todos.dart';
import '../../domain/usecases/add_todo.dart';
import '../../domain/usecases/delete_todo.dart';
import '../../domain/usecases/update_todo.dart';

class TodoNotifier extends StateNotifier<List<Todo>> {
  TodoNotifier() : super([]);

  final getTodos = sl<GetTodos>();
  final addTodoUseCase = sl<AddTodo>();
  final updateTodoUseCase = sl<UpdateTodo>();
  final deleteTodoUseCase = sl<DeleteTodo>();

  Future<void> loadTodos() async {
    state = await getTodos();
  }

  Future<void> addTodo(String title) async {
    final todo = Todo(id: const Uuid().v4(), title: title, completed: false);

    await addTodoUseCase(todo);
    await loadTodos();
  }

  Future<void> deleteTodo(String id) async {
    await deleteTodoUseCase(id);
    await loadTodos();
  }

  Future<void> toggleTodo(Todo todo) async {
    final updated = Todo(
      id: todo.id,
      title: todo.title,
      completed: !todo.completed,
    );
    await updateTodoUseCase(updated);
    await loadTodos();
  }
}
