// File: 02.FadeInImage.dart
import 'package:flutter/material.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Scaffold(
      appBar: AppBar(
        title: const Text('02.FadeInImage Practice'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: FadeInImage(
          // 🏷️ placeholder: loading source
          // 🔹 Default: required
          // 📋 All Options: [ImageProvider]
          placeholder: const NetworkImage('https://picsum.photos/20'),
          // 🏷️ image: final source
          // 🔹 Default: required
          // 📋 All Options: [ImageProvider]
          image: const NetworkImage('https://picsum.photos/240'),
          // 🏷️ width: প্রস্থ
          // 🔹 Default: null
          // 📋 All Options: [double বা null]
          width: 240,
          // 🏷️ height: উচ্চতা
          // 🔹 Default: null
          // 📋 All Options: [double বা null]
          height: 160,
          // 🏷️ fit: fitting
          // 🔹 Default: null
          // 📋 All Options: [BoxFit values]
          fit: BoxFit.cover,
        ),
      ),
    ),
  );
}

/*
================================================================================
🇧🇩 লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: FadeInImage)
================================================================================
📌 উইজেটটির অবস্থান:
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 FadeInImage ]

📌 FadeInImage-এর মূল কাজ ও ভূমিকা:
1. উদ্দেশ্য:
   - placeholder থেকে final image-এ fade transition দেখানো।

2. প্যারামিটার ম্যাপিং:
   - উদাহরণে constructor-এর গুরুত্বপূর্ণ parameter-গুলো বাস্তব value দিয়ে দেখানো হয়েছে।
   - layout, style, callback এবং accessibility option-গুলো প্রয়োগসহ ব্যাখ্যা করা হয়েছে।
================================================================================
*/
