// File: 02.CupertinoTextField_borderless.dart
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = TextEditingController(text: '');

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          // 🏷️ title: অ্যাপ বারের শিরোনাম
          // 🔹 Default: null
          // 📋 All Options: [Widget?, null]
          title: const Text('Borderless TextField'),
          // 🏷️ backgroundColor: বারের বেস রঙ
          // 🔹 Default: ThemeData.primaryColor
          // 📋 All Options: [Color?, null]
          backgroundColor: CupertinoColors.systemIndigo,
          // 🏷️ foregroundColor: টেক্সট ও আইকনের রঙ
          // 🔹 Default: null
          // 📋 All Options: [Color?, null]
          foregroundColor: Colors.white,
        ),
        body: Center(
          child: Container(
            width: 330,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: CupertinoColors.systemGroupedBackground,
              borderRadius: BorderRadius.circular(18),
            ),
            child: CupertinoTextField.borderless(
              // 🏷️ controller: টেক্সটের কন্ট্রোলার
              // 🔹 Default: null
              // 📋 All Options: [TextEditingController?, null]
              controller: controller,
              // 🏷️ placeholder: খালি ফিল্ডে ডেমো টেক্সট
              // 🔹 Default: null
              // 📋 All Options: [String?, null]
              placeholder: 'Search notes...',
              // 🏷️ placeholderStyle: হিন্টের ভিজ্যুয়াল স্টাইল
              // 🔹 Default: default placeholder style
              // 📋 All Options: [TextStyle?, null]
              placeholderStyle: const TextStyle(
                color: CupertinoColors.placeholderText,
                fontSize: 16,
              ),
              // 🏷️ padding: অভ্যন্তরীণ স্পেসিং
              // 🔹 Default: EdgeInsets.zero
              // 📋 All Options: [EdgeInsetsGeometry]
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              // 🏷️ prefix: বাম পাশে কাস্টম আইকন
              // 🔹 Default: null
              // 📋 All Options: [Widget?, null]
              prefix: const Icon(
                CupertinoIcons.search,
                color: CupertinoColors.systemIndigo,
              ),
              // 🏷️ suffix: ডান পাশে ক্লিয়ার/একশন আইকন
              // 🔹 Default: null
              // 📋 All Options: [Widget?, null]
              suffix: const Icon(
                CupertinoIcons.xmark_circle_fill,
                color: CupertinoColors.systemGrey,
              ),
              // 🏷️ suffixMode: suffix কখন দেখাবে
              // 🔹 Default: OverlayVisibilityMode.always
              // 📋 All Options: [OverlayVisibilityMode.always, OverlayVisibilityMode.editing, OverlayVisibilityMode.notEditing, OverlayVisibilityMode.never]
              suffixMode: OverlayVisibilityMode.editing,
              // 🏷️ keyboardType: কী-বোর্ড প্রকার
              // 🔹 Default: TextInputType.text
              // 📋 All Options: [TextInputType]
              keyboardType: TextInputType.text,
              // 🏷️ textInputAction: virtual keyboard action
              // 🔹 Default: null
              // 📋 All Options: [TextInputAction?, null]
              textInputAction: TextInputAction.search,
              // 🏷️ style: ইনপুট টেক্সটের স্টাইল
              // 🔹 Default: default Cupertino text style
              // 📋 All Options: [TextStyle?, null]
              style: const TextStyle(
                color: CupertinoColors.label,
                fontSize: 18,
                fontWeight: FontWeight.w500,
              ),
              // 🏷️ autocorrect: অটোকরেক্ট সক্রিয়
              // 🔹 Default: true
              // 📋 All Options: [bool]
              autocorrect: false,
              // 🏷️ enableSuggestions: সাজেশন সক্রিয়
              // 🔹 Default: true
              // 📋 All Options: [bool]
              enableSuggestions: true,
              // 🏷️ cursorColor: কার্সারের রঙ
              // 🔹 Default: CupertinoTheme primaryColor
              // 📋 All Options: [Color?, null]
              cursorColor: CupertinoColors.systemIndigo,
              // 🏷️ maxLength: সর্বোচ্চ অক্ষর
              // 🔹 Default: null
              // 📋 All Options: [int?, null]
              maxLength: 30,
              // 🏷️ onChanged: মান পরিবর্তন হলে কলব্যাক
              // 🔹 Default: null
              // 📋 All Options: [ValueChanged<String>?, null]
              onChanged: (value) {},
              // 🏷️ onSubmitted: সাবমিট হলে কলব্যাক
              // 🔹 Default: null
              // 📋 All Options: [ValueChanged<String>?, null]
              onSubmitted: (value) {},
              // 🏷️ onTap: ফিল্ডে টাচ হলে কলব্যাক
              // 🔹 Default: null
              // 📋 All Options: [GestureTapCallback?, null]
              onTap: () {},
              // 🏷️ enabled: ইনপুট সক্রিয় আছে কি না
              // 🔹 Default: true
              // 📋 All Options: [bool]
              enabled: true,
              // 🏷️ readOnly: শুধুমাত্র পাঠযোগ্য
              // 🔹 Default: false
              // 📋 All Options: [bool]
              readOnly: false,
            ),
          ),
        ),
      ),
    );
  }
}

/*
================================================================================
🇧🇩 লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: CupertinoTextField.borderless)
================================================================================
📌 উইজেটটির অবস্থান:
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 CupertinoTextField.borderless ]

📌 CupertinoTextField.borderless-এর মূল কাজ ও ভূমিকা:
1. উদ্দেশ্য:
   - কোনো কনটেইনার বর্ডার না রেখে iOS স্টাইলের নির্বিঘ্ন ইনপুট ফিল্ড তৈরি করে, বিশেষত সার্চ, ফিল্টার ও মিনি-ফর্ম UI-তে ব্যবহার করা হয়।

2. প্যারামিটার ম্যাপিং:
   - placeholder, prefix, suffix, suffixMode, keyboardType, onSubmitted ইত্যাদি দিয়ে সার্চ ও ফর্ম UXকে কম-অবজেক্ট, আরও ন্যারেটিভ iOS স্টাইলের করে তোলা যায়।
================================================================================
*/
