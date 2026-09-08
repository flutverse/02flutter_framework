// File: 02.InkWell.dart
import 'package:flutter/material.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Scaffold(
      appBar: AppBar(
        title: const Text('02.InkWell Practice'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Material(
          child: InkWell(
            onTap: () {},
            borderRadius: BorderRadius.circular(16),
            child: const Padding(
              padding: EdgeInsets.all(28),
              child: Text('Ripple tap'),
            ),
          ),
        ),
      ),
    ),
  );
}

/*
================================================================================
🇧🇩 লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: InkWell)
================================================================================
📌 উইজেটটির অবস্থান:
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 InkWell ]

📌 InkWell-এর মূল কাজ ও ভূমিকা:
1. উদ্দেশ্য:
   - material ripple gesture দেখানো।
2. প্যারামিটার ম্যাপিং:
   - event, callback, focus, gesture, action এবং accessibility parameter বাস্তব value দিয়ে দেখানো হয়েছে।
================================================================================
*/
