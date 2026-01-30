import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:uuid/uuid.dart';

import '../models/task_model.dart';
import '../models/category_model.dart';
import 'add_category_dialog.dart';

class AddTaskDialog extends StatefulWidget {
  const AddTaskDialog({super.key});

  @override
  State<AddTaskDialog> createState() => _AddTaskDialogState();
}

class _AddTaskDialogState extends State<AddTaskDialog> {
  final _titleController = TextEditingController();
  final _descController = TextEditingController();
  final _uuid = const Uuid();

  Category? selectedCategory;

  @override
  Widget build(BuildContext context) {
    final categoryBox = Hive.box<Category>('categories');

    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'Add Task',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),

            TextField(
              controller: _titleController,
              decoration: const InputDecoration(labelText: 'Title'),
            ),
            const SizedBox(height: 12),

            TextField(
              controller: _descController,
              decoration: const InputDecoration(labelText: 'Description'),
            ),
            const SizedBox(height: 16),

            /// ✅ DROPDOWN WITH ADD INSIDE
            DropdownButtonFormField<dynamic>(
              initialValue: selectedCategory,
              hint: const Text('No Category'),
              items: [
                ...categoryBox.values.map(
                  (cat) => DropdownMenuItem<Category>(
                    value: cat,
                    child: Row(
                      children: [
                        CircleAvatar(
                          radius: 5,
                          backgroundColor: Color(cat.colorValue),
                        ),
                        const SizedBox(width: 8),
                        Text(cat.name),
                      ],
                    ),
                  ),
                ),
                const DropdownMenuItem(
                  value: 'add_new',
                  child: Row(
                    children: [
                      Icon(Icons.add, size: 18),
                      SizedBox(width: 6),
                      Text('Add New Category'),
                    ],
                  ),
                ),
              ],
              onChanged: (value) async {
                if (value == 'add_new') {
                  await showDialog(
                    context: context,
                    builder: (_) => const AddCategoryDialog(),
                  );
                  setState(() {}); // refresh dropdown
                } else {
                  setState(() {
                    selectedCategory = value as Category?;
                  });
                }
              },
            ),

            const SizedBox(height: 20),

            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Cancel'),
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                  onPressed: () {
                    final title = _titleController.text.trim();
                    if (title.isEmpty) return;

                    Hive.box<Task>('tasks').add(
                      Task(
                        id: _uuid.v4(), // ✅ FIX
                        title: title,
                        description: _descController.text,
                        createdAt: DateTime.now(),
                        isCompleted: false,
                        categoryId: selectedCategory?.id ?? '', // ✅ FIX
                      ),
                    );

                    Navigator.pop(context);
                  },
                  child: const Text('Add'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
