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

/*
================================================================================
🇧🇩 2. লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Topic: CupertinoSearchTextField)
================================================================================

📌 উইজেটটির অবস্থান (Widget Hierarchy):
   CupertinoApp ➔ CupertinoPageScaffold ➔ ... ➔ [ 🎯 CupertinoSearchTextField ]

📌 CupertinoSearchTextField-এর মূল কাজ ও ভূমিকা (Purpose & Role):

1. উদ্দেশ্য (Purpose):
   - CupertinoSearchTextField কী সমস্যা সমাধান করে এবং Flutter UI-তে কোথায় ব্যবহার হয় তা বোঝা।
   - প্রয়োজনীয় parent/child constraints, layout বা interaction-এর সঙ্গে এর সম্পর্ক বোঝা।
   - সাধারণ ব্যবহার, গুরুত্বপূর্ণ configuration এবং edge case শনাক্ত করা।

2. প্যারামিটার / কনফিগারেশন ম্যাপিং (Parameter Mapping):
   - `File`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `package`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `text`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `Default`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `Options`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `backgroundColor`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `foregroundColor`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `width`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `controller`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `placeholder`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `placeholderStyle`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `color`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।

3. প্রধান বৈশিষ্ট্য (Key Features):
   - API / configuration বোঝা
   - Parent-child relationship ও constraints
   - Layout, rendering অথবা interaction-এর প্রভাব
   - Responsive behavior ও edge-case handling
   - Accessibility এবং performance বিবেচনা

4. Child Relationship:
   - এটি Widget হলে child/children গ্রহণ করে কি না তা constructor অনুযায়ী নির্ধারিত হয়।
   - Helper, enum বা controller হলে নিজে Widget tree-তে child node তৈরি করে না।
   - Parent widget-এর মাধ্যমে UI tree-তে ব্যবহার করা হয়।

5. State Management:
   - নিজে stateful হলে controller/state lifecycle ও dispose করার নিয়ম মানতে হবে।
   - অন্যথায় parent state, callback বা controller-এর মাধ্যমে পরিবর্তন নিয়ন্ত্রণ করা হয়।

6. গুরুত্বপূর্ণ বিষয়:
   - Widget, helper class, enum এবং callback এক জিনিস নয়; সঠিক API category শনাক্ত করুন।
   - Default value ও null behavior Flutter SDK version অনুযায়ী যাচাই করুন।
   - Scroll/layout/animation/controller-সম্পর্কিত ক্ষেত্রে performance ও lifecycle গুরুত্বপূর্ণ।

📌 শেখার লক্ষ্য (Learning Objectives):
   - CupertinoSearchTextField-এর উদ্দেশ্য ও সঠিক ব্যবহারের ক্ষেত্র ব্যাখ্যা করতে পারা।
   - Section 1-এর runnable example থেকে গুরুত্বপূর্ণ configuration শনাক্ত করা।
   - Parent constraints, state এবং lifecycle-এর প্রভাব বুঝতে পারা।
   - বাস্তব responsive application-এ উপযুক্তভাবে ব্যবহার করতে পারা。

================================================================================
🇧🇩 3. CUPERTINOSEARCHTEXTFIELD – API / CONFIGURATION REFERENCE
================================================================================

CupertinoSearchTextField:
  // 1. File: এই ফাইলে ব্যবহৃত named argument
  // 2. package: এই ফাইলে ব্যবহৃত named argument
  // 3. text: এই ফাইলে ব্যবহৃত named argument
  // 4. Default: এই ফাইলে ব্যবহৃত named argument
  // 5. Options: এই ফাইলে ব্যবহৃত named argument
  // 6. backgroundColor: এই ফাইলে ব্যবহৃত named argument
  // 7. foregroundColor: এই ফাইলে ব্যবহৃত named argument
  // 8. width: এই ফাইলে ব্যবহৃত named argument
  // 9. controller: এই ফাইলে ব্যবহৃত named argument
  // 10. placeholder: এই ফাইলে ব্যবহৃত named argument
  // 11. placeholderStyle: এই ফাইলে ব্যবহৃত named argument
  // 12. color: এই ফাইলে ব্যবহৃত named argument
  // 13. fontSize: এই ফাইলে ব্যবহৃত named argument
  // 14. style: এই ফাইলে ব্যবহৃত named argument

  // নোট:
  // উপরের তালিকাটি এই ফাইলে শনাক্ত হওয়া configuration-কে নির্দেশ করে।
  // এটি Flutter SDK-এর সম্পূর্ণ constructor signature দাবি করে না।
  // Required positional arguments, inherited members এবং version-specific
  // parameters জানতে সংশ্লিষ্ট Flutter API documentation দেখুন।

================================================================================
🇧🇩 4. RELATED CONFIGURATION CLASS – TEXTEDITINGCONTROLLER
================================================================================

TextEditingController:
  // এই ফাইলে শনাক্ত companion/configuration type: TextEditingController
  // এর property set সংশ্লিষ্ট SDK class-এর উপর নির্ভরশীল।
  // সাধারণত style, behavior, controller, delegate বা theme class
  // মূল widget/topic-এর আচরণ কনফিগার করে।
  // Section 1-এ companion object থাকলে সেটির property-গুলো পরিবর্তন করে পরীক্ষা করুন。

================================================================================
🇧🇩 5. EXTRA LEARNING (ADDITIONAL PRACTICE)
================================================================================

📌 A. Basic use
   - `CupertinoSearchTextField`-এর মূল ব্যবহার এই ফাইলের Section 1-এর runnable example-এ দেখানো হয়েছে।
   - প্রথমে সেই উদাহরণে ব্যবহৃত minimum configuration দিয়ে শুরু করুন।

📌 B. Configuration practice
   - Section 1-এ ব্যবহৃত `File, package, text, Default, Options` configuration একবারে একটি করে পরিবর্তন করুন।
   - প্রতিটি পরিবর্তনের পর UI/layout/interaction-এর ফলাফল পর্যবেক্ষণ করুন।

📌 C. Parent-child / lifecycle practice
   - একই widget-কে `Padding`, `Center`, `SizedBox` বা উপযুক্ত parent-এর মধ্যে রেখে আচরণ তুলনা করুন।
   - Controller বা callback থাকলে lifecycle এবং rebuild পর্যবেক্ষণ করুন।

📌 D. Edge cases
   - ছোট ও বড় screen, empty content, দীর্ঘ content এবং nested layout-এ পরীক্ষা করুন।
   - Unbounded constraints, overflow এবং accessibility বিবেচনা করুন।

📌 G. Important Related Widgets / APIs:
   - CupertinoSearchTextField, TextEditingController, BuildContext, LayoutBuilder, StatefulWidget
   - Padding
   - SizedBox
   - Center
   - LayoutBuilder

📌 H. Practice Tasks:
   1. Section 1-এর উদাহরণটি রান করে CupertinoSearchTextField-এর মূল কাজ নিজের ভাষায় লিখুন।
   2. Section 1-এ ব্যবহৃত প্রতিটি named argument আলাদা করে পরিবর্তন করুন।
   3. একই উদাহরণ ছোট ও বড় screen-এ পরীক্ষা করুন।
   4. উপযুক্ত parent widget দিয়ে nesting পরিবর্তন করে ফলাফল তুলনা করুন।
   5. Empty, long এবং boundary-case input দিয়ে পরীক্ষা করুন।
   6. প্রযোজ্য হলে state, callback বা controller lifecycle যাচাই করুন।
   7. বাস্তব application-এর একটি ছোট use case তৈরি করুন এবং accessibility/performance পরীক্ষা করুন।

================================================================================
*/
