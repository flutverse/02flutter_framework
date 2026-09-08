// File: 05.DropdownButton.dart
import 'package:flutter/material.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Scaffold(
      appBar: AppBar(
        title: const Text('05.DropdownButton Practice'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: DropdownButton<String>(
          value: 'One',
          items: const [
            DropdownMenuItem(value: 'One', child: Text('One')),
            DropdownMenuItem(value: 'Two', child: Text('Two')),
          ],
          onChanged: (value) {},
        ),
      ),
    ),
  );
}

/*
================================================================================
🇧🇩 লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: DropdownButton<String>)
================================================================================
📌 উইজেটটির অবস্থান:
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 DropdownButton<String> ]

📌 DropdownButton<String>-এর মূল কাজ ও ভূমিকা:
1. উদ্দেশ্য:
   - dropdown interaction দিয়ে option নির্বাচন করা।
2. প্যারামিটার ম্যাপিং:
   - event, callback, focus, gesture, action এবং accessibility parameter বাস্তব value দিয়ে দেখানো হয়েছে।
================================================================================
*/
