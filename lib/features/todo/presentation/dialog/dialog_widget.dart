import 'package:flutter/material.dart';
import 'package:flutter_riverpod/src/core.dart';

import '../../domain/entities/todo.dart';
import '../providers/todo_provider.dart';

void showAddDialog(BuildContext context, WidgetRef ref) {
  final controller = TextEditingController();

  showDialog(
    context: context,

    builder: (_) {
      return AlertDialog(
        title: const Text('Add Todo'),

        content: TextField(controller: controller),

        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
            },

            child: const Text('Cancel'),
          ),

          ElevatedButton(
            onPressed: () async {
              if (controller.text.trim().isNotEmpty) {
                await ref
                    .read(todoProvider.notifier)
                    .addTodo(controller.text.trim());
              }

              Navigator.pop(context);
            },

            child: const Text('Save'),
          ),
        ],
      );
    },
  );
}

void showEditDialog(BuildContext context, Todo todo, WidgetRef ref) {
  final controller = TextEditingController();

  showDialog(
    context: context,

    builder: (_) {
      return AlertDialog(
        title: const Text('Edit Todo'),

        content: TextField(controller: controller),

        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
            },

            child: const Text('Cancel'),
          ),

          ElevatedButton(
            onPressed: () async {
              if (controller.text.trim().isNotEmpty) {
                await ref
                    .read(todoProvider.notifier)
                    .editTodo(todo, controller.text.trim());
              }

              Navigator.pop(context);
            },

            child: const Text('Save'),
          ),
        ],
      );
    },
  );
}
