// File: 03.CupertinoSearchTextField.dart
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = TextEditingController(text: 'iphone');

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          // 🏷️ title: অ্যাপ বারের শিরোনাম
          // 🔹 Default: null
          // 📋 All Options: [Widget?, null]
          title: const Text('CupertinoSearchTextField Practice'),
          // 🏷️ backgroundColor: অ্যাপ বারের রঙ
          // 🔹 Default: ThemeData.primaryColor
          // 📋 All Options: [Color?, null]
          backgroundColor: CupertinoColors.systemTeal,
          // 🏷️ foregroundColor: শিরোনাম ও আইকনের রঙ
          // 🔹 Default: null
          // 📋 All Options: [Color?, null]
          foregroundColor: Colors.white,
        ),
        body: Center(
          child: SizedBox(
            width: 340,
            child: CupertinoSearchTextField(
              // 🏷️ controller: সার্চ টেক্সট কন্ট্রোলার
              // 🔹 Default: null
              // 📋 All Options: [TextEditingController?, null]
              controller: controller,
              // 🏷️ placeholder: খালি অবস্থায় দেখানোর সার্চ টেক্সট
              // 🔹 Default: 'Search'
              // 📋 All Options: [String?, null]
              placeholder: 'Search products',
              // 🏷️ placeholderStyle: প্লেসহোল্ডার স্টাইল
              // 🔹 Default: CupertinoColors.secondaryLabel
              // 📋 All Options: [TextStyle?, null]
              placeholderStyle: const TextStyle(
                color: CupertinoColors.secondaryLabel,
                fontSize: 16,
              ),
              // 🏷️ style: সার্চ টেক্সটের মূল স্টাইল
              // 🔹 Default: CupertinoColors.secondaryLabel
              // 📋 All Options: [TextStyle?, null]
              style: const TextStyle(
                color: CupertinoColors.label,
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
              // 🏷️ backgroundColor: সার্চ বক্সের ব্যাকগ্রাউন্ড
              // 🔹 Default: CupertinoColors.tertiarySystemFill
              // 📋 All Options: [Color?, null]
              backgroundColor: CupertinoColors.tertiarySystemFill,
              // 🏷️ borderRadius: বক্সের কর্নার রেডিয়াস
              // 🔹 Default: 9px circular
              // 📋 All Options: [BorderRadius?, null]
              borderRadius: BorderRadius.circular(12),
              // 🏷️ padding: টেক্সটের অভ্যন্তরীণ স্পেসিং
              // 🔹 Default: EdgeInsetsDirectional.fromSTEB(5.5, 8, 5.5, 8)
              // 📋 All Options: [EdgeInsetsGeometry]
              padding: const EdgeInsetsDirectional.fromSTEB(10, 8, 10, 8),
              // 🏷️ itemColor: সার্চ/ক্লিয়ার আইকনের রঙ
              // 🔹 Default: CupertinoColors.secondaryLabel
              // 📋 All Options: [Color]
              itemColor: CupertinoColors.systemBlue,
              // 🏷️ itemSize: আইকনের আকার
              // 🔹 Default: 20.0
              // 📋 All Options: [double]
              itemSize: 18,
              // 🏷️ prefixInsets: prefix আইকনের ইন্সেট
              // 🔹 Default: EdgeInsetsDirectional.fromSTEB(6, 8, 0, 8)
              // 📋 All Options: [EdgeInsetsDirectional]
              prefixInsets: const EdgeInsetsDirectional.fromSTEB(10, 8, 0, 8),
              // 🏷️ suffixInsets: suffix আইকনের ইন্সেট
              // 🔹 Default: EdgeInsetsDirectional.fromSTEB(0, 8, 5, 8)
              // 📋 All Options: [EdgeInsetsDirectional]
              suffixInsets: const EdgeInsetsDirectional.fromSTEB(0, 8, 10, 8),
              // 🏷️ prefixIcon: সার্চ আইকন
              // 🔹 Default: Icon(CupertinoIcons.search)
              // 📋 All Options: [Widget]
              prefixIcon: const Icon(CupertinoIcons.search),
              // 🏷️ suffixIcon: ক্লিয়ার আইকন
              // 🔹 Default: Icon(CupertinoIcons.xmark_circle_fill)
              // 📋 All Options: [Widget]
              suffixIcon: const Icon(CupertinoIcons.xmark_circle_fill),
              // 🏷️ suffixMode: ক্লিয়ার আইকন কখন দেখাবে
              // 🔹 Default: OverlayVisibilityMode.editing
              // 📋 All Options: [OverlayVisibilityMode.editing, OverlayVisibilityMode.always, OverlayVisibilityMode.never, OverlayVisibilityMode.notEditing]
              suffixMode: OverlayVisibilityMode.editing,
              // 🏷️ keyboardType: সার্চ কী-বোর্ড প্রকার
              // 🔹 Default: TextInputType.text
              // 📋 All Options: [TextInputType]
              keyboardType: TextInputType.text,
              // 🏷️ autocorrect: অটোকরেক্ট
              // 🔹 Default: true
              // 📋 All Options: [bool]
              autocorrect: false,
              // 🏷️ autofocus: অটোফোকাস
              // 🔹 Default: false
              // 📋 All Options: [bool]
              autofocus: false,
              // 🏷️ enabled: সক্রিয় অবস্থা
              // 🔹 Default: null
              // 📋 All Options: [bool?, null]
              enabled: true,
              // 🏷️ cursorColor: কার্সারের রঙ
              // 🔹 Default: CupertinoTheme primaryColor
              // 📋 All Options: [Color?, null]
              cursorColor: CupertinoColors.systemTeal,
              // 🏷️ onChanged: সার্চ টেক্সট পরিবর্তন হলে
              // 🔹 Default: null
              // 📋 All Options: [ValueChanged<String>?, null]
              onChanged: (value) {},
              // 🏷️ onSubmitted: সার্চ সাবমিট হলে
              // 🔹 Default: null
              // 📋 All Options: [ValueChanged<String>?, null]
              onSubmitted: (value) {},
              // 🏷️ onTap: সার্চ বক্সে ট্যাপ হলে
              // 🔹 Default: null
              // 📋 All Options: [GestureTapCallback?, null]
              onTap: () {},
            ),
          ),
        ),
      ),
    );
  }
}

/*
================================================================================
🇧🇩 লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: CupertinoSearchTextField)
================================================================================
📌 উইজেটটির অবস্থান:
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 CupertinoSearchTextField ]

📌 CupertinoSearchTextField-এর মূল কাজ ও ভূমিকা:
1. উদ্দেশ্য:
   - iOS-ধাঁচের সার্চ বক্স তৈরি করে, যেখানে ডিফল্ট সার্চ আইকন, ক্লিয়ার বাটন ও iOS-ফিল্ড স্টাইল একত্রে থাকে।

2. প্যারামিটার ম্যাপিং:
   - placeholder, backgroundColor, prefixIcon, suffixMode, itemColor, borderRadius ইত্যাদি দিয়ে সার্চ UXকে দ্রুত, পরিষ্কার ও iOS-স্টাইলের সাজানো যায়।
================================================================================
*/
