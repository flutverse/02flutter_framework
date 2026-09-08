// File: 04.CupertinoListTile_notched.dart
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
        title: const Text('Notched CupertinoListTile Practice'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: SizedBox(
          width: 360,
          child: CupertinoListTile.notched(
            // 🏷️ leading: Notes-style row-এর icon
            // 🔹 Default: null
            // 📋 All Options: [Widget বা null]
            leading: const Icon(CupertinoIcons.folder_fill),
            // 🏷️ title: notched row-এর মূল লেখা
            // 🔹 Default: required
            // 📋 All Options: [Widget]
            title: const Text('Project Notes'),
            // 🏷️ subtitle: অতিরিক্ত বর্ণনা
            // 🔹 Default: null
            // 📋 All Options: [Widget বা null]
            subtitle: const Text('Rounded leading notch'),
            // 🏷️ trailing: row-এর শেষ widget
            // 🔹 Default: null
            // 📋 All Options: [Widget বা null]
            trailing: const CupertinoListTileChevron(),
            // 🏷️ onTap: notched row action
            // 🔹 Default: null
            // 📋 All Options: [VoidCallback বা null]
            onTap: () {},
            // 🏷️ backgroundColor: row-এর normal background
            // 🔹 Default: systemBackground
            // 📋 All Options: [Color বা null]
            backgroundColor: CupertinoColors.secondarySystemGroupedBackground,
          ),
        ),
      ),
    ),
  );
}

/*
================================================================================
🇧🇩 আর্কিটেকচারাল সামারি (Learning Widget: CupertinoListTile.notched)
================================================================================
📌 উইজেট ট্রি:
   MaterialApp ➔ Scaffold ➔ AppBar ➔ Center ➔ SizedBox ➔ notched ListTile

📌 মূল উদ্দেশ্য:
   CupertinoListTile.notched constructor দিয়ে Notes/Reminders-সদৃশ rounded
   leading notch ও compact iOS row প্রদর্শন করা।

📌 প্যারামিটার ম্যাপিং:
   notched constructor একই title/subtitle/trailing composition রাখে, কিন্তু
   leading-এর shape ও spacing-এ Notes-style visual treatment যোগ করে।
================================================================================
*/
