import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:todoapp/core/constants/app_metadata.dart';
import 'package:todoapp/core/providers/theme_provider.dart';
import 'package:todoapp/core/providers/todo_provider.dart';
import 'package:todoapp/features/todos/models/todo.dart';

class TodoScreen extends ConsumerWidget {
  const TodoScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final todoList = ref.watch(todoListProvider);
    final themeMode = ref.watch(themeModeProvider);

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: const Text(AppMetadata.appName),
        actions: [
          //  theme toggle button
          IconButton(
            icon: themeMode == ThemeMode.dark
                ? const Icon(Icons.wb_sunny_rounded)
                : const Icon(Icons.dark_mode_rounded),
            onPressed: () {
              // Toggle theme logic
              ref.read(themeModeProvider.notifier).toggle();
            },
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddTodoDialog(context, ref),
        child: const Icon(Icons.add),
      ),
      body: Padding(
        padding: const EdgeInsets.fromLTRB(0, 10, 0, 0),
        child: todoList.when(
          data: (todos) => todos.isEmpty
              ? const Center(child: Text("No todos yet."))
              : ListView.builder(
                  itemCount: todos.length,
                  itemBuilder: (context, index) {
                    final todo = todos[index];
                    return Card(
                      margin: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      child: ListTile(
                        leading: Checkbox(
                          value: todo.isCompleted,
                          onChanged: (_) =>
                              ref.read(todoListProvider.notifier).toggle(todo),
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
                        subtitle: Text(
                          "Status: ${todo.status.name} | Priority: ${todo.priority.name}",
                        ),
                        trailing: IconButton(
                          icon: const Icon(Icons.delete, color: Colors.red),
                          onPressed: () => ref
                              .read(todoListProvider.notifier)
                              .delete(todo.id),
                        ),
                      ),
                    );
                  },
                ),
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (err, _) => Center(child: Text("Error: $err")),
        ),
      ),
    );
  }

  void _showAddTodoDialog(BuildContext context, WidgetRef ref) {
    final titleController = TextEditingController();
    final descController = TextEditingController();
    TodoStatus selectedStatus = TodoStatus.notStarted;
    TodoPriority selectedPriority = TodoPriority.low;
    DateTime? selectedDueDate;
    DateTime? selectedReminder;

    showDialog(
      context: context,
      builder: (_) => StatefulBuilder(
        builder: (context, setState) {
          return AlertDialog(
            title: const Text("Add Todo"),
            content: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Title
                  TextField(
                    controller: titleController,
                    decoration: const InputDecoration(labelText: "Title"),
                  ),

                  // Description
                  TextField(
                    controller: descController,
                    decoration: const InputDecoration(labelText: "Description"),
                    maxLines: 2,
                  ),
                  const SizedBox(height: 10),

                  // Status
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
                    onChanged: (value) =>
                        setState(() => selectedStatus = value!),
                  ),

                  // Priority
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

                  const SizedBox(height: 10),

                  // Due Date Picker
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          selectedDueDate == null
                              ? "No due date"
                              : "Due: ${DateFormat('dd MMM yyyy').format(selectedDueDate!)}",
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.calendar_today),
                        onPressed: () async {
                          final picked = await showDatePicker(
                            context: context,
                            initialDate: DateTime.now(),
                            firstDate: DateTime.now(),
                            lastDate: DateTime(2100),
                          );
                          if (picked != null) {
                            setState(() => selectedDueDate = picked);
                          }
                        },
                      ),
                    ],
                  ),

                  // Reminder Time Picker
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          selectedReminder == null
                              ? "No reminder"
                              : "Reminder: ${DateFormat('dd MMM yyyy • hh:mm a').format(selectedReminder!)}",
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.alarm),
                        onPressed: () async {
                          final pickedDate = await showDatePicker(
                            context: context,
                            initialDate: DateTime.now(),
                            firstDate: DateTime.now(),
                            lastDate: DateTime(2100),
                          );
                          if (pickedDate != null) {
                            final pickedTime = await showTimePicker(
                              context: context,
                              initialTime: TimeOfDay.now(),
                            );
                            if (pickedTime != null) {
                              final reminderDateTime = DateTime(
                                pickedDate.year,
                                pickedDate.month,
                                pickedDate.day,
                                pickedTime.hour,
                                pickedTime.minute,
                              );
                              setState(
                                () => selectedReminder = reminderDateTime,
                              );
                            }
                          }
                        },
                      ),
                    ],
                  ),
                ],
              ),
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
                          description: descController.text.isEmpty
                              ? null
                              : descController.text,
                          status: selectedStatus,
                          priority: selectedPriority,
                          dueDate: selectedDueDate,
                          reminderTime: selectedReminder,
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
