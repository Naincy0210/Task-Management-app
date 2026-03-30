import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:provider/provider.dart';
import '../models/task.dart';
import '../providers/task_provider.dart';

class AddEditScreen extends StatefulWidget {
  @override
  _AddEditScreenState createState() => _AddEditScreenState();
}

class _AddEditScreenState extends State<AddEditScreen> {
  final titleController = TextEditingController();
  final descController = TextEditingController();
  String status = "To-Do";

  @override
  void initState() {
    final draft = Hive.box('draft');
    titleController.text = draft.get('title') ?? "";
    descController.text = draft.get('desc') ?? "";
    super.initState();
  }

  void saveDraft() {
    final draft = Hive.box('draft');
    draft.put('title', titleController.text);
    draft.put('desc', descController.text);
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<TaskProvider>(context);

    return Scaffold(
      appBar: AppBar(title: Text("Add Task")),
      body: Column(
        children: [
          TextField(
            controller: titleController,
            onChanged: (_) => saveDraft(),
            decoration: InputDecoration(labelText: "Title"),
          ),
          TextField(
            controller: descController,
            onChanged: (_) => saveDraft(),
            decoration: InputDecoration(labelText: "Description"),
          ),
          DropdownButton<String>(
            value: status,
            items: ["To-Do", "In Progress", "Done"]
                .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                .toList(),
            onChanged: (val) => setState(() => status = val!),
          ),
          ElevatedButton(
            onPressed: provider.isLoading
                ? null
                : () async {
                    await provider.addTask(Task(
                      title: titleController.text,
                      description: descController.text,
                      dueDate: DateTime.now(),
                      status: status,
                    ));

                    Hive.box('draft').clear();
                    Navigator.pop(context);
                  },
            child: provider.isLoading
                ? CircularProgressIndicator()
                : Text("Save"),
          )
        ],
      ),
    );
  }
}
