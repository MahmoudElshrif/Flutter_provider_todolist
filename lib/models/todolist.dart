import 'package:todolist/models/Task.dart';

class Todolist {
  String name;
  final List<Task> tasks = [];
  Todolist(this.name) {
    tasks.add(Task("task1"));
    tasks.add(Task("task2"));
    tasks.add(Task("task3"));
  }
}
