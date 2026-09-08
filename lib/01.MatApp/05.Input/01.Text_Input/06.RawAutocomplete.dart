// File: 06.RawAutocomplete.dart
import 'package:flutter/material.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Scaffold(
      appBar: AppBar(
        title: const Text('06.RawAutocomplete Practice'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Autocomplete<String>(
          optionsBuilder: (value) => ['Dart', 'Flutter', 'Material'].where(
            (item) => item.toLowerCase().contains(value.text.toLowerCase()),
          ),
          displayStringForOption: (option) => option,
          onSelected: (option) {},
        ),
      ),
    ),
  );
}

/*
================================================================================
🇧🇩 লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: Autocomplete<String>)
================================================================================
📌 উইজেটটির অবস্থান:
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 Autocomplete<String> ]

📌 Autocomplete<String>-এর মূল কাজ ও ভূমিকা:
1. উদ্দেশ্য:
   - typing-এর সময় matching suggestion দেখানো।

2. প্যারামিটার ম্যাপিং:
   - constructor-এর গুরুত্বপূর্ণ input, state, validation, callback ও accessibility parameter বাস্তব value দিয়ে দেখানো হয়েছে।
================================================================================
*/
