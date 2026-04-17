import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/task.dart';

class TaskRepository {
  static const String _url = 'https://jsonplaceholder.typicode.com/todos';

  Future<List<Task>> fetchTasks() async {
    final response = await http.get(Uri.parse(_url));

    if (response.statusCode != 200) {
      throw Exception('Failed to load tasks');
    }

    final List<dynamic> data = json.decode(response.body);
    // Берём первые 15 задач
    final tasks = data.take(15).map((json) {
      final randomPriority = Priority.values[DateTime.now().millisecond % 3];
      return Task(
        id: json['id'],
        title: json['title'],
        completed: json['completed'],
        priority: randomPriority,
      );
    }).toList();

    return tasks;
  }
}