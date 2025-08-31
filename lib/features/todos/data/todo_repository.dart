import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:todoapp/features/todos/models/todo.dart';

// Todo repository
class TodoRepository {
  // Supabase client
  final supabase = Supabase.instance.client;

  // Fetch todos for a specific user
  Future<List<Todo>> fetchTodos(String userId) async {
    final response = await supabase
        .from('todos')
        .select()
        .eq('userId', userId)
        .order('created_at', ascending: false);

    return (response as List<dynamic>).map((e) => Todo.fromMap(e)).toList();
  }

  // Add a new todo for a specific user
  Future<void> addTodo(Todo todo) async {
    await supabase.from('todos').insert(todo.toMap());
  }

  // Update an existing todo for a specific user
  Future<void> updateTodo(Todo todo) async {
    await supabase.from('todos').update(todo.toMap()).eq('id', todo.id);
  }

  // Delete a todo for a specific user
  Future<void> deleteTodo(String id) async {
    await supabase.from('todos').delete().eq('id', id);
  }
}
