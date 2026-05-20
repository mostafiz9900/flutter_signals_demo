import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import 'package:signals_flutter/signals_flutter.dart';
import '../controllers/rud_controller.dart';

class CRUDListView extends HookWidget {
  const CRUDListView({super.key});

  @override
  Widget build(BuildContext context) {
    // হুক ব্যবহার করে গ্লোবাল ছাড়া কন্ট্রোলার ইনস্ট্যান্স তৈরি (Best Practice)
    final controller = useMemoized(() => CRUDController());

    return Scaffold(
      appBar: AppBar(
        title: const Text('Signals CRUD Example'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Watch((context) {
        final list = controller.items.value;

        if (list.isEmpty) {
          return const Center(child: Text('No items found! Add some.'));
        }

        return ListView.builder(
          itemCount: list.length,
          itemBuilder: (context, index) {
            final item = list[index];
            return Card(
              margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: ListTile(
                title: Text(
                  item['title'],
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Text(item['desc']),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // EDIT BUTTON
                    IconButton(
                      icon: const Icon(Icons.edit, color: Colors.blue),
                      onPressed: () async {
                        // এডিট স্ক্রিনে ডাটা পাঠানো এবং ফেরত আসার পর আপডেট নেওয়া
                        final result = await context.pushNamed(
                          'manage',
                          extra: item,
                        );
                        if (result != null && result is Map<String, dynamic>) {
                          controller.updateItem(
                            item['id'],
                            result['title'],
                            result['desc'],
                          );
                        }
                      },
                    ),
                    // DELETE BUTTON
                    IconButton(
                      icon: const Icon(Icons.delete, color: Colors.red),
                      onPressed: () => controller.deleteItem(item['id']),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      }),
      floatingActionButton: FloatingActionButton(
        heroTag: 'fab_crud_add', // ইউনিক হিরো ট্যাগ যাতে আগের এররটি না আসে
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
        onPressed: () async {
          // নতুন আইটেম ক্রিয়েট স্ক্রিনে যাওয়া
          final result = await context.pushNamed('manage');
          if (result != null && result is Map<String, dynamic>) {
            controller.createItem(result['title'], result['desc']);
          }
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
