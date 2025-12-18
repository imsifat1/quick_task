import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../data/datasources/task_local_datasource.dart';
import '../../data/repositories/task_repositories_impl.dart';
import '../bloc/task_bloc.dart';

class TaskListScreen extends StatelessWidget {
  const TaskListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => TaskBloc(
        TaskRepositoryImpl(TaskLocalDataSource()),
      )..add(LoadTasks()),
      child: Scaffold(
        appBar: AppBar(title: const Text('Tasks')),
        body: BlocBuilder<TaskBloc, TaskState>(
          builder: (context, state) {
            if (state is TaskLoading) {
              return const Center(child: CircularProgressIndicator());
            }

            if (state is TaskLoaded) {
              if (state.tasks.isEmpty) {
                return const Center(child: Text('No tasks yet'));
              }

              return ListView.builder(
                itemCount: state.tasks.length,
                itemBuilder: (_, i) {
                  final task = state.tasks[i];
                  return ListTile(
                    title: Text(task.title),
                    onTap: () {
                      context.go('/tasks/edit', extra: task);
                    },
                    leading: Checkbox(
                      value: task.isCompleted,
                      onChanged: (_) {
                        context
                            .read<TaskBloc>()
                            .add(ToggleTaskStatus(task));
                      },
                    ),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete),
                      onPressed: () {
                        context
                            .read<TaskBloc>()
                            .add(DeleteTask(task.id));
                      },
                    ),
                  );
                },
              );
            }

            return const SizedBox();
          },
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            context.go('/tasks/create');
          },
          child: const Icon(Icons.add),
        ),
      ),
    );
  }
}
