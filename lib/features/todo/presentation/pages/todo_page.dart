import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:smart_todo/features/todo/domain/entities/todo.dart';

import '../dialog/dialog_widget.dart';
import '../providers/todo_provider.dart';
import '../widgets/todo_item.dart';

class TodoPage extends ConsumerStatefulWidget {
  const TodoPage({super.key});

  @override
  ConsumerState<TodoPage> createState() => _TodoPageState();
}

class _TodoPageState extends ConsumerState<TodoPage> {
  @override
  Widget build(BuildContext context) {
    final todosAsync = ref.watch(todoProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Todo App')),

      body: todosAsync.when(
        data: (todos) {
          if (todos.isEmpty) {
            return const Center(child: Text("No Todos Found"));
          }

          return ListView.builder(
            itemCount: todos.length,
            itemBuilder: (context, index) {
              final todo = todos[index];

              return GestureDetector(
                onLongPress: () async {
                  showEditDialog(context, todo, ref);
                },
                child: TodoItem(todo: todo, ref: ref),
              );
            },
          );
        },

        loading: () => const Center(child: CircularProgressIndicator()),

        error: (error, stack) => Center(child: Text(error.toString())),
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showAddDialog(context, ref);
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
