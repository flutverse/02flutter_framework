// File: 03.CupertinoListTile.dart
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
        title: const Text('CupertinoListTile Practice'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: SizedBox(
          width: 360,
          child: CupertinoListTile(
            // 🏷️ leading: row-এর শুরুতে icon
            // 🔹 Default: null
            // 📋 All Options: [Widget বা null]
            leading: const Icon(CupertinoIcons.person_circle_fill),
            // 🏷️ title: row-এর মূল তথ্য
            // 🔹 Default: required
            // 📋 All Options: [Widget]
            title: const Text('Flutter Learner'),
            // 🏷️ subtitle: title-এর নিচের সহায়ক তথ্য
            // 🔹 Default: null
            // 📋 All Options: [Widget বা null]
            subtitle: const Text('Cupertino list row'),
            // 🏷️ additionalInfo: trailing-এর আগের তথ্য
            // 🔹 Default: null
            // 📋 All Options: [Widget বা null]
            additionalInfo: const Text('Active'),
            // 🏷️ trailing: row-এর একেবারে শেষে widget
            // 🔹 Default: null
            // 📋 All Options: [Widget বা null]
            trailing: const CupertinoListTileChevron(),
            // 🏷️ onTap: row tap callback
            // 🔹 Default: null
            // 📋 All Options: [VoidCallback বা null]
            onTap: () {},
            // 🏷️ backgroundColor: স্বাভাবিক row background
            // 🔹 Default: systemBackground
            // 📋 All Options: [Color বা null]
            backgroundColor: CupertinoColors.systemBackground,
          ),
        ),
      ),
    ),
  );
}

/*
================================================================================
🇧🇩 আর্কিটেকচারাল সামারি (Learning Widget: CupertinoListTile)
================================================================================
📌 উইজেট ট্রি:
   MaterialApp ➔ Scaffold ➔ AppBar ➔ Center ➔ SizedBox ➔ CupertinoListTile

📌 মূল উদ্দেশ্য:
   leading, title, subtitle, additionalInfo এবং trailing দিয়ে iOS-এর
   Settings-ধাঁচের একটি interactive row দেখানো।

📌 প্যারামিটার ম্যাপিং:
   title আবশ্যিক মূল তথ্য, onTap interaction দেয় এবং backgroundColor স্বাভাবিক
   অবস্থার row color নির্ধারণ করে।
================================================================================
*/
