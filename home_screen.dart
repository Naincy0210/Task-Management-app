import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/task_provider.dart';
import 'add_edit_screen.dart';
import '../widgets/task_tile.dart';

class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<TaskProvider>(context);

    return Scaffold(
      appBar: AppBar(title: Text("Task Manager")),
      body: Column(
        children: [
          TextField(
            onChanged: provider.updateSearch,
            decoration: InputDecoration(
              hintText: "Search tasks...",
              prefixIcon: Icon(Icons.search),
            ),
          ),
          DropdownButton<String>(
            value: provider.filterStatus,
            items: ["All", "To-Do", "In Progress", "Done"]
                .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                .toList(),
            onChanged: (val) {
              provider.filterStatus = val!;
              provider.applyFilter();
            },
          ),
          Expanded(
            child: ListView.builder(
              itemCount: provider.filtered.length,
              itemBuilder: (context, index) {
                return TaskTile(task: provider.filtered[index], index: index);
              },
            ),
          )
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => AddEditScreen()),
        ),
        child: Icon(Icons.add),
      ),
    );
  }
}
