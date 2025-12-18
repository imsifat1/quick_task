class Task {
  final String id;
  final String title;
  final String? description;
  final DateTime createdAt;
  final DateTime? reminderAt;
  final bool isCompleted;

  const Task({
    required this.id,
    required this.title,
    this.description,
    required this.createdAt,
    this.reminderAt,
    required this.isCompleted,
  });

  Task copyWith({
    String? title,
    String? description,
    DateTime? reminderAt,
    bool? isCompleted,
  }) {
    return Task(
      id: id,
      title: title ?? this.title,
      description: description ?? this.description,
      createdAt: createdAt,
      reminderAt: reminderAt ?? this.reminderAt,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }
}
