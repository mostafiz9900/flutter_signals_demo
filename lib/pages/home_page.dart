import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_signals_demo/controllers/app_controller.dart';
import 'package:flutter_signals_demo/controllers/home_controller.dart';
import 'package:go_router/go_router.dart';
// import 'package:signals_flutter/signals_flutter.dart';
import 'package:signals_hooks/signals_hooks.dart';

import '../controllers/dropdown_controller.dart';
import '../controllers/form_controller.dart';
import '../core/di.dart';

class HomePage extends HookWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    // final homeController = HomeController();
    final homeController = useMemoized(() => HomeController());
    final appController = useMemoized(() => AppController());
    return Scaffold(
      appBar: AppBar(title: const Text('Home Page')),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const Center(child: Text('Welcome to the Home Page!')),
            Watch((context) {
              return Text('Counter: ${homeController.counter.value}');
            }),
            Watch((context) {
              return Text(
                'Counter state: ${appController.state.value.counter}',
              );
            }),
            Watch((context) {
              return Text('Counter: ${homeController.total.value}');
            }),
            ElevatedButton.icon(
              onPressed: () {
                // 'users' রাউটে চলে যাবে (router.dart এ যে name দিয়েছেন)
                context.pushNamed('users');
              },
              icon: const Icon(Icons.supervised_user_circle),
              label: const Text('Go to User List (API)'),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 12,
                ),
              ),
            ),
            SizedBox(height: 16),
            ElevatedButton.icon(
              onPressed: () {
                // 'users' রাউটে চলে যাবে (router.dart এ যে name দিয়েছেন)
                context.pushNamed('list');
              },
              icon: const Icon(Icons.list),
              label: const Text('Go to User List (API)'),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 12,
                ),
              ),
            ),
            // DropdownView(),
            MyFormView(),
          ],
        ),
      ),
      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          FloatingActionButton(
            heroTag: null,
            onPressed: appController.incrementCounter,
            tooltip: 'Increment State',
            child: const Icon(Icons.add),
          ),
          const SizedBox(height: 10),
          FloatingActionButton(
            heroTag: null,
            onPressed: appController.decrementCounter,
            tooltip: 'Decrement State',
            child: const Icon(Icons.remove),
          ),
          const SizedBox(height: 10),
          FloatingActionButton(
            heroTag: null,
            onPressed: homeController.incrementCounter,
            tooltip: 'Increment',
            child: const Icon(Icons.add),
          ),
          const SizedBox(height: 10),
          FloatingActionButton(
            heroTag: null,
            onPressed: homeController.decrementCounter,
            tooltip: 'Decrement',
            child: const Icon(Icons.remove),
          ),
        ],
      ),
    );
  }
}

class DropdownView extends StatelessWidget {
  DropdownView({super.key});

  // Instantiate the controller
  final DropdownController controller = DropdownController();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // 1. The Dropdown Menu (Rebuilds when selectedFruit changes)
            Watch((context) {
              return DropdownButton<String>(
                value: controller.selectedFruit.value,
                icon: const Icon(Icons.arrow_downward),
                elevation: 16,
                style: const TextStyle(color: Colors.deepPurple, fontSize: 18),
                underline: Container(height: 2, color: Colors.deepPurpleAccent),
                onChanged: controller.updateSelectedFruit,
                items: controller.options.map<DropdownMenuItem<String>>((
                  String value,
                ) {
                  return DropdownMenuItem<String>(
                    value: value,
                    child: Text(value),
                  );
                }).toList(),
              );
            }),

            const SizedBox(height: 30),

            // 2. A Text widget displaying the selection in real-time
            Watch((context) {
              return Text(
                'You selected: ${controller.selectedFruit.value}',
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}

// form_view.dart

final _formController = MyFormController();

class MyFormView extends HookWidget {
  const MyFormView({super.key});

  // কন্ট্রোলার ইনিশিয়ালাইজেশন
  // late final MyFormController _formController = MyFormController();

  @override
  Widget build(BuildContext context) {
    // final MyFormController _formController = useMemoized(() => MyFormController());
    // final _formController = locator<MyFormController>();

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Card(
        elevation: 4,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'User Registration',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.indigo,
                ),
              ),
              const Divider(height: 30),

              // ---- ১. TEXT FIELD (Name) ----
              const Text(
                'Full Name',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              TextField(
                onChanged: _formController.updateName,
                decoration: InputDecoration(
                  hintText: 'Enter your name',
                  prefixIcon: const Icon(Icons.person),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
              const SizedBox(height: 20),

              // ---- ২. RADIO BUTTONS (Gender) ----
              const Text(
                'Gender',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              // MyFormView এর ভেতরের রেডিও বাটনের অংশ
              Watch((context) {
                return Row(
                  children: _formController.genderOptions.map((gender) {
                    return Expanded(
                      child: InkWell(
                        onTap: () => _formController.updateGender(gender),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Radio<String>(
                              value: gender,
                              groupValue: _formController.selectedGender.value,
                              onChanged: _formController.updateGender,
                            ),
                            Text(gender, style: const TextStyle(fontSize: 14)),
                          ],
                        ),
                      ),
                    );
                  }).toList(),
                );
              }),
              const SizedBox(height: 10),

              // ---- ৩. DROPDOWN (Favorite Fruit) ----
              const Text(
                'Favorite Fruit',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Watch((context) {
                return DropdownButtonFormField<String>(
                  initialValue: _formController.selectedFruit.value,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 4,
                    ),
                  ),
                  onChanged: _formController.updateFruit,
                  items: _formController.fruitOptions.map((fruit) {
                    return DropdownMenuItem<String>(
                      value: fruit,
                      child: Text(fruit),
                    );
                  }).toList(),
                );
              }),
              const SizedBox(height: 20),

              // ---- ৪. CHECKBOX (Terms & Conditions) ----
              Watch((context) {
                return CheckboxListTile(
                  title: const Text('I agree to the Terms & Conditions'),
                  value: _formController.agreeToTerms.value,
                  onChanged: _formController.toggleTerms,
                  controlAffinity: ListTileControlAffinity.leading,
                  contentPadding: EdgeInsets.zero,
                );
              }),
              const SizedBox(height: 20),

              // ---- ৫. SUBMIT BUTTON ----
              // বাটনটি সিগন্যালের ভ্যালিডেশনের ওপর ভিত্তি করে এনাবল/ডিজেবল হবে
              Watch((context) {
                final isValid = _formController.isFormValid.value;
                final loading = _formController.isLoading.value;

                return Row(
                  children: [
                    // রিসেট বাটন
                    Expanded(
                      child: OutlinedButton(
                        onPressed: loading ? null : _formController.resetForm,
                        // style: OutlinedButton.styleFrom(height: 50),
                        child: const Text('Reset'),
                      ),
                    ),
                    const SizedBox(width: 12),
                    // সাবমিট বাটন (লোডিং স্পিনারসহ)
                    Expanded(
                      flex: 2,
                      child: ElevatedButton(
                        onPressed: isValid
                            ? () => _formController.submitForm(context)
                            : null,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.indigo,
                          foregroundColor: Colors.white,
                        ),
                        child: loading
                            ? const SizedBox(
                                height: 24,
                                width: 24,
                                child: CircularProgressIndicator(
                                  color: Colors.white,
                                  strokeWidth: 2,
                                ),
                              )
                            : const Text(
                                'Submit Form',
                                style: TextStyle(fontSize: 16),
                              ),
                      ),
                    ),
                  ],
                );
              }),
            ],
          ),
        ),
      ),
    );
  }
}
