import 'package:flutter/material.dart';
import '../models/task.dart';
import '../services/storage_service.dart';

class TaskProvider extends ChangeNotifier {
  final StorageService _storageService = StorageService();
  List<Task> _tasks = [];

  List<Task> get tasks => _tasks;

  TaskProvider() {
    _loadTasks();
  }

  Future<void> _loadTasks() async {
    _tasks = await _storageService.loadTasks();
    notifyListeners();
  }

  Future<void> _saveTasks() async {
    await _storageService.saveTasks(_tasks);
  }

  void addTask(String title) {
    if (title.trim().isEmpty) return;

    _tasks.add(Task(
      id: DateTime.now().toString(),
      title: title,
    ));
    _saveTasks();
    notifyListeners();
  }

  void toggleTaskStatus(int index) {
    _tasks[index].isCompleted = !_tasks[index].isCompleted;
    _saveTasks();
    notifyListeners();
  }

  void deleteTask(int index) {
    _tasks.removeAt(index);
    _saveTasks();
    notifyListeners();
  }
}
