// File: 02.SearchAnchor.dart
import 'package:flutter/material.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Scaffold(
      appBar: AppBar(
        title: const Text('02.SearchAnchor Practice'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: SearchAnchor(
          builder: (context, controller) => SearchBar(
            hintText: 'SearchAnchor',
            onTap: () => controller.openView(),
            onChanged: (value) => controller.openView(),
          ),
          suggestionsBuilder: (context, controller) =>
              ['Flutter', 'Dart', 'Widgets'].map(
                (item) => ListTile(
                  title: Text(item),
                  onTap: () => controller.closeView(item),
                ),
              ),
        ),
      ),
    ),
  );
}

/*
================================================================================
🇧🇩 লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: SearchAnchor)
================================================================================
📌 উইজেটটির অবস্থান:
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 SearchAnchor ]

📌 SearchAnchor-এর মূল কাজ ও ভূমিকা:
1. উদ্দেশ্য:
   - search suggestions overlay ও anchor field তৈরি করা।

2. প্যারামিটার ম্যাপিং:
   - constructor-এর গুরুত্বপূর্ণ input, state, validation, callback ও accessibility parameter বাস্তব value দিয়ে দেখানো হয়েছে।
================================================================================
*/
