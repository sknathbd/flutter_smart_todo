import 'package:smart_todo/features/todo/data/models/todo_model.dart';

abstract class TodoLocalDatasource {
  Future<List<TodoModel>> getTodos();

  Future<void> addTodo(TodoModel todoModel);

  Future<void> updateTodo(TodoModel todoModel);

  Future<void> deleteTodo(String id);
}
