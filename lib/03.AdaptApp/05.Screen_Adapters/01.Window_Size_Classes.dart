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
          title: const Text('Window size classes'),
          backgroundColor: Colors.deepPurple,
          foregroundColor: Colors.white,
        ),
        body: Center(
          child: LayoutBuilder(
            builder: (context, constraints) {
              final bool compact = constraints.maxWidth < 600;
              return Container(
                padding: const EdgeInsets.all(16),
                color: compact ? Colors.amber.shade100 : Colors.blue.shade100,
                child: Text(
                  compact ? 'Compact width' : 'Expanded width',
                  style: const TextStyle(fontSize: 18),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

/*
================================================================================
🇧🇩 লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: Window size classes)
================================================================================
📌 উইজেটটির অবস্থান:
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 Window size classes ]

📌 Window size classes-এর মূল কাজ ও ভূমিকা:
1. উদ্দেশ্য:
   - এই উদাহরণটি window width-based breakpoint logic ব্যবহার করে, layout-কে compact/expanded category-তে সাজিয়ে adaptive UX তৈরি করে।

2. প্যারামিটার ম্যাপিং:
   - অ্যাডাপ্টিভ UI-তে platform, viewport, input, navigation, theme, ও interaction context অনুযায়ী widget-কে কনফিগার করতে হয়।
================================================================================
*/
