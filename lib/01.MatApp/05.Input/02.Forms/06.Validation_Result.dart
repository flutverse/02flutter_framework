// File: 06.Validation_Result.dart
import 'package:flutter/material.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Scaffold(
      appBar: AppBar(
        title: const Text('06.Validation Result Practice'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: FormField<String>(
          initialValue: 'Valid value',
          validator: (value) =>
              value == null || value.isEmpty ? 'Required' : null,
          builder: (state) => InputDecorator(
            decoration: InputDecoration(
              labelText: 'Validated field',
              errorText: state.errorText,
              border: const OutlineInputBorder(),
            ),
            child: Text(state.value ?? ''),
          ),
        ),
      ),
    ),
  );
}

/*
================================================================================
🇧🇩 লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: FormField<String>)
================================================================================
📌 উইজেটটির অবস্থান:
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 FormField<String> ]

📌 FormField<String>-এর মূল কাজ ও ভূমিকা:
1. উদ্দেশ্য:
   - custom form field-এর value ও validation state পরিচালনা করা।

2. প্যারামিটার ম্যাপিং:
   - constructor-এর গুরুত্বপূর্ণ input, state, validation, callback ও accessibility parameter বাস্তব value দিয়ে দেখানো হয়েছে।
================================================================================
*/
