import 'package:smart_todo/features/todo/data/datasource/todo_local_datasource.dart';
import 'package:smart_todo/features/todo/data/models/tod_entity_mapper.dart';
import 'package:smart_todo/features/todo/data/models/todo_mapper.dart';
import 'package:smart_todo/features/todo/domain/entities/todo.dart';
import 'package:smart_todo/features/todo/domain/repositories/todo_repository.dart';

class TodoRepositoryImpl implements TodoRepository {
  final TodoLocalDatasource localDatasource;

  TodoRepositoryImpl(this.localDatasource);

  @override
  Future<void> addTodo(Todo todo) async {
    await localDatasource.addTodo(todo.toModel());
  }

  @override
  Future<void> deleteTodo(String id) async {
    await localDatasource.deleteTodo(id);
  }

  @override
  Future<List<Todo>> getTodos() async {
    final result = await localDatasource.getTodos();

    return result.map((e) => e.toEntity()).toList();
  }

  @override
  Future<void> updateTodo(Todo todo) async {
    await localDatasource.updateTodo(todo.toModel());
  }
}
