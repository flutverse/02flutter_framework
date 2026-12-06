import 'package:flutter/material.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Platform widget base class'),
          backgroundColor: Colors.deepPurple,
          foregroundColor: Colors.white,
        ),
        body: Center(
          child: Builder(
            builder: (context) => Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.indigo.shade50,
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Text('Reusable platform-aware widget base pattern'),
            ),
          ),
        ),
      ),
    );
  }
}

/*
================================================================================
🇧🇩 লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: Platform widget base class)
================================================================================
📌 উইজেটটির অবস্থান:
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 Platform widget base class ]

📌 Platform widget base class-এর মূল কাজ ও ভূমিকা:
1. উদ্দেশ্য:
   - এই উদাহরণটি platform-aware UI abstraction-র base concept দেখায়, code reusability ও maintainability বাড়ায়।

2. প্যারামিটার ম্যাপিং:
   - অ্যাডাপ্টিভ UI-তে platform, viewport, input, navigation, theme, ও interaction context অনুযায়ী widget-কে কনফিগার করতে হয়।
================================================================================
*/
