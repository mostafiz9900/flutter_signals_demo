// user_view.dart
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:signals_flutter/signals_flutter.dart';
import '../controllers/user_controller.dart';

// user_view.dart
final UserController _controller = UserController();

class UserListView extends HookWidget {
  const UserListView({super.key});

  @override
  Widget build(BuildContext context) {
    // final _controller = useDisposable(() => UserController());
    return Scaffold(
      appBar: AppBar(
        title: const Text('User Posts (Signals + Dio)'),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _controller.reloadUsers,
          ),
        ],
      ),
      body: Watch((context) {
        // ১. প্রথমে সিগন্যালের বর্তমান স্টেটটি একটি ভ্যারিয়েবলে নিন
        final state = _controller.usersSignal.value;
        // ২. Dart-এর switch স্টেটমেন্ট দিয়ে ৩টি অবস্থা (Loading, Error, Data) হ্যান্ডেল করুন
        return switch (state) {
          // ক. যখন ডাটা লোড হচ্ছে
          AsyncLoading() => const Center(
            child: CircularProgressIndicator(color: Colors.teal),
          ),
          // খ. যদি কোনো এরর বা ভুল হয়
          AsyncError(:final error) => Center(
            child: Text(
              'Something went wrong: $error',
              style: const TextStyle(color: Colors.red, fontSize: 16),
            ),
          ),
          // গ. ডাটা সফলভাবে চলে আসলে (এখানে value-ই হলো আপনার posts এর লিস্ট)
          AsyncData(:final value) => ListView.builder(
            itemCount: value.length,
            itemBuilder: (context, index) {
              final post = value[index];
              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: Colors.teal.shade100,
                    child: Text('${post['id']}'),
                  ),
                  title: Text(
                    post['title'] ?? '',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text(
                    post['body'] ?? '',
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              );
            },
          ),
        };
      }),
    );
  }
}
