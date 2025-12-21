import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/notifications/notification_service.dart';
import '../../domain/entities/task.dart';
import '../../domain/repositories/task_repositories.dart';

part 'task_event.dart';
part 'task_state.dart';

class TaskBloc extends Bloc<TaskEvent, TaskState> {
  final TaskRepository repository;

  TaskBloc(this.repository) : super(TaskLoading()) {
    on<LoadTasks>(_onLoad);
    on<AddTask>(_onAdd);
    on<UpdateTask>(_onUpdate);
    on<DeleteTask>(_onDelete);
    on<ToggleTaskStatus>(_onToggle);
  }

  Future<void> _onLoad(LoadTasks event, Emitter<TaskState> emit) async {
    try {
      final tasks = await repository.getTasks();
      emit(TaskLoaded(tasks));
    } catch (e) {
      emit(TaskError('Failed to load tasks'));
    }
  }

  Future<void> _onAdd(AddTask event, Emitter<TaskState> emit) async {
    await repository.addTask(event.task);

    if (event.task.reminderAt != null) {
      await NotificationService().scheduleTaskReminder(
        id: event.task.id.hashCode,
        title: event.task.title,
        body: event.task.description ?? 'Task reminder',
        scheduledAt: event.task.reminderAt!,
      );
    }

    add(LoadTasks());
  }


  Future<void> _onUpdate(UpdateTask event, Emitter<TaskState> emit) async {
    await repository.updateTask(event.task);

    if (event.task.reminderAt != null) {
      await NotificationService().scheduleTaskReminder(
        id: event.task.id.hashCode,
        title: event.task.title,
        body: event.task.description ?? 'Task reminder',
        scheduledAt: event.task.reminderAt!,
      );
    }

    add(LoadTasks());
  }


  Future<void> _onDelete(DeleteTask event, Emitter<TaskState> emit) async {
    await repository.deleteTask(event.id);

    await NotificationService().cancel(event.id.hashCode);

    add(LoadTasks());
  }


  Future<void> _onToggle(
      ToggleTaskStatus event, Emitter<TaskState> emit) async {
    final updated = event.task.copyWith(
      isCompleted: !event.task.isCompleted,
    );
    await repository.updateTask(updated);
    add(LoadTasks());
  }
}
