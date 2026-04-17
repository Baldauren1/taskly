import 'dart:math';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/task.dart';
import '../repositories/task_repository.dart';

final taskRepositoryProvider = Provider<TaskRepository>((ref) => TaskRepository());

final taskListProvider = AsyncNotifierProvider<TaskListNotifier, List<Task>>(
  TaskListNotifier.new,
);

class TaskListNotifier extends AsyncNotifier<List<Task>> {
  @override
  Future<List<Task>> build() async {
    return _fetchTasks();
  }

  Future<List<Task>> _fetchTasks() async {
    final tasks = await ref.read(taskRepositoryProvider).fetchTasks();

    // Назначаем случайный приоритет каждой задаче (требование ТЗ)
    final random = Random();
    return tasks.map((task) {
      final randomPriority = Priority.values[random.nextInt(Priority.values.length)];
      return Task(
        id: task.id,
        title: task.title,
        completed: task.completed,
        priority: randomPriority,
      );
    }).toList();
  }

  Future<void> loadTasks() async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() => _fetchTasks());
  }

  void addTask(String title, Priority priority) {
    if (state.hasValue) {
      final newTask = Task(
        id: DateTime.now().millisecondsSinceEpoch,
        title: title,
        completed: false,
        priority: priority,
      );
      state = AsyncValue.data([newTask, ...state.value!]);
    }
  }

  void toggleTask(int id) {
    if (state.hasValue) {
      state = AsyncValue.data(
        state.value!.map((task) {
          if (task.id == id) {
            return task.copyWith(completed: !task.completed);
          }
          return task;
        }).toList(),
      );
    }
  }

  void deleteTask(int id) {
    if (state.hasValue) {
      state = AsyncValue.data(
        state.value!.where((task) => task.id != id).toList(),
      );
    }
  }
}