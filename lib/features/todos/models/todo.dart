// Todo status
enum TodoStatus { notStarted, inProgress, blocked, completed }

// Todo priority
enum TodoPriority { low, medium, high }

// Todo model
class Todo {
  // Todo fields
  final String id;
  final String userId;
  final String title;
  final bool isCompleted;
  final TodoStatus status;
  final TodoPriority priority;
  final DateTime createdAt;
  final DateTime? dueDate;
  final DateTime? reminderTime;
  final String? description;

  // Todo constructor
  Todo({
    required this.id,
    required this.userId,
    required this.title,
    required this.status,
    required this.priority,
    required this.createdAt,
    this.isCompleted = false,
    this.dueDate,
    this.reminderTime,
    this.description,
  });

  // Copy the Todo object with new values
  Todo copyWith({
    String? id,
    String? userId,
    String? title,
    bool? isCompleted,
    TodoStatus? status,
    TodoPriority? priority,
    DateTime? dueDate,
    DateTime? reminderTime,
    String? description,
  }) {
    return Todo(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      title: title ?? this.title,
      isCompleted: isCompleted ?? this.isCompleted,
      status: status ?? this.status,
      priority: priority ?? this.priority,
      createdAt: createdAt,
      dueDate: dueDate ?? this.dueDate,
      reminderTime: reminderTime ?? this.reminderTime,
      description: description ?? this.description,
    );
  }

  // Convert a Todo object to a map
  Map<String, dynamic> toMap() => {
    'id': id,
    'userId': userId,
    'title': title,
    'isCompleted': isCompleted,
    'status': status.name,
    'priority': priority.name,
    'created_at': createdAt.toIso8601String(),
    'dueDate': dueDate?.toIso8601String(),
    'reminderTime': reminderTime?.toIso8601String(),
    'description': description,
  };

  // Convert a map to a Todo object
  factory Todo.fromMap(Map<String, dynamic> map) => Todo(
    id: map['id'],
    userId: map['userId'] ?? '',
    title: map['title'],
    isCompleted: map['isCompleted'] ?? false,
    status: TodoStatus.values.firstWhere(
      (e) => e.name == map['status'],
      orElse: () => TodoStatus.notStarted,
    ),
    priority: TodoPriority.values.firstWhere(
      (e) => e.name == map['priority'],
      orElse: () => TodoPriority.low,
    ),
    createdAt: DateTime.parse(map['created_at']),
    dueDate: map['dueDate'] != null ? DateTime.parse(map['dueDate']) : null,
    reminderTime: map['reminderTime'] != null
        ? DateTime.parse(map['reminderTime'])
        : null,
    description: map['description'],
  );
}
