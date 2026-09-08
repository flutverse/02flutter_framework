// File: 02.Shell_Redirect_State.dart
import 'package:flutter/material.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Scaffold(
      appBar: AppBar(
        title: const Text('02.Shell Redirect State Practice'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: DefaultTabController(
          length: 2,
          child: Column(
            children: const [
              TabBar(
                tabs: [
                  Tab(text: 'Home'),
                  Tab(text: 'Settings'),
                ],
              ),
              Expanded(
                child: TabBarView(
                  children: [
                    Center(child: Text('Nested home')),
                    Center(child: Text('Nested settings')),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}

/*
================================================================================
🇧🇩 লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: Navigator)
================================================================================
📌 উইজেটটির অবস্থান:
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 Navigator ]

📌 Navigator-এর মূল কাজ ও ভূমিকা:
1. উদ্দেশ্য:
   - nested navigation shell ও tab stack-এর ধারণা দেখানো।
2. প্যারামিটার ম্যাপিং:
   - route, navigator, dialog, overlay, settings এবং callback parameter বাস্তব value দিয়ে দেখানো হয়েছে।
================================================================================
*/
