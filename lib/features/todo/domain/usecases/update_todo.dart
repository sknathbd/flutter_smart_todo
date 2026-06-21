import 'package:smart_todo/features/todo/domain/entities/todo.dart';
import 'package:smart_todo/features/todo/domain/repositories/todo_repository.dart';

class UpdateTodo {
  final TodoRepository repository;

  UpdateTodo(this.repository);

  Future<void> call(Todo todo) {
    return repository.updateTodo(todo);
  }
}
