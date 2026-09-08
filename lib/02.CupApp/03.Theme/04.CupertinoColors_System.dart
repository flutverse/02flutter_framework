// File: 04.CupertinoColors_System.dart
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
        // 🏷️ title: অ্যাপ বারের শিরোনাম
        // 🔹 Default: null
        // 📋 All Options: [Widget?, null]
        title: const Text('CupertinoColors System Practice'),
        // 🏷️ backgroundColor: অ্যাপ বারের ব্যাকগ্রাউন্ড
        // 🔹 Default: ThemeData.primaryColor
        // 📋 All Options: [Color?, null]
        backgroundColor: Colors.orange,
        // 🏷️ foregroundColor: শিরোনাম ও আইকনের রঙ
        // 🔹 Default: null
        // 📋 All Options: [Color?, null]
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Padding(
          // 🏷️ padding: কনটেইনারের চার পাশে স্পেস
          // 🔹 Default: EdgeInsets.zero
          // 📋 All Options: [EdgeInsetsGeometry]
          padding: const EdgeInsets.all(20),
          child: Wrap(
            spacing: 18,
            runSpacing: 18,
            children: <Widget>[
              _SystemColorChip(
                label: 'Blue',
                // 🏷️ color: প্রতীকী বক্সের রঙ
                // 🔹 Default: required
                // 📋 All Options: [Color]
                color: CupertinoColors.systemBlue,
              ),
              _SystemColorChip(
                label: 'Green',
                color: CupertinoColors.systemGreen,
              ),
              _SystemColorChip(label: 'Red', color: CupertinoColors.systemRed),
              _SystemColorChip(
                label: 'Orange',
                color: CupertinoColors.systemOrange,
              ),
              _SystemColorChip(
                label: 'Yellow',
                color: CupertinoColors.systemYellow,
              ),
              _SystemColorChip(
                label: 'Purple',
                color: CupertinoColors.systemPurple,
              ),
              _SystemColorChip(
                label: 'Pink',
                color: CupertinoColors.systemPink,
              ),
              _SystemColorChip(
                label: 'Teal',
                color: CupertinoColors.systemTeal,
              ),
              _SystemColorChip(
                label: 'Grey',
                color: CupertinoColors.systemGrey,
              ),
            ],
          ),
        ),
      ),
    ),
  );
}

class _SystemColorChip extends StatelessWidget {
  const _SystemColorChip({required this.label, required this.color});

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) => Column(
    mainAxisSize: MainAxisSize.min,
    children: <Widget>[
      Container(
        // 🏷️ width: বক্সের প্রস্থ
        // 🔹 Default: 0
        // 📋 All Options: [double]
        width: 58,
        // 🏷️ height: বক্সের উচ্চতা
        // 🔹 Default: 0
        // 📋 All Options: [double]
        height: 58,
        // 🏷️ decoration: বক্সের আকৃতি ও রঙ
        // 🔹 Default: null
        // 📋 All Options: [Decoration?]
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(16),
        ),
      ),
      const SizedBox(height: 8),
      Text(
        label,
        // 🏷️ style: লেবেল টেক্সটের স্টাইল
        // 🔹 Default: DefaultTextStyle
        // 📋 All Options: [TextStyle?, null]
        style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
      ),
    ],
  );
}

/*
================================================================================
🇧🇩 লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: CupertinoColors)
================================================================================
📌 উইজেট ট্রি:
   MaterialApp ➔ Scaffold ➔ AppBar + Center ➔ Wrap ➔ _SystemColorChip ➔ Container

📌 CupertinoColors-এর মূল কাজ ও ভূমিকা:
1. উদ্দেশ্য:
   - iOS-এর সিস্টেম-ভিত্তিক রঙের সেট প্রদান করে, যেমন blue, green, red, yellow ইত্যাদি।
2. প্যারামিটার ম্যাপিং:
   - color ফিল্ডের মাধ্যমে প্রতিটি chip-এ বিভিন্ন system color সেট করা হয়েছে।
================================================================================
*/
