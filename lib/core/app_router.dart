// app_router.dart
import 'package:flutter/material.dart';
import 'package:flutter_signals_demo/pages/home_page.dart';
import 'package:flutter_signals_demo/pages/user_view.dart';
import 'package:go_router/go_router.dart';

import '../pages/crud_list_view.dart';
import '../pages/crud_manage_view.dart';
// আপনার পেজগুলোর সঠিক পাথ (path) ইম্পোর্ট করুন

class AppRouter {
  // ১. প্রাইভেট কনস্ট্রাক্টর যাতে কেউ এটার অবজেক্ট তৈরি করতে না পারে
  AppRouter._();

  // ২. GoRouter কনফিগারেশন
  static final GoRouter router = GoRouter(
    initialLocation: '/', // অ্যাপ ওপেন হলে প্রথমে কোন পেজ দেখাবে
    debugLogDiagnostics:
        true, // কনসোলে রাউটিং ট্র্যাকিং দেখার জন্য (ডেভেলপমেন্টে হেল্পফুল)
    routes: [
      // ---- হোম পেজ রাউট ----
      GoRoute(path: '/', name: 'home', builder: (context, state) => HomePage()),

      // ---- ইউজার লিস্ট পেজ রাউট ----
      GoRoute(
        path: '/users',
        name: 'users',
        builder: (context, state) => UserListView(),
      ),
      GoRoute(
        path: '/list',
        name: 'list',
        builder: (context, state) => const CRUDListView(),
      ),
      GoRoute(
        path: '/manage',
        name: 'manage',
        builder: (context, state) {
          // এডিট করার সময় আমরা এক্সিস্টিং ডাটা ম্যাপ (Map) হিসেবে পাস করব
          final extra = state.extra as Map<String, dynamic>?;
          return CRUDManageView(itemToEdit: extra);
        },
      ),
    ],
    // কোনো ভুল রাউটে গেলে বা পেজ না পাওয়া গেলে এই এরর স্ক্রিন দেখাবে
    errorBuilder: (context, state) =>
        const Scaffold(body: Center(child: Text('Page not found!'))),
  );
}
