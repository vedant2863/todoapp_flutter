import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:todoapp/features/todos/data/todo_repository.dart';
import 'package:todoapp/features/todos/models/todo.dart';
import 'package:uuid/uuid.dart';
import '../../core/providers/auth_provider.dart';

// Initialize UUID
final uuid = Uuid();

// Initialize TodoRepository
final todoRepositoryProvider = Provider((ref) => TodoRepository());

// Initialize TodoList
final todoListProvider =
    StateNotifierProvider<TodoNotifier, AsyncValue<List<Todo>>>((ref) {
      final repository = ref.read(todoRepositoryProvider);
      final user = ref.watch(authProvider);
      return TodoNotifier(repository, user?.id);
    });

// Initialize TodoNotifier
class TodoNotifier extends StateNotifier<AsyncValue<List<Todo>>> {
  // The repository to interact with data source
  final TodoRepository repository;
  final String? userId;

  // Initialize TodoNotifier
  TodoNotifier(this.repository, this.userId)
    : super(const AsyncValue.loading()) {
    if (userId != null) {
      loadTodos();
    } else {
      state = const AsyncValue.data([]);
    }
  }
  // get todos
  Future<void> loadTodos() async {
    try {
      final todos = await repository.fetchTodos(userId!);
      state = AsyncValue.data(todos);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  // Add a new todo
  Future<void> add({
    required String title,
    String? description,
    required TodoStatus status,
    required TodoPriority priority,
    DateTime? dueDate,
    DateTime? reminderTime,
  }) async {
    if (userId == null) return;

    final newTodo = Todo(
      id: uuid.v4(),
      userId: userId!,
      title: title,
      description: description,
      isCompleted: false,
      status: status,
      priority: priority,
      createdAt: DateTime.now(),
      dueDate: dueDate,
      reminderTime: reminderTime,
    );

    await repository.addTodo(newTodo);
    loadTodos();
  }

  // Toggle the completion status of a todo
  Future<void> toggle(Todo todo) async {
    final updated = todo.copyWith(isCompleted: !todo.isCompleted);
    await repository.updateTodo(updated);
    loadTodos();
  }

  // Delete a todo
  Future<void> delete(String id) async {
    await repository.deleteTodo(id);
    loadTodos();
  }
}
