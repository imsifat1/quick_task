import '../../domain/entities/task.dart';
import '../../domain/repositories/task_repositories.dart';
import '../datasources/task_local_datasource.dart';
import '../models/task_model.dart';

class TaskRepositoryImpl implements TaskRepository {
  final TaskLocalDataSource local;

  TaskRepositoryImpl(this.local);

  @override
  Future<List<Task>> getTasks() async {
    final models = await local.getTasks();
    return models.map((e) => e.toEntity()).toList();
  }

  @override
  Future<void> addTask(Task task) async {
    await local.addTask(TaskModel.fromEntity(task));
  }

  @override
  Future<void> updateTask(Task task) async {
    await local.updateTask(TaskModel.fromEntity(task));
  }

  @override
  Future<void> deleteTask(String id) async {
    await local.deleteTask(id);
  }
}
