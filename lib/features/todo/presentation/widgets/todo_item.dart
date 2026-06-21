
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/entities/todo.dart';
import '../providers/todo_provider.dart';

class TodoItem extends StatelessWidget {
  const TodoItem({
    super.key,
    required this.todo,
    required this.ref,
  });

  final Todo todo;
  final WidgetRef ref;

  @override
  Widget build(BuildContext context) {
    return CheckboxListTile(
      value: todo.completed,
      title: Text(todo.title),

      onChanged: (_) {
        ref.read(todoProvider.notifier).toggleTodo(todo);
      },

      secondary: IconButton(
        icon: const Icon(Icons.delete),
        onPressed: () {
          ref.read(todoProvider.notifier).deleteTodo(todo.id);
        },
      ),
    );
  }
}
