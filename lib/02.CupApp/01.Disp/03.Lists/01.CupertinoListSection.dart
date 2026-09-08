// File: 01.CupertinoListSection.dart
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
        title: const Text('CupertinoListSection Practice'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: SizedBox(
          width: 360,
          child: CupertinoListSection(
            // 🏷️ header: section-এর শিরোনাম
            // 🔹 Default: null
            // 📋 All Options: [Widget বা null]
            header: const Text('ACCOUNT'),
            // 🏷️ footer: section-এর সহায়ক লেখা
            // 🔹 Default: null
            // 📋 All Options: [Widget বা null]
            footer: const Text('iOS-style edge-to-edge rows'),
            // 🏷️ hasLeading: divider-এর leading offset
            // 🔹 Default: true
            // 📋 All Options: [true বা false]
            hasLeading: true,
            // 🏷️ separatorColor: row divider-এর রং
            // 🔹 Default: null
            // 📋 All Options: [Color বা null]
            separatorColor: CupertinoColors.separator,
            // 🏷️ children: section-এর list rows
            // 🔹 Default: null; অন্তত একটি row প্রয়োজন
            // 📋 All Options: [List<Widget> বা null]
            children: [
              CupertinoListTile(
                // 🏷️ leading: row-এর বাম icon
                // 🔹 Default: null
                // 📋 All Options: [Widget বা null]
                leading: const Icon(CupertinoIcons.person_fill),
                // 🏷️ title: row-এর প্রধান লেখা
                // 🔹 Default: required
                // 📋 All Options: [Widget]
                title: const Text('Profile'),
                // 🏷️ trailing: row-এর ডান widget
                // 🔹 Default: null
                // 📋 All Options: [Widget বা null]
                trailing: const CupertinoListTileChevron(),
              ),
              CupertinoListTile(
                // 🏷️ leading: row-এর বাম icon
                // 🔹 Default: null
                // 📋 All Options: [Widget বা null]
                leading: const Icon(CupertinoIcons.lock_fill),
                // 🏷️ title: row-এর প্রধান লেখা
                // 🔹 Default: required
                // 📋 All Options: [Widget]
                title: const Text('Privacy'),
                // 🏷️ trailing: row-এর ডান widget
                // 🔹 Default: null
                // 📋 All Options: [Widget বা null]
                trailing: const CupertinoListTileChevron(),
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
🇧🇩 আর্কিটেকচারাল সামারি (Learning Widget: CupertinoListSection)
================================================================================
📌 উইজেট ট্রি:
   MaterialApp ➔ Scaffold ➔ AppBar ➔ Center ➔ SizedBox ➔ CupertinoListSection

📌 মূল উদ্দেশ্য:
   iOS Settings-এর মতো edge-to-edge list rows-কে header, footer এবং divider
   সহ একটি section-এ সাজানো।

📌 প্যারামিটার ম্যাপিং:
   header/footer section context দেয়, children row সংগ্রহ করে, hasLeading divider
   alignment ঠিক করে এবং separatorColor divider-এর রং নির্ধারণ করে।
================================================================================
*/
