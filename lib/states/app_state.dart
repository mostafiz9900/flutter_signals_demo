

// ✅ CORRECT: Reactive State Class

import 'package:flutter/foundation.dart';

@immutable
class AppState {
  final int counter;
  final bool isLoading;
  
  const AppState({
    required this.counter,
    required this.isLoading,
  });
  
  AppState copyWith({
    int? counter,
    bool? isLoading,
  }) {
    return AppState(
      counter: counter ?? this.counter,
      isLoading: isLoading ?? this.isLoading,
    );
  }
}