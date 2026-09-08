// File: 01.CupertinoPicker.dart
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
          title: const Text('CupertinoPicker Practice'),
          // 🏷️ backgroundColor: অ্যাপ বারের রঙ
          // 🔹 Default: ThemeData.primaryColor
          // 📋 All Options: [Color?, null]
          backgroundColor: CupertinoColors.systemIndigo,
          // 🏷️ foregroundColor: আইকন/টেক্সট রঙ
          // 🔹 Default: null
          // 📋 All Options: [Color?, null]
          foregroundColor: Colors.white,
        ),
        body: Center(
          child: SizedBox(
            height: 180,
            width: 200,
            child: CupertinoPicker(
              // 🏷️ itemExtent: প্রতিটি আইটেমের উচ্চতা
              // 🔹 Default: required
              // 📋 All Options: [double]
              itemExtent: 42,
              // 🏷️ onSelectedItemChanged: নির্বাচন বদলে গেলে কলব্যাক
              // 🔹 Default: required
              // 📋 All Options: [ValueChanged<int>]
              onSelectedItemChanged: (value) {},
              // 🏷️ backgroundColor: পিকারের ব্যাকগ্রাউন্ড
              // 🔹 Default: null
              // 📋 All Options: [Color?, null]
              backgroundColor: CupertinoColors.systemGroupedBackground,
              // 🏷️ useMagnifier: ম্যাগনিফায়ার ব্যবহার
              // 🔹 Default: false
              // 📋 All Options: [bool]
              useMagnifier: true,
              // 🏷️ magnification: ম্যাগনিফায়ার স্কেল
              // 🔹 Default: 1.0
              // 📋 All Options: [double]
              magnification: 1.2,
              // 🏷️ looping: লুপিং পিকার হবে কি না
              // 🔹 Default: false
              // 📋 All Options: [bool]
              looping: false,
              // 🏷️ children: পিকারের আইটেম তালিকা
              // 🔹 Default: required
              // 📋 All Options: [List<Widget>]
              children: const <Widget>[
                Center(child: Text('Red')),
                Center(child: Text('Green')),
                Center(child: Text('Blue')),
                Center(child: Text('Gold')),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/*
================================================================================
🇧🇩 লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: CupertinoPicker)
================================================================================
📌 উইজেটটির অবস্থান:
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 CupertinoPicker ]

📌 CupertinoPicker-এর মূল কাজ ও ভূমিকা:
1. উদ্দেশ্য:
   - iOS-ধাঁচের spinning wheel picker তৈরি করে, যেখানে ব্যবহারকারী একটি item নির্বাচন করে।

2. প্যারামিটার ম্যাপিং:
   - itemExtent, children, onSelectedItemChanged, backgroundColor, useMagnifier, looping ইত্যাদি দিয়ে wheel picker-এর ভিজ্যুয়াল ও interaction behavior কন্ট্রোল করা হয়।
================================================================================
*/
