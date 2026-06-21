import 'dart:developer';

import 'package:isar_community/isar.dart';
import 'package:smart_todo/features/todo/data/datasource/todo_local_datasource.dart';
import 'package:smart_todo/features/todo/data/models/todo_model.dart';

class TodoLocalDatasourceImpl implements TodoLocalDatasource {
  final Isar isar;

  TodoLocalDatasourceImpl(this.isar);

  @override
  Future<void> addTodo(TodoModel todo) async {
    await isar.writeTxn(() async {
      await isar.todoModels.put(todo);
    });
  }

  @override
  Future<void> deleteTodo(String id) async {
    final todo = await isar.todoModels.filter().idEqualTo(id).findFirst();

    if (todo != null) {
      await isar.writeTxn(() async {
        await isar.todoModels.delete(todo.isarId);
      });
    }
  }

  @override
  Future<List<TodoModel>> getTodos() async {
    return await isar.todoModels.where().findAll();
  }

  @override
  Future<void> updateTodo(TodoModel todo) async {
    final existing = await isar.todoModels
        .filter()
        .idEqualTo(todo.id)
        .findFirst();

    if (existing == null) return;

    existing.title = todo.title;
    existing.completed = todo.completed;

    await isar.writeTxn(() async {
      log('update: ${existing.id}');
      await isar.todoModels.put(existing);
    });
  }
}
