import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:todoapp/core/constants/app_colors.dart';
import 'package:todoapp/features/todos/models/todo.dart';
import 'package:todoapp/features/todos/widgets/todo_card.dart';

class TodoListView extends StatelessWidget {
  final AsyncValue<List<Todo>> todoList;
  final WidgetRef ref;

  const TodoListView({required this.todoList, required this.ref, super.key});

  @override
  Widget build(BuildContext context) {
    return todoList.when(
      data: (todos) => todos.isEmpty
          ? const Center(
              child: Text(
                "No todos yet.",
                style: TextStyle(fontSize: 18, color: AppColors.backgroundDark),
              ),
            )
          : ListView.builder(
              itemCount: todos.length,
              itemBuilder: (context, index) {
                final todo = todos[index];
                return TodoCard(todo: todo, ref: ref);
              },
            ),
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (err, _) => Center(child: Text("Error: $err")),
    );
  }
}
