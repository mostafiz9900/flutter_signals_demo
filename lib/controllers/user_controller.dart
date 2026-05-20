// user_controller.dart
import 'dart:async';

import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:signals_flutter/signals_flutter.dart';

class UserController implements Disposable {
  final Dio _dio = Dio();

  // futureSignal অটোমেটিক লোডিং, সাকসেস এবং এরর স্টেট ট্র্যাকিং করে
  late final usersSignal = futureSignal<List<dynamic>>(() => fetchUsers());

  // API থেকে ডেটা নিয়ে আসার মেথড
  Future<List<dynamic>> fetchUsers() async {
    // আপনার দেওয়া লিঙ্কটি মূলত পোস্টের (posts), তাই আমরা সেখান থেকেই ডেটা নিচ্ছি
    final response = await _dio.get(
      'https://jsonplaceholder.typicode.com/posts',
    );

    if (response.statusCode == 200) {
      return response.data as List<dynamic>;
    } else {
      throw Exception('Failed to load data');
    }
  }

  // রিফ্রেশ বা রি-লোডের জন্য মেথড
  void reloadUsers() {
    usersSignal.refresh();
  }

  @override
  FutureOr<dynamic> onDispose() {
    print("Controller cleanly disposed from memory!");
    usersSignal.dispose();
  }
}
