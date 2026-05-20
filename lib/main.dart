import 'package:flutter/material.dart';

import 'core/app_router.dart';
import 'core/di.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized(); // ফ্লাটার বাইনডিং ইনিশিয়ালাইজ করা
  setupDependency();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
      routerConfig: AppRouter.router,
    );
  }
}
