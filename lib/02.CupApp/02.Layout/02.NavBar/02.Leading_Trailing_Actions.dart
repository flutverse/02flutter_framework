// File: 02.Leading_Trailing_Actions.dart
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
        title: const Text('Leading & Trailing Actions'),
        backgroundColor: Colors.orange,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: SizedBox(
          width: 360,
          height: 620,
          child: CupertinoPageScaffold(
            navigationBar: CupertinoNavigationBar(
              // 🏷️ leading: বামদিকে back-button বা action
              // 🔹 Default: null
              // 📋 All Options: [Widget?, null]
              leading: CupertinoButton(
                padding: EdgeInsets.zero,
                onPressed: () {},
                child: const Icon(CupertinoIcons.chevron_back),
              ),
              // 🏷️ middle: কেন্দ্রের শিরোনাম
              // 🔹 Default: null
              // 📋 All Options: [Widget?, null]
              middle: const Text('Profile'),
              // 🏷️ trailing: ডানদিকে action group
              // 🔹 Default: null
              // 📋 All Options: [Widget?, null]
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  CupertinoButton(
                    padding: EdgeInsets.zero,
                    onPressed: () {},
                    child: const Icon(CupertinoIcons.search),
                  ),
                  const SizedBox(width: 8),
                  CupertinoButton(
                    padding: EdgeInsets.zero,
                    onPressed: () {},
                    child: const Icon(CupertinoIcons.ellipsis_circle),
                  ),
                ],
              ),
              // 🏷️ backgroundColor: ছোট action bar এর backdrop color
              // 🔹 Default: Color(0x00FFFFFF)
              // 📋 All Options: [Color?, null]
              backgroundColor: CupertinoColors.systemBackground.withValues(
                alpha: 0.9,
              ),
            ),
            child: const SafeArea(
              child: Center(
                child: Text(
                  'Actions on both ends',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
                ),
              ),
            ),
          ),
        ),
      ),
    ),
  );
}

/*
================================================================================
🇧🇩 লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: CupertinoNavigationBar)
================================================================================
📌 উইজেটটির অবস্থান:
   MaterialApp ➔ Scaffold ➔ AppBar ➔ Center ➔ SizedBox ➔ CupertinoPageScaffold ➔ CupertinoNavigationBar

📌 CupertinoNavigationBar-এর মূল কাজ ও ভূমিকা:
1. উদ্দেশ্য:
   - বাম ও ডান পাশে ডাইনামিক action widgets দিয়ে iOS-স্টাইল navigation controls তৈরি করে।

2. প্যারামিটার ম্যাপিং:
   - leading, middle, trailing তিনটি অংশের সমন্বয়ে navigation context তৈরী হয়; backgroundColor পুরো বারটির ভিজ্যুয়াল বেসিক স্টাইল নির্ধারণ করে।
================================================================================
*/
