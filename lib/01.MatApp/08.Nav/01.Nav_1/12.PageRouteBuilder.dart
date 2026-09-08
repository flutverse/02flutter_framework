// File: 12.PageRouteBuilder.dart
import 'package:flutter/material.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Scaffold(
      appBar: AppBar(
        title: const Text('12.PageRouteBuilder Practice'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: ElevatedButton(
          onPressed: () => Navigator.of(context).push(
            PageRouteBuilder(
              pageBuilder: (context, animation, secondaryAnimation) =>
                  const Scaffold(
                    body: Center(child: Text('Custom transition')),
                  ),
              transitionsBuilder:
                  (context, animation, secondaryAnimation, child) =>
                      FadeTransition(opacity: animation, child: child),
            ),
          ),
          child: const Text('Animated route'),
        ),
      ),
    ),
  );
}

/*
================================================================================
🇧🇩 লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: PageRouteBuilder)
================================================================================
📌 উইজেটটির অবস্থান:
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 PageRouteBuilder ]

📌 PageRouteBuilder-এর মূল কাজ ও ভূমিকা:
1. উদ্দেশ্য:
   - custom route transition তৈরি করা।
2. প্যারামিটার ম্যাপিং:
   - route, navigator, dialog, overlay, settings এবং callback parameter বাস্তব value দিয়ে দেখানো হয়েছে।
================================================================================
*/
