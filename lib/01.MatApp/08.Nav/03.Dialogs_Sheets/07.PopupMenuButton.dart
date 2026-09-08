// File: 07.PopupMenuButton.dart
import 'package:flutter/material.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Scaffold(
      appBar: AppBar(
        title: const Text('07.PopupMenuButton Practice'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: PopupMenuButton<String>(
          itemBuilder: (context) => const [
            PopupMenuItem(value: 'edit', child: Text('Edit')),
            PopupMenuItem(value: 'delete', child: Text('Delete')),
          ],
          onSelected: (value) {},
        ),
      ),
    ),
  );
}

/*
================================================================================
🇧🇩 লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: PopupMenuButton)
================================================================================
📌 উইজেটটির অবস্থান:
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 PopupMenuButton ]

📌 PopupMenuButton-এর মূল কাজ ও ভূমিকা:
1. উদ্দেশ্য:
   - anchored popup menu action দেখানো।
2. প্যারামিটার ম্যাপিং:
   - route, navigator, dialog, overlay, settings এবং callback parameter বাস্তব value দিয়ে দেখানো হয়েছে।
================================================================================
*/
