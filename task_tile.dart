import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/task.dart';
import '../providers/task_provider.dart';

class TaskTile extends StatelessWidget {
  final Task task;
  final int index;

  TaskTile({required this.task, required this.index});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<TaskProvider>(context);
    final blocked = provider.isBlocked(task);

    return Card(
      color: blocked ? Colors.grey[300] : Colors.white,
      child: ListTile(
        title: Text(task.title),
        subtitle: Text(task.status),
        trailing: IconButton(
          icon: Icon(Icons.delete),
          onPressed: () => provider.deleteTask(index),
        ),
      ),
    );
  }
}
