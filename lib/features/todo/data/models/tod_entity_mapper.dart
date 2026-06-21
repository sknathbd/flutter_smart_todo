import 'package:smart_todo/features/todo/data/models/todo_model.dart';
import 'package:smart_todo/features/todo/domain/entities/todo.dart';

extension TodEntityMapper on Todo {
  TodoModel toModel() {
    return TodoModel()
      ..id = id
      ..title = title
      ..completed = completed;
  }
}
