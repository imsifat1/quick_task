import 'package:hive/hive.dart';
import '../../domain/entities/task.dart';

part 'task_model.g.dart';

@HiveType(typeId: 0)
class TaskModel extends HiveObject {
  @HiveField(0)
  String id;

  @HiveField(1)
  String title;

  @HiveField(2)
  String? description;

  @HiveField(3)
  DateTime createdAt;

  @HiveField(4)
  DateTime? reminderAt;

  @HiveField(5)
  bool isCompleted;

  TaskModel({
    required this.id,
    required this.title,
    this.description,
    required this.createdAt,
    this.reminderAt,
    required this.isCompleted,
  });

  factory TaskModel.fromEntity(Task task) {
    return TaskModel(
      id: task.id,
      title: task.title,
      description: task.description,
      createdAt: task.createdAt,
      reminderAt: task.reminderAt,
      isCompleted: task.isCompleted,
    );
  }

  Task toEntity() {
    return Task(
      id: id,
      title: title,
      description: description,
      createdAt: createdAt,
      reminderAt: reminderAt,
      isCompleted: isCompleted,
    );
  }
}
