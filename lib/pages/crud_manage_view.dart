import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';

class CRUDManageView extends HookWidget {
  final Map<String, dynamic>? itemToEdit;

  const CRUDManageView({super.key, this.itemToEdit});

  @override
  Widget build(BuildContext context) {
    final isEditMode = itemToEdit != null;

    // হুকের মাধ্যমে টেক্সট কন্ট্রোলার ডিক্লেয়ারেশন (অটো-ডিসপোজ হবে)
    final titleController = useTextEditingController(text: isEditMode ? itemToEdit!['title'] : '');
    final descController = useTextEditingController(text: isEditMode ? itemToEdit!['desc'] : '');

    return Scaffold(
      appBar: AppBar(
        title: Text(isEditMode ? 'Edit Item' : 'Add New Item'),
        backgroundColor: isEditMode ? Colors.blue : Colors.green,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: titleController,
              decoration: const InputDecoration(
                labelText: 'Title',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: descController,
              maxLines: 3,
              decoration: const InputDecoration(
                labelText: 'Description',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: isEditMode ? Colors.blue : Colors.green,
                  foregroundColor: Colors.white,
                ),
                onPressed: () {
                  if (titleController.text.trim().isEmpty || descController.text.trim().isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Fields cannot be empty!')),
                    );
                    return;
                  }

                  // ডাটা ব্যাক-পাস করা (যা লিস্ট পেজে রিসিভ হবে)
                  context.pop({
                    'title': titleController.text.trim(),
                    'desc': descController.text.trim(),
                  });
                },
                child: Text(isEditMode ? 'Save Changes' : 'Submit Item'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}