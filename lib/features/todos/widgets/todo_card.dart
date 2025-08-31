import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:todoapp/features/todos/models/todo.dart';
import 'package:todoapp/core/providers/todo_provider.dart';

class TodoCard extends StatelessWidget {
  final Todo todo;
  final WidgetRef ref;

  const TodoCard({required this.todo, required this.ref, super.key});

  @override
  Widget build(BuildContext context) {
    final dateFormat = DateFormat('dd MMM yyyy • hh:mm a');

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      child: ListTile(
        leading: Checkbox(
          value: todo.isCompleted,
          onChanged: (_) => ref.read(todoListProvider.notifier).toggle(todo),
        ),
        title: Text(
          todo.title,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            decoration: todo.isCompleted
                ? TextDecoration.lineThrough
                : TextDecoration.none,
          ),
        ),
        trailing: IconButton(
          icon: const Icon(Icons.delete, color: Colors.red),
          onPressed: () => ref.read(todoListProvider.notifier).delete(todo.id),
        ),
        onTap: () {
          showDialog(
            context: context,
            builder: (context) {
              return AlertDialog(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                title: Text(todo.title),
                content: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Row(
                        children: [
                          Chip(
                            label: Text("Status: ${todo.status.name}"),
                            backgroundColor: Colors.blue.shade50,
                          ),
                          const SizedBox(width: 8),
                          Chip(
                            label: Text("Priority: ${todo.priority.name}"),
                            backgroundColor: Colors.orange.shade50,
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),

                      Row(
                        children: [
                          const Icon(
                            Icons.check_circle_outline,
                            size: 18,
                            color: Colors.green,
                          ),
                          const SizedBox(width: 6),
                          Text("Completed: ${todo.isCompleted}"),
                        ],
                      ),
                      const SizedBox(height: 8),

                      Row(
                        children: [
                          const Icon(
                            Icons.calendar_today,
                            size: 18,
                            color: Colors.blueGrey,
                          ),
                          const SizedBox(width: 6),
                          Text("Created: ${dateFormat.format(todo.createdAt)}"),
                        ],
                      ),

                      if (todo.dueDate != null) ...[
                        const SizedBox(height: 6),
                        Row(
                          children: [
                            const Icon(
                              Icons.event,
                              size: 18,
                              color: Colors.redAccent,
                            ),
                            const SizedBox(width: 6),
                            Text("Due: ${dateFormat.format(todo.dueDate!)}"),
                          ],
                        ),
                      ],

                      if (todo.reminderTime != null) ...[
                        const SizedBox(height: 6),
                        Row(
                          children: [
                            const Icon(
                              Icons.alarm,
                              size: 18,
                              color: Colors.teal,
                            ),
                            const SizedBox(width: 6),
                            Text(
                              "Reminder: ${dateFormat.format(todo.reminderTime!)}",
                            ),
                          ],
                        ),
                      ],

                      if (todo.description != null &&
                          todo.description!.isNotEmpty) ...[
                        const SizedBox(height: 12),
                        Text(
                          "Description:",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.grey[800],
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(todo.description!),
                      ],
                    ],
                  ),
                ),
                actions: [
                  TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text("Close"),
                  ),
                ],
              );
            },
          );
        },
      ),
    );
  }
}
