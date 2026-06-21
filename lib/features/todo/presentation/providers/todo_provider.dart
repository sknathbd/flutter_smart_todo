import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:smart_todo/features/todo/domain/entities/todo.dart';

import 'package:uuid/uuid.dart';

import '../../../../injection.dart';

import '../../domain/usecases/get_todos.dart';
import '../../domain/usecases/add_todo.dart';
import '../../domain/usecases/delete_todo.dart';
import '../../domain/usecases/update_todo.dart';

final todoProvider = AsyncNotifierProvider<TodoNotifier, List<Todo>>(
  TodoNotifier.new,
);

class TodoNotifier extends AsyncNotifier<List<Todo>> {
  final getTodos = sl<GetTodos>();
  final addTodoUseCase = sl<AddTodo>();
  final updateTodoUseCase = sl<UpdateTodo>();
  final deleteTodoUseCase = sl<DeleteTodo>();

  @override
  FutureOr<List<Todo>> build() async {
    return await getTodos();
  }

  Future<void> refreshTodos() async {
    state = const AsyncLoading();
    state = AsyncData(await getTodos());
  }

  Future<void> addTodo(String title) async {
    final todo = Todo(id: const Uuid().v4(), title: title, completed: false);

    await addTodoUseCase(todo);
    await refreshTodos();
  }

  Future<void> deleteTodo(String id) async {
    await deleteTodoUseCase(id);
    await refreshTodos();
  }

  Future<void> toggleTodo(Todo todo) async {
    final updated = Todo(
      id: todo.id,
      title: todo.title,
      completed: !todo.completed,
    );
    await updateTodoUseCase(updated);
    await refreshTodos();
  }

  Future<void> editTodo(Todo todo, String title) async {
    final updated = Todo(id: todo.id, title: title, completed: todo.completed);
    await updateTodoUseCase(updated);
    await refreshTodos();
  }
}
