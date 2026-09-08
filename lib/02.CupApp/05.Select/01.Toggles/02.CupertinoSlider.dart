// File: 02.CupertinoSlider.dart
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
          // 🏷️ title: অ্যাপ বারের শিরোনাম
          // 🔹 Default: null
          // 📋 All Options: [Widget?, null]
          title: const Text('CupertinoSlider Practice'),
          // 🏷️ backgroundColor: অ্যাপ বারের ব্যাকগ্রাউন্ড রঙ
          // 🔹 Default: ThemeData.primaryColor
          // 📋 All Options: [Color?, null]
          backgroundColor: CupertinoColors.systemOrange,
          // 🏷️ foregroundColor: শিরোনাম ও আইকনের রঙ
          // 🔹 Default: null
          // 📋 All Options: [Color?, null]
          foregroundColor: Colors.white,
        ),
        body: Center(
          child: SizedBox(
            width: 280,
            child: CupertinoSlider(
              // 🏷️ value: বর্তমান স্লাইডার ভ্যালু
              // 🔹 Default: required
              // 📋 All Options: [double]
              value: 0.6,
              // 🏷️ onChanged: স্লাইডার বদলে গেলে কলব্যাক
              // 🔹 Default: null
              // 📋 All Options: [ValueChanged<double>?, null]
              onChanged: (value) {},
              // 🏷️ min: সর্বনিম্ন সীমা
              // 🔹 Default: 0.0
              // 📋 All Options: [double]
              min: 0.0,
              // 🏷️ max: সর্বোচ্চ সীমা
              // 🔹 Default: 1.0
              // 📋 All Options: [double]
              max: 1.0,
              // 🏷️ divisions: বিচ্ছিন্ন step count
              // 🔹 Default: null
              // 📋 All Options: [int?, null]
              divisions: 10,
              // 🏷️ activeColor: নির্বাচিত অংশের রঙ
              // 🔹 Default: CupertinoTheme.primaryColor
              // 📋 All Options: [Color?, null]
              activeColor: CupertinoColors.systemBlue,
              // 🏷️ thumbColor: থাম্বের রঙ
              // 🔹 Default: CupertinoColors.white
              // 📋 All Options: [Color]
              thumbColor: CupertinoColors.white,
              // 🏷️ onChangeStart: ড্র্যাগ শুরুতে কলব্যাক
              // 🔹 Default: null
              // 📋 All Options: [ValueChanged<double>?, null]
              onChangeStart: (value) {},
              // 🏷️ onChangeEnd: ড্র্যাগ শেষে কলব্যাক
              // 🔹 Default: null
              // 📋 All Options: [ValueChanged<double>?, null]
              onChangeEnd: (value) {},
            ),
          ),
        ),
      ),
    );
  }
}

/*
================================================================================
🇧🇩 লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: CupertinoSlider)
================================================================================
📌 উইজেটটির অবস্থান:
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 CupertinoSlider ]

📌 CupertinoSlider-এর মূল কাজ ও ভূমিকা:
1. উদ্দেশ্য:
   - iOS-ধাঁচের ভ্যালু সিলেকশন control তৈরি করে, যেমন ভলিউম, brightness, opacity, duration ইত্যাদির জন্য।

2. প্যারামিটার ম্যাপিং:
   - value, min, max, divisions, activeColor, thumbColor, onChanged ইত্যাদি দিয়ে ব্যবহারকারীর ইনপুট ও ভিজ্যুয়াল feedback সুন্দরভাবে নিয়ন্ত্রণ করা যায়।
================================================================================
*/
