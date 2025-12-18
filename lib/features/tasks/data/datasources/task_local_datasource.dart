import 'package:hive/hive.dart';
import '../models/task_model.dart';

class TaskLocalDataSource {
  static const _boxName = 'tasks';

  Future<Box<TaskModel>> _openBox() async {
    if (!Hive.isBoxOpen(_boxName)) {
      return await Hive.openBox<TaskModel>(_boxName);
    }
    return Hive.box<TaskModel>(_boxName);
  }

  Future<List<TaskModel>> getTasks() async {
    final box = await _openBox();
    return box.values.toList();
  }

  Future<void> addTask(TaskModel task) async {
    final box = await _openBox();
    await box.put(task.id, task);
  }

  Future<void> deleteTask(String id) async {
    final box = await _openBox();
    await box.delete(id);
  }

  Future<void> updateTask(TaskModel task) async {
    final box = await _openBox();
    await box.put(task.id, task);
  }
}
