// dropdown_controller.dart
import 'package:signals_flutter/signals_flutter.dart';

class DropdownController {
  // The list of items for the dropdown
  final List<String> options = ['Apple', 'Banana', 'Orange', 'Mango'];

  // The signal holding the currently selected value (initial state: 'Apple')
  final selectedFruit = signal<String>('Apple');

  // Method to update the signal value when the user picks a new option
  void updateSelectedFruit(String? newValue) {
    if (newValue != null) {
      selectedFruit.value = newValue;
    }
  }
}
