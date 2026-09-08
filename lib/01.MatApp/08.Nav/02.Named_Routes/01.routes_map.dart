// File: 01.routes_map.dart
import 'package:flutter/material.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Scaffold(
      appBar: AppBar(
        title: const Text('01.routes map Practice'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: MaterialApp(
          initialRoute: '/',
          routes: {
            '/': (context) => const Scaffold(body: Center(child: Text('Home'))),
            '/details': (context) =>
                const Scaffold(body: Center(child: Text('Details'))),
          },
          home: null,
          onGenerateRoute: (settings) => MaterialPageRoute(
            builder: (context) =>
                const Scaffold(body: Center(child: Text('Generated route'))),
          ),
        ),
      ),
    ),
  );
}

/*
================================================================================
🇧🇩 লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: Named routes)
================================================================================
📌 উইজেটটির অবস্থান:
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 Named routes ]

📌 Named routes-এর মূল কাজ ও ভূমিকা:
1. উদ্দেশ্য:
   - named route map ও route generation configure করা।
2. প্যারামিটার ম্যাপিং:
   - route, navigator, dialog, overlay, settings এবং callback parameter বাস্তব value দিয়ে দেখানো হয়েছে।
================================================================================
*/
