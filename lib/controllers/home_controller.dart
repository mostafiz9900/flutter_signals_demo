import 'package:flutter/foundation.dart';
import 'package:signals_hooks/signals_hooks.dart';

class HomeController {
  var counter = signal(0);
  final price = signal(100);
  final quantity = signal(2);

  final _listUser = listSignal<dynamic>(['Alice', 'Bob', 'Charlie']);
  ReadonlySignal<dynamic> get listUser => _listUser;
  final _userMap = mapSignal(<String, dynamic>{'name': 'Alice', 'age': 30});
  ReadonlySignal<Map<String, dynamic>> get userMap => _userMap;
  final _setUser = setSignal(<String>{'Alice', 'Bob', 'Charlie'});
  ReadonlySignal<Set<String>> get setUser => _setUser;
  // Declaring a signal with a Record type (String name, int age)
  final userSignal = signal<(String, int)>(('Alice', 30));
  void updateProfile() {
    userSignal.value = ('Bob', 25);
    print(" Updated User: ${userSignal.value.$1}, Age: ${userSignal.value.$2}");
  }

  void readProfile() {
    final (name, age) = userSignal.value; // Destructuring the Record
    print("User: $name, Age: $age");
  }

  //patterns and Records with
  final firstName = signal("Mostafizur");
  final lastName = signal("Rahman");
  // Computed tuple state
  late final fullNameState = computed<(String, String)>(() {
    return (firstName.value, lastName.value);
  });
  // Inside UI / Watch Block
  // Watch((context) {
  //   // Destructuring pattern right inside the build method
  //   final (first, last) = fullNameState.value;
  //   return Text('First: $first, Last: $last');
  // });
  final emailSignal = signal<String>('');
  final passwordSignal = signal<String>('');

  // Computed record returning validation results
  late final formValidation = computed<(bool isValid, String? error)>(() {
    final email = emailSignal.value;
    final password = passwordSignal.value;

    // Pattern matching on tuple validations
    return switch ((email.contains('@'), password.length >= 6)) {
      (true, true) => (true, null),
      (false, _) => (false, 'Invalid email address'),
      (_, false) => (false, 'Password must be at least 6 characters'),
    };
  });

  // Usage in UI
  // Widget buildFormStatus() {
  //   return Watch((context) {
  //     // Destructuring validation state
  //     final (isValid, errorMessage) = formValidation.value;

  //     return ElevatedButton(
  //       onPressed: isValid ? () => submitForm() : null,
  //       child: Text(errorMessage ?? 'Submit'),
  //     );
  //   });
  // }

  final list = ListSignal(['Item 1', 'Item 2', 'Item 3']);
  final AsyncSignal<List<dynamic>> searchResults = asyncSignal(
    AsyncState.loading(),
  );
  ReadonlySignal<int> get counter1 =>
      computed(() => price.value * quantity.value);
  // ✅ Computed - automatically updates যখন dependency changes
  late final total = computed(() => price.value * quantity.value);

  void incrementCounter() {
    counter.value++;
    quantity.value++;
  }

  void decrementCounter() {
    counter.value--;
  }
}
// 