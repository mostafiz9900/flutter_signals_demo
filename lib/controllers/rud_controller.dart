// crud_controller.dart
import 'package:signals_flutter/signals_flutter.dart';

class CRUDController {
  // ১. মূল ডাটা লিস্ট সিগন্যাল
  final items = signal<List<Map<String, dynamic>>>([
    {'id': '1', 'title': 'Learn Flutter Signals', 'desc': 'Understand the reactive state'},
    {'id': '2', 'title': 'Master GoRouter', 'desc': 'Declarative routing in Flutter'},
  ]);

  // লোডিং স্টেট ট্র্যাক করার সিগন্যাল
  final isLoading = signal<bool>(false);

  // ২. CREATE (নতুন আইটেম যোগ করা)
  Future<void> createItem(String title, String desc) async {
    isLoading.value = true;
    await Future.delayed(const Duration(milliseconds: 500)); // Fake Network Delay

    final newItem = {
      'id': DateTime.now().millisecondsSinceEpoch.toString(),
      'title': title,
      'desc': desc,
    };

    // ইমিউটেবল উপায়ে লিস্ট আপডেট করার বেস্ট প্র্যাকটিস
    items.value = [...items.value, newItem];
    isLoading.value = false;
  }

  // ৩. UPDATE (বিদ্যমান আইটেম এডিট করা)
  Future<void> updateItem(String id, String newTitle, String newDesc) async {
    isLoading.value = true;
    await Future.delayed(const Duration(milliseconds: 500));

    items.value = items.value.map((item) {
      if (item['id'] == id) {
        return {'id': id, 'title': newTitle, 'desc': newDesc};
      }
      return item;
    }).toList();

    isLoading.value = false;
  }

  // ৪. DELETE (আইটেম মুছে ফেলা)
  Future<void> deleteItem(String id) async {
    // ব্যাচ আপডেট বা সরাসরি ফিল্টার করা
    items.value = items.value.where((item) => item['id'] != id).toList();
  }
}