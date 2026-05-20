// main.dart অথবা di.dart
import 'package:get_it/get_it.dart';

import '../controllers/form_controller.dart';

final locator = GetIt.instance;

void setupDependency() {
  // factory দিলে প্রতিবার নতুন অবজেক্ট তৈরি হবে, আর lazySingleton দিলে মেমোরিতে স্টেট ধরে রাখবে
  locator.registerLazySingleton<MyFormController>(() => MyFormController());
}

