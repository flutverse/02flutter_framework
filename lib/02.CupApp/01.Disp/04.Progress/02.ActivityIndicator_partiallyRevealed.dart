// File: 02.ActivityIndicator_partiallyRevealed.dart
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Scaffold(
      appBar: AppBar(
        title: const Text('Partially Revealed Indicator Practice'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: const Center(
        child: CupertinoActivityIndicator.partiallyRevealed(
          // 🏷️ color: আংশিক tick-এর রং
          // 🔹 Default: native iOS-এর dynamic color
          // 📋 All Options: [Color বা null]
          color: CupertinoColors.systemOrange,
          // 🏷️ radius: indicator-এর অর্ধ-ব্যাস
          // 🔹 Default: 10.0
          // 📋 All Options: [positive double]
          radius: 20,
          // 🏷️ progress: দৃশ্যমান tick-এর অনুপাত
          // 🔹 Default: 1.0
          // 📋 All Options: [0.0 থেকে 1.0 double]
          progress: 0.45,
        ),
      ),
    ),
  );
}

/*
================================================================================
🇧🇩 আর্কিটেকচারাল সামারি (Learning Widget: partiallyRevealed)
================================================================================
📌 উইজেট ট্রি:
   MaterialApp ➔ Scaffold ➔ AppBar ➔ Center ➔ CupertinoActivityIndicator

📌 মূল উদ্দেশ্য:
   CupertinoActivityIndicator.partiallyRevealed constructor দিয়ে refresh drag
   বা staged progress-এর মতো স্থির, আংশিক দৃশ্যমান tick দেখানো।

📌 প্যারামিটার ম্যাপিং:
   progress 0.0 থেকে 1.0 পর্যন্ত দৃশ্যমান অংশ নির্ধারণ করে; color ও radius
   indicator-এর visual appearance নিয়ন্ত্রণ করে।
================================================================================
*/
