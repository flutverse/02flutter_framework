// File: 04.Dismissible.dart
import 'package:flutter/material.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Scaffold(
      appBar: AppBar(
        title: const Text('04.Dismissible Practice'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Dismissible(
          key: const ValueKey('item'),
          direction: DismissDirection.horizontal,
          onDismissed: (direction) {},
          background: Container(color: Colors.red),
          child: const ListTile(title: Text('Swipe to dismiss')),
        ),
      ),
    ),
  );
}

/*
================================================================================
🇧🇩 লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: Dismissible)
================================================================================
📌 উইজেটটির অবস্থান:
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 Dismissible ]

📌 Dismissible-এর মূল কাজ ও ভূমিকা:
1. উদ্দেশ্য:
   - swipe gesture দিয়ে item dismiss করা।
2. প্যারামিটার ম্যাপিং:
   - event, callback, focus, gesture, action এবং accessibility parameter বাস্তব value দিয়ে দেখানো হয়েছে।
================================================================================
*/
