// File: 01.CupertinoTextField.dart
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = TextEditingController(text: 'hello@example.com');

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          // 🏷️ title: অ্যাপ বারের শিরোনাম
          // 🔹 Default: null
          // 📋 All Options: [Widget?, null]
          title: const Text('CupertinoTextField Practice'),
          // 🏷️ backgroundColor: অ্যাপ বারের ব্যাকগ্রাউন্ড রঙ
          // 🔹 Default: ThemeData.primaryColor
          // 📋 All Options: [Color?, null]
          backgroundColor: CupertinoColors.systemBlue,
          // 🏷️ foregroundColor: শিরোনাম ও আইকনের রঙ
          // 🔹 Default: null
          // 📋 All Options: [Color?, null]
          foregroundColor: Colors.white,
        ),
        body: Center(
          child: SizedBox(
            width: 320,
            child: CupertinoTextField(
              // 🏷️ controller: টেক্সট ফিল্ডের বর্তমান vrijedি নিয়ন্ত্রণ করে
              // 🔹 Default: null
              // 📋 All Options: [TextEditingController?, null]
              controller: controller,
              // 🏷️ placeholder: খালি অবস্থায় দেখানোর হিন্ট টেক্সট
              // 🔹 Default: null
              // 📋 All Options: [String?, null]
              placeholder: 'Email or phone number',
              // 🏷️ placeholderStyle: প্লেসহোল্ডার টেক্সটের স্টাইল
              // 🔹 Default: CupertinoColors.placeholderText
              // 📋 All Options: [TextStyle?, null]
              placeholderStyle: const TextStyle(
                color: CupertinoColors.placeholderText,
                fontSize: 16,
              ),
              // 🏷️ clearButtonMode: ক্লিয়ার বাটন কখন দেখা হবে
              // 🔹 Default: OverlayVisibilityMode.never
              // 📋 All Options: [OverlayVisibilityMode.never, OverlayVisibilityMode.editing, OverlayVisibilityMode.always, OverlayVisibilityMode.notEditing]
              clearButtonMode: OverlayVisibilityMode.editing,
              // 🏷️ keyboardType: কী-বোর্ড টাইপ
              // 🔹 Default: TextInputType.text
              // 📋 All Options: [TextInputType.name, TextInputType.emailAddress, TextInputType.phone, TextInputType.number, TextInputType.text, ...]
              keyboardType: TextInputType.emailAddress,
              // 🏷️ textInputAction: কী-বোর্ডের একশন বাটন
              // 🔹 Default: null
              // 📋 All Options: [TextInputAction.done, TextInputAction.next, TextInputAction.search, TextInputAction.send, ...]
              textInputAction: TextInputAction.done,
              // 🏷️ textCapitalization: ইনপুটের অক্ষরের কেস
              // 🔹 Default: TextCapitalization.none
              // 📋 All Options: [TextCapitalization.none, TextCapitalization.words, TextCapitalization.sentences, TextCapitalization.characters]
              textCapitalization: TextCapitalization.none,
              // 🏷️ style: টেক্সটের মূল স্টাইল
              // 🔹 Default: DefaultTextStyle
              // 📋 All Options: [TextStyle?, null]
              style: const TextStyle(
                color: CupertinoColors.label,
                fontSize: 18,
                fontWeight: FontWeight.w500,
              ),
              // 🏷️ padding: ফিল্ডের অভ্যন্তরীণ দুরত্ব
              // 🔹 Default: EdgeInsets.all(7.0)
              // 📋 All Options: [EdgeInsetsGeometry]
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              // 🏷️ prefix: ফিল্ডের বাম পাশে আইকন বা উইজেট
              // 🔹 Default: null
              // 📋 All Options: [Widget?, null]
              prefix: const Icon(
                CupertinoIcons.mail_solid,
                color: CupertinoColors.systemBlue,
              ),
              // 🏷️ prefixMode: prefix আইকন কখন দেখাবে
              // 🔹 Default: OverlayVisibilityMode.always
              // 📋 All Options: [OverlayVisibilityMode.always, OverlayVisibilityMode.editing, OverlayVisibilityMode.never, OverlayVisibilityMode.notEditing]
              prefixMode: OverlayVisibilityMode.always,
              // 🏷️ decoration: ফিল্ডের বক্স ডেকোরেশন
              // 🔹 Default: default rounded border
              // 📋 All Options: [BoxDecoration?, null]
              decoration: BoxDecoration(
                color: CupertinoColors.secondarySystemFill,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: CupertinoColors.systemGrey4,
                  width: 1,
                ),
              ),
              // 🏷️ maxLength: সর্বাধিক অক্ষরের সংখ্যা
              // 🔹 Default: null
              // 📋 All Options: [int?, null]
              maxLength: 40,
              // 🏷️ autocorrect: অটোকরেক্ট সক্ষম/অক্ষম
              // 🔹 Default: true
              // 📋 All Options: [bool]
              autocorrect: false,
              // 🏷️ enableSuggestions: ইন্সট্যান্ট সাজেশন সক্রিয়
              // 🔹 Default: true
              // 📋 All Options: [bool]
              enableSuggestions: true,
              // 🏷️ cursorColor: কার্সারের রঙ
              // 🔹 Default: CupertinoTheme primaryColor
              // 📋 All Options: [Color?, null]
              cursorColor: CupertinoColors.systemBlue,
              // 🏷️ cursorHeight: কার্সারের উচ্চতা
              // 🔹 Default: null
              // 📋 All Options: [double?, null]
              cursorHeight: 22,
              // 🏷️ keyboardAppearance: কী-বোর্ডের আলো/অন্ধকার মোড
              // 🔹 Default: null
              // 📋 All Options: [Brightness?, null]
              keyboardAppearance: Brightness.light,
              // 🏷️ onChanged: টেক্সট পরিবর্তন হলে কলব্যাক
              // 🔹 Default: null
              // 📋 All Options: [ValueChanged<String>?, null]
              onChanged: (value) {},
              // 🏷️ onSubmitted: এন্টার/সাবমিট হলে কলব্যাক
              // 🔹 Default: null
              // 📋 All Options: [ValueChanged<String>?, null]
              onSubmitted: (value) {},
              // 🏷️ onTap: ফিল্ডে ক্লিক হলে কলব্যাক
              // 🔹 Default: null
              // 📋 All Options: [GestureTapCallback?, null]
              onTap: () {},
              // 🏷️ enabled: ফিল্ডটি সক্রিয় আছে কি না
              // 🔹 Default: true
              // 📋 All Options: [bool]
              enabled: true,
              // 🏷️ readOnly: শুধুমাত্র পড়ার জন্য কি না
              // 🔹 Default: false
              // 📋 All Options: [bool]
              readOnly: false,
              // 🏷️ autofillHints: অটো-ফিল/সুগারেশন প্রপস
              // 🔹 Default: const <String>[]
              // 📋 All Options: [Iterable<String>]
              autofillHints: const [AutofillHints.email],
              // 🏷️ scrollPadding: কী-বোর্ড খোলার সময় স্ক্রল প্যাডিং
              // 🔹 Default: EdgeInsets.all(20.0)
              // 📋 All Options: [EdgeInsets]
              scrollPadding: const EdgeInsets.all(20),
            ),
          ),
        ),
      ),
    );
  }
}

/*
================================================================================
🇧🇩 লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: CupertinoTextField)
================================================================================
📌 উইজেটটির অবস্থান:
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 CupertinoTextField ]

📌 CupertinoTextField-এর মূল কাজ ও ভূমিকা:
1. উদ্দেশ্য:
   - iOS-ধাঁচের একক-লাইন ইনপুট ফিল্ড তৈরি করে, যেখানে পাঠ্য লেখার জন্য কনটেইনার, প্লেসহোল্ডার ও কী-বোর্ড কনফিগারেশন একত্রে থাকে।

2. প্যারামিটার ম্যাপিং:
   - placeholder, style, keyboardType, maxLength, prefix, clearButtonMode ইত্যাদি ব্যবহার করে ইনপুটের আচরণ ও ভিজ্যুয়াল কনফিগারেশন সহজে নিয়ন্ত্রণ করা যায়।
================================================================================
*/

/*
================================================================================
🇧🇩 2. লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Topic: CupertinoTextField)
================================================================================

📌 উইজেটটির অবস্থান (Widget Hierarchy):
   CupertinoApp ➔ CupertinoPageScaffold ➔ ... ➔ [ 🎯 CupertinoTextField ]

📌 CupertinoTextField-এর মূল কাজ ও ভূমিকা (Purpose & Role):

1. উদ্দেশ্য (Purpose):
   - CupertinoTextField কী সমস্যা সমাধান করে এবং Flutter UI-তে কোথায় ব্যবহার হয় তা বোঝা।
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
   - CupertinoTextField-এর উদ্দেশ্য ও সঠিক ব্যবহারের ক্ষেত্র ব্যাখ্যা করতে পারা।
   - Section 1-এর runnable example থেকে গুরুত্বপূর্ণ configuration শনাক্ত করা।
   - Parent constraints, state এবং lifecycle-এর প্রভাব বুঝতে পারা।
   - বাস্তব responsive application-এ উপযুক্তভাবে ব্যবহার করতে পারা。

================================================================================
🇧🇩 3. CUPERTINOTEXTFIELD – API / CONFIGURATION REFERENCE
================================================================================

CupertinoTextField:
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
  // 14. clearButtonMode: এই ফাইলে ব্যবহৃত named argument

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
   - `CupertinoTextField`-এর মূল ব্যবহার এই ফাইলের Section 1-এর runnable example-এ দেখানো হয়েছে।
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
   - CupertinoTextField, TextEditingController, BuildContext, LayoutBuilder, StatefulWidget
   - Padding
   - SizedBox
   - Center
   - LayoutBuilder

📌 H. Practice Tasks:
   1. Section 1-এর উদাহরণটি রান করে CupertinoTextField-এর মূল কাজ নিজের ভাষায় লিখুন।
   2. Section 1-এ ব্যবহৃত প্রতিটি named argument আলাদা করে পরিবর্তন করুন।
   3. একই উদাহরণ ছোট ও বড় screen-এ পরীক্ষা করুন।
   4. উপযুক্ত parent widget দিয়ে nesting পরিবর্তন করে ফলাফল তুলনা করুন।
   5. Empty, long এবং boundary-case input দিয়ে পরীক্ষা করুন।
   6. প্রযোজ্য হলে state, callback বা controller lifecycle যাচাই করুন।
   7. বাস্তব application-এর একটি ছোট use case তৈরি করুন এবং accessibility/performance পরীক্ষা করুন।

================================================================================
*/
