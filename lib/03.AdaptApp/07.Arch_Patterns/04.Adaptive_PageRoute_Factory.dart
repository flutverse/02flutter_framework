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
          title: const Text('Adaptive page route factory'),
          backgroundColor: Colors.deepPurple,
          foregroundColor: Colors.white,
        ),
        body: Center(
          child: ElevatedButton(
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (context) =>
                    const Scaffold(body: Center(child: Text('Nested route'))),
              ),
            ),
            child: const Text('Open route'),
          ),
        ),
      ),
    );
  }
}

/*
================================================================================
🇧🇩 লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: Adaptive page route factory)
================================================================================
📌 উইজেটটির অবস্থান:
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 Adaptive page route factory ]

📌 Adaptive page route factory-এর মূল কাজ ও ভূমিকা:
1. উদ্দেশ্য:
   - এই উদাহরণটি platform-aware routing abstraction-র ধারণা তুলে ধরে, application navigation logic রিডিউসেবল ও ধারাবাহিক করে।

2. প্যারামিটার ম্যাপিং:
   - অ্যাডাপ্টিভ UI-তে platform, viewport, input, navigation, theme, ও interaction context অনুযায়ী widget-কে কনফিগার করতে হয়।
================================================================================
*/
