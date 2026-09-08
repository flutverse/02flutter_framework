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
          title: const Text('Foldable dual screen'),
          backgroundColor: Colors.deepPurple,
          foregroundColor: Colors.white,
        ),
        body: Center(
          child: LayoutBuilder(
            builder: (context, constraints) {
              final bool isDual = constraints.maxWidth > 900;
              return Row(
                children: <Widget>[
                  Expanded(
                    child: Container(
                      color: Colors.blue.shade100,
                      child: const Center(child: Text('Primary panel')),
                    ),
                  ),
                  if (isDual)
                    Expanded(
                      child: Container(
                        color: Colors.orange.shade100,
                        child: const Center(child: Text('Secondary panel')),
                      ),
                    ),
                ],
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
🇧🇩 লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: Foldable dual screen)
================================================================================
📌 উইজেটটির অবস্থান:
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 Foldable dual screen ]

📌 Foldable dual screen-এর মূল কাজ ও ভূমিকা:
1. উদ্দেশ্য:
   - এই উদাহরণটি dual-screen/foldable device-এ adaptive split-layout ধারণা তুলে ধরে, screen space-র সর্বোচ্চ ব্যবহার নিশ্চিত করে।

2. প্যারামিটার ম্যাপিং:
   - অ্যাডাপ্টিভ UI-তে platform, viewport, input, navigation, theme, ও interaction context অনুযায়ী widget-কে কনফিগার করতে হয়।
================================================================================
*/
