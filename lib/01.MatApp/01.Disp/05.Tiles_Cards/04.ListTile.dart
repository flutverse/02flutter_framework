// File: 04.ListTile.dart
import 'package:flutter/material.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Scaffold(
      appBar: AppBar(
        title: const Text('04.ListTile Practice'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: ListTile(
          // 🏷️ leading: বাম widget
          // 🔹 Default: null
          // 📋 All Options: [Widget বা null]
          leading: const Icon(Icons.person),
          // 🏷️ title: প্রধান title
          // 🔹 Default: null
          // 📋 All Options: [Widget বা null]
          title: const Text('Flutter Learner'),
          // 🏷️ subtitle: সহায়ক text
          // 🔹 Default: null
          // 📋 All Options: [Widget বা null]
          subtitle: const Text('Material display'),
          // 🏷️ trailing: ডান widget
          // 🔹 Default: null
          // 📋 All Options: [Widget বা null]
          trailing: const Icon(Icons.chevron_right),
          // 🏷️ onTap: tap callback
          // 🔹 Default: null
          // 📋 All Options: [VoidCallback বা null]
          onTap: () {},
        ),
      ),
    ),
  );
}

/*
================================================================================
🇧🇩 লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: ListTile)
================================================================================
📌 উইজেটটির অবস্থান:
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 ListTile ]

📌 ListTile-এর মূল কাজ ও ভূমিকা:
1. উদ্দেশ্য:
   - standard list row তৈরি করা।

2. প্যারামিটার ম্যাপিং:
   - উদাহরণে constructor-এর গুরুত্বপূর্ণ parameter-গুলো বাস্তব value দিয়ে দেখানো হয়েছে।
   - layout, style, callback এবং accessibility option-গুলো প্রয়োগসহ ব্যাখ্যা করা হয়েছে।
================================================================================
*/
