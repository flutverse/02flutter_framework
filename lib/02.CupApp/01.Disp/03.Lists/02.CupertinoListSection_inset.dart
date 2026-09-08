// File: 02.CupertinoListSection_inset.dart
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
        title: const Text('Inset Grouped Section Practice'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: SizedBox(
          width: 360,
          child: CupertinoListSection.insetGrouped(
            // 🏷️ header: inset section-এর label
            // 🔹 Default: null
            // 📋 All Options: [Widget বা null]
            header: const Text('PREFERENCES'),
            // 🏷️ footer: inset section-এর ব্যাখ্যা
            // 🔹 Default: null
            // 📋 All Options: [Widget বা null]
            footer: const Text('Rounded grouped appearance'),
            // 🏷️ hasLeading: divider-এর leading offset
            // 🔹 Default: true
            // 📋 All Options: [true বা false]
            hasLeading: false,
            // 🏷️ backgroundColor: section-এর পেছনের রং
            // 🔹 Default: CupertinoColors.systemGroupedBackground
            // 📋 All Options: [Color]
            backgroundColor: CupertinoColors.systemGroupedBackground,
            // 🏷️ children: inset-এর rows
            // 🔹 Default: null; অন্তত একটি row প্রয়োজন
            // 📋 All Options: [List<Widget> বা null]
            children: [
              CupertinoListTile(
                // 🏷️ title: row-এর প্রধান লেখা
                // 🔹 Default: required
                // 📋 All Options: [Widget]
                title: const Text('Notifications'),
                // 🏷️ trailing: row-এর ডান widget
                // 🔹 Default: null
                // 📋 All Options: [Widget বা null]
                trailing: const Icon(CupertinoIcons.chevron_right),
              ),
              CupertinoListTile(
                // 🏷️ title: row-এর প্রধান লেখা
                // 🔹 Default: required
                // 📋 All Options: [Widget]
                title: const Text('Appearance'),
                // 🏷️ trailing: row-এর ডান widget
                // 🔹 Default: null
                // 📋 All Options: [Widget বা null]
                trailing: const Icon(CupertinoIcons.chevron_right),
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
🇧🇩 আর্কিটেকচারাল সামারি (Learning Widget: CupertinoListSection.insetGrouped)
================================================================================
📌 উইজেট ট্রি:
   MaterialApp ➔ Scaffold ➔ AppBar ➔ Center ➔ SizedBox ➔ insetGrouped section

📌 মূল উদ্দেশ্য:
   Notes বা Reminders-এর মতো rounded, padded এবং grouped iOS list section
   তৈরি করা।

📌 প্যারামিটার ম্যাপিং:
   insetGrouped constructor নিজেই rounded decoration ও margin দেয়; header/footer
   context দেয়, children rows নেয় এবং hasLeading divider alignment নিয়ন্ত্রণ করে।
================================================================================
*/
