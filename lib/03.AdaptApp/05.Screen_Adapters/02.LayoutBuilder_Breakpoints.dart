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
          title: const Text('LayoutBuilder breakpoints'),
          backgroundColor: Colors.deepPurple,
          foregroundColor: Colors.white,
        ),
        body: Center(
          child: LayoutBuilder(
            builder: (context, constraints) {
              final double width = constraints.maxWidth;
              return Container(
                padding: const EdgeInsets.all(20),
                color: width < 450
                    ? Colors.red.shade100
                    : Colors.green.shade100,
                child: Text(
                  width < 450
                      ? 'Mobile breakpoint'
                      : 'Tablet/Desktop breakpoint',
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
🇧🇩 লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: LayoutBuilder breakpoints)
================================================================================
📌 উইজেটটির অবস্থান:
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 LayoutBuilder breakpoints ]

📌 LayoutBuilder breakpoints-এর মূল কাজ ও ভূমিকা:
1. উদ্দেশ্য:
   - এই উদাহরণটি breakpoint-aware layout logic দেখায়, screen size অনুযায়ী UI element-র arrangement পরিবর্তন করে।

2. প্যারামিটার ম্যাপিং:
   - অ্যাডাপ্টিভ UI-তে platform, viewport, input, navigation, theme, ও interaction context অনুযায়ী widget-কে কনফিগার করতে হয়।
================================================================================
*/
