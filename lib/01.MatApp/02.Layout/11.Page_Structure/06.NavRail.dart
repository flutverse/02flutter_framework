// File: 06.NavRail.dart
import 'package:flutter/material.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Scaffold(
      appBar: AppBar(
        title: const Text('06.NavRail Practice'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: NavigationRail(
          selectedIndex: 0,
          destinations: const [
            NavigationRailDestination(
              icon: Icon(Icons.home),
              label: Text("Home"),
            ),
            NavigationRailDestination(
              icon: Icon(Icons.settings),
              label: Text("Settings"),
            ),
          ],
          onDestinationSelected: (index) {},
        ),
      ),
    ),
  );
}

/*
================================================================================
🇧🇩 লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: NavigationRail)
================================================================================
📌 উইজেটটির অবস্থান:
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 NavigationRail ]

📌 NavigationRail-এর মূল কাজ ও ভূমিকা:
1. উদ্দেশ্য:
   - wide screen-এর vertical navigation rail তৈরি করা।

2. প্যারামিটার ম্যাপিং:
   - constructor-এর layout, sizing, direction, child এবং callback parameter-গুলো বাস্তব value দিয়ে দেখানো হয়েছে।
================================================================================
*/
