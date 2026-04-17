import 'package:flutter/material.dart';

enum Priority { low, medium, high }

class Task {
  final int id;
  final String title;
  final bool completed;
  final Priority priority;

  Task({
    required this.id,
    required this.title,
    required this.completed,
    required this.priority,
  });

  Task copyWith({bool? completed}) {
    return Task(
      id: id,
      title: title,
      completed: completed ?? this.completed,
      priority: priority,
    );
  }

  Color get priorityColor {
    switch (priority) {
      case Priority.low:
        return Colors.green;
      case Priority.medium:
        return Colors.orange;
      case Priority.high:
        return Colors.red;
    }
  }
}