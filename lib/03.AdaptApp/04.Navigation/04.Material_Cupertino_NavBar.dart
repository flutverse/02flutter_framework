import 'package:flutter/cupertino.dart';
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
          title: const Text('Material/Cupertino nav bar'),
          backgroundColor: Colors.deepPurple,
          foregroundColor: Colors.white,
        ),
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              AppBar(title: const Text('Material AppBar')),
              const SizedBox(height: 12),
              CupertinoNavigationBar(middle: const Text('Cupertino NavBar')),
            ],
          ),
        ),
      ),
    );
  }
}

/*
================================================================================
🇧🇩 লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: Material/Cupertino nav bar)
================================================================================
📌 উইজেটটির অবস্থান:
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 Material/Cupertino nav bar ]

📌 Material/Cupertino nav bar-এর মূল কাজ ও ভূমিকা:
1. উদ্দেশ্য:
   - এই উদাহরণটি একই অ্যাপে Material এবং Cupertino navigation pattern একসাথে প্রদর্শন করে, দুই platform-র stylistic difference ব্যাখ্যা করে।

2. প্যারামিটার ম্যাপিং:
   - অ্যাডাপ্টিভ UI-তে platform, viewport, input, navigation, theme, ও interaction context অনুযায়ী widget-কে কনফিগার করতে হয়।
================================================================================
*/
