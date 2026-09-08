// File: 06.ExpansionTile.dart
import 'package:flutter/material.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Scaffold(
      appBar: AppBar(
        title: const Text('06.ExpansionTile Practice'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: ExpansionTile(
          // 🏷️ leading: বাম icon
          // 🔹 Default: null
          // 📋 All Options: [Widget বা null]
          leading: const Icon(Icons.school),
          // 🏷️ title: tile title
          // 🔹 Default: required
          // 📋 All Options: [Widget]
          title: const Text('Flutter Lesson'),
          // 🏷️ initiallyExpanded: প্রথমে খোলা কি না
          // 🔹 Default: false
          // 📋 All Options: [bool]
          initiallyExpanded: true,
          // 🏷️ children: expanded children
          // 🔹 Default: empty list
          // 📋 All Options: [List<Widget>]
          children: const <Widget>[ListTile(title: Text('Details'))],
        ),
      ),
    ),
  );
}

/*
================================================================================
🇧🇩 লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: ExpansionTile)
================================================================================
📌 উইজেটটির অবস্থান:
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 ExpansionTile ]

📌 ExpansionTile-এর মূল কাজ ও ভূমিকা:
1. উদ্দেশ্য:
   - expand/collapse করা detail row তৈরি করা।

2. প্যারামিটার ম্যাপিং:
   - উদাহরণে constructor-এর গুরুত্বপূর্ণ parameter-গুলো বাস্তব value দিয়ে দেখানো হয়েছে।
   - layout, style, callback এবং accessibility option-গুলো প্রয়োগসহ ব্যাখ্যা করা হয়েছে।
================================================================================
*/
