// form_controller.dart
import 'package:flutter/material.dart';
import 'package:signals_flutter/signals_flutter.dart';

class MyFormController {
  final name = signal<String>('');
  final selectedGender = signal<String>('Male');
  final selectedFruit = signal<String>('Apple');
  final agreeToTerms = signal<bool>(false);

  // ১. লোডিং স্টেট ট্র্যাক করার জন্য নতুন সিগন্যাল
  final isLoading = signal<bool>(false);
// অপশন লিস্ট সমূহ
  final List<String> genderOptions = ['Male', 'Female', 'Other'];
  final List<String> fruitOptions = ['Apple', 'Banana', 'Orange', 'Mango'];
  // কন্ট্রোলার তৈরি হওয়ার সময় সাইড-ইফেক্ট সেটআপ (Effect Example)
  MyFormController() {
    effect(() {
      // নাম চেঞ্জ হলেই এই ব্লকটি অটোমেটিক রান করবে (যেমন: অ্যানালিটিক্স বা লগিং-এর জন্য)
      print('Current Name Input: ${name.value}');
    });
  }

  // ২. ফর্ম ভ্যালিডেশন (লোডিং অবস্থায় বাটন ডিজেবল থাকবে)
  late final isFormValid = computed(() {
    return name.value.trim().isNotEmpty &&
        agreeToTerms.value &&
        !isLoading.value;
  });

  // ইনপুট মেথড সমূহ
  void updateName(String value) => name.value = value;
  void updateGender(String? value) => selectedGender.value = value ?? 'Male';
  void updateFruit(String? value) => selectedFruit.value = value ?? 'Apple';
  void toggleTerms(bool? value) => agreeToTerms.value = value ?? false;

  // ৩. BATCH UPDATE (একসাথে সব স্টেট রিসেট করার জন্য)
  void resetForm() {
    batch(() {
      name.value = '';
      selectedGender.value = 'Male';
      selectedFruit.value = 'Apple';
      agreeToTerms.value = false;
      isLoading.value = false;
    });
  }

  // ৪. ASYNC METHOD (সার্ভার সাবমিশন ও লোডিং স্পিনার হ্যান্ডেলিং)
  Future<void> submitForm(BuildContext context) async {
    if (!isFormValid.value) return;

    isLoading.value = true; // লোডিং শুরু (বাটন লক হয়ে যাবে)

    try {
      // এপিআই কলের অ্যাকশন (Fake API Call - ২ সেকেন্ড সময় লাগবে)
      await Future.delayed(const Duration(seconds: 2));

      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Form Submitted Successfully!'),
            backgroundColor: Colors.green,
          ),
        );
        resetForm(); // সাবমিট শেষে ফর্ম ক্লিয়ার
      }
    } catch (e) {
      // কোনো এরর হলে এখানে হ্যান্ডেল করবেন
    } finally {
      isLoading.value = false; // লোডিং শেষ
    }
  }
}
