import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:todoapp/features/todos/models/todo.dart';
import 'package:todoapp/core/providers/todo_provider.dart';

class AddTodoDialog {
  static void show(BuildContext context, WidgetRef ref) {
    final titleController = TextEditingController();
    TodoStatus selectedStatus = TodoStatus.notStarted;
    TodoPriority selectedPriority = TodoPriority.low;

    showDialog(
      context: context,
      builder: (_) => StatefulBuilder(
        builder: (context, setState) {
          return AlertDialog(
            title: const Text("Add Todo"),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: titleController,
                  decoration: const InputDecoration(labelText: "Title"),
                ),
                const SizedBox(height: 10),
                DropdownButtonFormField<TodoStatus>(
                  value: selectedStatus,
                  decoration: const InputDecoration(labelText: "Status"),
                  items: TodoStatus.values
                      .map(
                        (status) => DropdownMenuItem(
                          value: status,
                          child: Text(status.name),
                        ),
                      )
                      .toList(),
                  onChanged: (value) => setState(() => selectedStatus = value!),
                ),
                DropdownButtonFormField<TodoPriority>(
                  value: selectedPriority,
                  decoration: const InputDecoration(labelText: "Priority"),
                  items: TodoPriority.values
                      .map(
                        (priority) => DropdownMenuItem(
                          value: priority,
                          child: Text(priority.name),
                        ),
                      )
                      .toList(),
                  onChanged: (value) =>
                      setState(() => selectedPriority = value!),
                ),
              ],
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text("Cancel"),
              ),
              ElevatedButton(
                onPressed: () {
                  if (titleController.text.isNotEmpty) {
                    ref
                        .read(todoListProvider.notifier)
                        .add(
                          title: titleController.text,
                          status: selectedStatus,
                          priority: selectedPriority,
                        );
                    Navigator.pop(context);
                  }
                },
                child: const Text("Add"),
              ),
            ],
          );
        },
      ),
    );
  }
}
