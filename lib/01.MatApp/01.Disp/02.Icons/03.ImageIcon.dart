// File: 03.ImageIcon.dart
import 'package:flutter/material.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Scaffold(
      appBar: AppBar(
        title: const Text('03.ImageIcon Practice'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: ImageIcon(
          // 🏷️ image: ImageProvider source
          // 🔹 Default: required
          // 📋 All Options: [AssetImage, NetworkImage]
          const NetworkImage('https://picsum.photos/100'),
          // 🏷️ size: icon size
          // 🔹 Default: theme
          // 📋 All Options: [double বা null]
          size: 72,
          // 🏷️ color: tint color
          // 🔹 Default: theme
          // 📋 All Options: [Color বা null]
          color: Colors.deepPurple,
        ),
      ),
    ),
  );
}

/*
================================================================================
🇧🇩 লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: ImageIcon)
================================================================================
📌 উইজেটটির অবস্থান:
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 ImageIcon ]

📌 ImageIcon-এর মূল কাজ ও ভূমিকা:
1. উদ্দেশ্য:
   - ছবিকে tinted icon হিসেবে দেখানো।

2. প্যারামিটার ম্যাপিং:
   - উদাহরণে constructor-এর গুরুত্বপূর্ণ parameter-গুলো বাস্তব value দিয়ে দেখানো হয়েছে।
   - layout, style, callback এবং accessibility option-গুলো প্রয়োগসহ ব্যাখ্যা করা হয়েছে।
================================================================================
*/
