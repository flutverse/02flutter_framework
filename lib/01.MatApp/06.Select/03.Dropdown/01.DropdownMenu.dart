// File: 01.DropdownMenu.dart
import 'package:flutter/material.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Scaffold(
      appBar: AppBar(
        title: const Text('01.DropdownMenu Practice'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: DropdownMenu<String>(
          initialSelection: 'Dart',
          label: const Text('Language'),
          dropdownMenuEntries: const [
            DropdownMenuEntry(value: 'Dart', label: 'Dart'),
            DropdownMenuEntry(value: 'Flutter', label: 'Flutter'),
          ],
          onSelected: (value) {},
        ),
      ),
    ),
  );
}

/*
================================================================================
🇧🇩 লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: DropdownMenu<String>)
================================================================================
📌 উইজেটটির অবস্থান:
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 DropdownMenu<String> ]

📌 DropdownMenu<String>-এর মূল কাজ ও ভূমিকা:
1. উদ্দেশ্য:
   - menu থেকে একটি option নির্বাচন করা।
2. প্যারামিটার ম্যাপিং:
   - selection state, callback, value ও accessibility parameter বাস্তব উদাহরণে দেখানো হয়েছে।
================================================================================
*/
