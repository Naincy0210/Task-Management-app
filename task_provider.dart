import 'dart:async';
import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import '../models/task.dart';

class TaskProvider extends ChangeNotifier {
  final box = Hive.box<Task>('tasks');

  List<Task> tasks = [];
  List<Task> filtered = [];

  String searchQuery = "";
  String filterStatus = "All";

  bool isLoading = false;

  Timer? _debounce;

  TaskProvider() {
    loadTasks();
  }

  void loadTasks() {
    tasks = box.values.toList();
    applyFilter();
  }

  void applyFilter() {
    filtered = tasks.where((task) {
      final matchesSearch = task.title.toLowerCase().contains(searchQuery.toLowerCase());
      final matchesFilter = filterStatus == "All" || task.status == filterStatus;
      return matchesSearch && matchesFilter;
    }).toList();

    notifyListeners();
  }

  void updateSearch(String query) {
    searchQuery = query;
    _debounce?.cancel();
    _debounce = Timer(Duration(milliseconds: 300), () {
      applyFilter();
    });
  }

  Future<void> addTask(Task task) async {
    isLoading = true;
    notifyListeners();

    await Future.delayed(Duration(seconds: 2));
    await box.add(task);

    isLoading = false;
    loadTasks();
  }

  void deleteTask(int index) {
    box.deleteAt(index);
    loadTasks();
  }

  bool isBlocked(Task task) {
    if (task.blockedBy == null) return false;
    final blocker = box.getAt(task.blockedBy!);
    return blocker?.status != "Done";
  }
}
