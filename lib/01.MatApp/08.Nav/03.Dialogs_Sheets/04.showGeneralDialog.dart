// File: 04.showGeneralDialog.dart
import 'package:flutter/material.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Scaffold(
      appBar: AppBar(
        title: const Text('04.showGeneralDialog Practice'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: ElevatedButton(
          onPressed: () => showGeneralDialog(
            context: context,
            pageBuilder: (context, a1, a2) => const Center(
              child: Material(
                child: Padding(
                  padding: EdgeInsets.all(24),
                  child: Text('General dialog'),
                ),
              ),
            ),
          ),
          child: const Text('Open general dialog'),
        ),
      ),
    ),
  );
}

/*
================================================================================
🇧🇩 লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: showGeneralDialog)
================================================================================
📌 উইজেটটির অবস্থান:
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 showGeneralDialog ]

📌 showGeneralDialog-এর মূল কাজ ও ভূমিকা:
1. উদ্দেশ্য:
   - custom general dialog route দেখানো।
2. প্যারামিটার ম্যাপিং:
   - route, navigator, dialog, overlay, settings এবং callback parameter বাস্তব value দিয়ে দেখানো হয়েছে।
================================================================================
*/
