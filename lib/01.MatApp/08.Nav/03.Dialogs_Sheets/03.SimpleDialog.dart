// File: 03.SimpleDialog.dart
import 'package:flutter/material.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Scaffold(
      appBar: AppBar(
        title: const Text('03.SimpleDialog Practice'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: ElevatedButton(
          onPressed: () => showDialog<String>(
            context: context,
            builder: (context) => SimpleDialog(
              title: const Text('Choose'),
              children: [
                SimpleDialogOption(
                  onPressed: () => Navigator.pop(context, 'One'),
                  child: const Text('One'),
                ),
              ],
            ),
          ),
          child: const Text('Choose'),
        ),
      ),
    ),
  );
}

/*
================================================================================
🇧🇩 লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: SimpleDialog)
================================================================================
📌 উইজেটটির অবস্থান:
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 SimpleDialog ]

📌 SimpleDialog-এর মূল কাজ ও ভূমিকা:
1. উদ্দেশ্য:
   - simple choice dialog তৈরি করা।
2. প্যারামিটার ম্যাপিং:
   - route, navigator, dialog, overlay, settings এবং callback parameter বাস্তব value দিয়ে দেখানো হয়েছে।
================================================================================
*/
