import 'package:smart_todo/features/todo/data/models/todo_model.dart';
import 'package:smart_todo/features/todo/domain/entities/todo.dart';

extension TodoMapper on TodoModel {
  Todo toEntity() {
    return Todo(id: id, title: title, completed: completed);
  }
}
