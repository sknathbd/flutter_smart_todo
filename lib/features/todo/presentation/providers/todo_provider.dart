import 'package:flutter_riverpod/legacy.dart';
import 'package:smart_todo/features/todo/domain/entities/todo.dart';
import 'package:smart_todo/features/todo/presentation/providers/todo_notifier.dart';

final todoProvider = StateNotifierProvider<TodoNotifier, List<Todo>>(
  (ref) => TodoNotifier(),
);
