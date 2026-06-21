import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers/todo_provider.dart';

class TodoPage extends ConsumerStatefulWidget {

  const TodoPage({super.key});

  @override
  ConsumerState<TodoPage> createState() =>
      _TodoPageState();
}

class _TodoPageState
    extends ConsumerState<TodoPage> {

  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      ref.read(todoProvider.notifier)
          .loadTodos();
    });
  }

  @override
  Widget build(BuildContext context) {

    final todos = ref.watch(todoProvider);

    return Scaffold(

      appBar: AppBar(
        title: const Text('Todo App'),
      ),

      body: ListView.builder(

        itemCount: todos.length,

        itemBuilder: (context,index) {

          final todo = todos[index];

          return CheckboxListTile(

            value: todo.completed,

            title: Text(todo.title),

            onChanged: (_) {

              ref.read(todoProvider.notifier)
                  .toggleTodo(todo);
            },

            secondary: IconButton(

              icon: const Icon(Icons.delete),

              onPressed: () {

                ref.read(todoProvider.notifier)
                    .deleteTodo(todo.id);
              },
            ),
          );
        },
      ),

      floatingActionButton: FloatingActionButton(

        onPressed: () {
          _showAddDialog(context);
        },

        child: const Icon(Icons.add),
      ),
    );
  }

  void _showAddDialog(BuildContext context) {

    final controller = TextEditingController();

    showDialog(

      context: context,

      builder: (_) {

        return AlertDialog(

          title: const Text(
            'Add Todo',
          ),

          content: TextField(
            controller: controller,
          ),

          actions: [

            TextButton(

              onPressed: () {

                Navigator.pop(context);
              },

              child: const Text('Cancel'),
            ),

            ElevatedButton(

              onPressed: () async {

                if(controller.text.trim().isNotEmpty){

                  await ref
                      .read(todoProvider.notifier)
                      .addTodo(
                    controller.text.trim(),
                  );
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
}