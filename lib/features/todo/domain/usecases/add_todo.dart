import 'package:smart_todo/features/todo/domain/entities/todo.dart';
import 'package:smart_todo/features/todo/domain/repositories/todo_repository.dart';

class AddTodo {
  final TodoRepository repository;

  AddTodo(this.repository);

  Future<void> call(Todo todo) {
    return repository.addTodo(todo);
  }
}
