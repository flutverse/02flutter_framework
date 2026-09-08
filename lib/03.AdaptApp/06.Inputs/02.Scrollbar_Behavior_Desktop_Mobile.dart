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
          title: const Text('Scrollbar behavior'),
          backgroundColor: Colors.deepPurple,
          foregroundColor: Colors.white,
        ),
        body: Center(
          child: Scrollbar(
            thumbVisibility: true,
            child: ListView.builder(
              itemCount: 20,
              itemBuilder: (context, index) =>
                  ListTile(title: Text('Item $index')),
            ),
          ),
        ),
      ),
    );
  }
}

/*
================================================================================
🇧🇩 লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: Scrollbar behavior)
================================================================================
📌 উইজেটটির অবস্থান:
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 Scrollbar behavior ]

📌 Scrollbar behavior-এর মূল কাজ ও ভূমিকা:
1. উদ্দেশ্য:
   - এই উদাহরণটি desktop/mobile-এ scroll indicator ব্যবস্থা দেখায়, content navigation-কে আরও সহজ ও স্পষ্ট করে।

2. প্যারামিটার ম্যাপিং:
   - অ্যাডাপ্টিভ UI-তে platform, viewport, input, navigation, theme, ও interaction context অনুযায়ী widget-কে কনফিগার করতে হয়।
================================================================================
*/
