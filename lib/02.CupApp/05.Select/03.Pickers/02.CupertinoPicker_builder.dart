// File: 02.CupertinoPicker_builder.dart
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
          title: const Text('CupertinoPicker.builder'),
          // 🏷️ backgroundColor: অ্যাপ বারের রঙ
          // 🔹 Default: ThemeData.primaryColor
          // 📋 All Options: [Color?, null]
          backgroundColor: CupertinoColors.systemTeal,
          // 🏷️ foregroundColor: আইকন/টেক্সট রঙ
          // 🔹 Default: null
          // 📋 All Options: [Color?, null]
          foregroundColor: Colors.white,
        ),
        body: Center(
          child: SizedBox(
            height: 180,
            width: 220,
            child: CupertinoPicker.builder(
              // 🏷️ itemExtent: প্রতিটি আইটেমের উচ্চতা
              // 🔹 Default: required
              // 📋 All Options: [double]
              itemExtent: 44,
              // 🏷️ onSelectedItemChanged: নির্বাচিত আইটেম বদলে গেলে কলব্যাক
              // 🔹 Default: required
              // 📋 All Options: [ValueChanged<int>]
              onSelectedItemChanged: (value) {},
              // 🏷️ childCount: নির্মিত child-এর সংখ্যা
              // 🔹 Default: required
              // 📋 All Options: [int?]
              childCount: 12,
              // 🏷️ itemBuilder: প্রতিটি child তৈরি করার callback
              // 🔹 Default: required
              // 📋 All Options: [IndexedWidgetBuilder]
              itemBuilder: (context, index) {
                return Center(
                  child: Text(
                    '${index + 1}',
                    style: const TextStyle(
                      color: CupertinoColors.label,
                      fontSize: 20,
                    ),
                  ),
                );
              },
              // 🏷️ backgroundColor: পিকারের ব্যাকগ্রাউন্ড
              // 🔹 Default: null
              // 📋 All Options: [Color?, null]
              backgroundColor: CupertinoColors.systemGroupedBackground,
              // 🏷️ selectionOverlay: নির্বাচিত row-এর overlay
              // 🔹 Default: CupertinoPickerDefaultSelectionOverlay
              // 📋 All Options: [Widget?, null]
              selectionOverlay: const CupertinoPickerDefaultSelectionOverlay(
                capStartEdge: false,
                capEndEdge: false,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/*
================================================================================
🇧🇩 লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: CupertinoPicker.builder)
================================================================================
📌 উইজেটটির অবস্থান:
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 CupertinoPicker.builder ]

📌 CupertinoPicker.builder-এর মূল কাজ ও ভূমিকা:
1. উদ্দেশ্য:
   - ডাইনামিক data set দিয়ে wheel picker তৈরি করে, যেখানে item count অনেক বেশি বা runtime-এ তৈরি করা হয়।

2. প্যারামিটার ম্যাপিং:
   - itemBuilder, childCount, onSelectedItemChanged, itemExtent, selectionOverlay, backgroundColor ইত্যাদি দিয়ে dynamic list selection UI তৈরি করা হয়।
================================================================================
*/
