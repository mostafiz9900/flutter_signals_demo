// Controller with Signal State
import 'package:signals_hooks/signals_hooks.dart';

import '../states/app_state.dart';

class AppController {
  // Single signal for entire state
  final state = signal(const AppState(counter: 0, isLoading: false));

  void incrementCounter() {
    // ✅ Reactivity intact - new object created
    state.value = state.value.copyWith(counter: state.value.counter + 1);
  }

  void decrementCounter() {
    // ✅ Reactivity intact - new object created
    state.value = state.value.copyWith(counter: state.value.counter - 1);
  }

  void updateUser(String name) {
    // ✅ Works fine
    state.value = state.value.copyWith();
  }
}
