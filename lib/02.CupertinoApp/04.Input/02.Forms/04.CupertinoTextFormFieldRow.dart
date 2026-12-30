// File: 04.CupertinoTextFormFieldRow.dart
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = TextEditingController(text: 'Rafi Karim');

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          // 🏷️ title: অ্যাপ বারের শিরোনাম
          // 🔹 Default: null
          // 📋 All Options: [Widget?, null]
          title: const Text('TextFormFieldRow Demo'),
          // 🏷️ backgroundColor: অ্যাপ বারের রঙ
          // 🔹 Default: ThemeData.primaryColor
          // 📋 All Options: [Color?, null]
          backgroundColor: CupertinoColors.systemGreen,
          // 🏷️ foregroundColor: বারের আইকন ও টেক্সটের রঙ
          // 🔹 Default: null
          // 📋 All Options: [Color?, null]
          foregroundColor: Colors.white,
        ),
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Form(
              child: CupertinoFormSection(
                header: const Text('Personal Details'),
                children: <Widget>[
                  CupertinoTextFormFieldRow(
                    // 🏷️ prefix: row-এর বাম পাশের লেবেল
                    // 🔹 Default: null
                    // 📋 All Options: [Widget?, null]
                    prefix: const Text('Name'),
                    // 🏷️ controller: text control
                    // 🔹 Default: null
                    // 📋 All Options: [TextEditingController?, null]
                    controller: controller,
                    // 🏷️ padding: row-এর অভ্যন্তরীণ স্পেসিং
                    // 🔹 Default: null
                    // 📋 All Options: [EdgeInsetsGeometry?, null]
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),
                    // 🏷️ placeholder: খালি অবস্থায় ডিফল্ট টেক্সট
                    // 🔹 Default: null
                    // 📋 All Options: [String?, null]
                    placeholder: 'Enter full name',
                    // 🏷️ placeholderStyle: প্লেসহোল্ডার স্টাইল
                    // 🔹 Default: CupertinoColors.placeholderText
                    // 📋 All Options: [TextStyle?, null]
                    placeholderStyle: const TextStyle(
                      color: CupertinoColors.placeholderText,
                      fontSize: 15,
                    ),
                    // 🏷️ keyboardType: কী-বোর্ড টাইপ
                    // 🔹 Default: null
                    // 📋 All Options: [TextInputType?, null]
                    keyboardType: TextInputType.name,
                    // 🏷️ textInputAction: keyboard action
                    // 🔹 Default: null
                    // 📋 All Options: [TextInputAction?, null]
                    textInputAction: TextInputAction.next,
                    // 🏷️ textCapitalization: অক্ষরের কেস
                    // 🔹 Default: TextCapitalization.none
                    // 📋 All Options: [TextCapitalization]
                    textCapitalization: TextCapitalization.words,
                    // 🏷️ style: ইনপুট টেক্সটের স্টাইল
                    // 🔹 Default: null
                    // 📋 All Options: [TextStyle?, null]
                    style: const TextStyle(
                      color: CupertinoColors.label,
                      fontSize: 17,
                    ),
                    // 🏷️ textAlign: টেক্সট সারিবদ্ধকরণ
                    // 🔹 Default: TextAlign.start
                    // 📋 All Options: [TextAlign.left, TextAlign.center, TextAlign.right, TextAlign.start, TextAlign.end]
                    textAlign: TextAlign.end,
                    // 🏷️ autofocus: ফিল্ডে শুরুতে ফোকাস
                    // 🔹 Default: false
                    // 📋 All Options: [bool]
                    autofocus: false,
                    // 🏷️ readOnly: শুধুমাত্র পড়ার জন্য
                    // 🔹 Default: false
                    // 📋 All Options: [bool]
                    readOnly: false,
                    // 🏷️ autocorrect: অটোকরেক্ট
                    // 🔹 Default: true
                    // 📋 All Options: [bool]
                    autocorrect: false,
                    // 🏷️ enableSuggestions: সাজেশন
                    // 🔹 Default: true
                    // 📋 All Options: [bool]
                    enableSuggestions: true,
                    // 🏷️ maxLength: সর্বোচ্চ অক্ষর
                    // 🔹 Default: null
                    // 📋 All Options: [int?, null]
                    maxLength: 30,
                    // 🏷️ onChanged: টেক্সট পরিবর্তন হলে
                    // 🔹 Default: null
                    // 📋 All Options: [ValueChanged<String>?, null]
                    onChanged: (value) {},
                    // 🏷️ onFieldSubmitted: submit হলে কলব্যাক
                    // 🔹 Default: null
                    // 📋 All Options: [ValueChanged<String>?, null]
                    onFieldSubmitted: (value) {},
                    // 🏷️ cursorColor: কার্সারের রঙ
                    // 🔹 Default: null
                    // 📋 All Options: [Color?, null]
                    cursorColor: CupertinoColors.systemGreen,
                    // 🏷️ keyboardAppearance: কী-বোর্ড মোড
                    // 🔹 Default: null
                    // 📋 All Options: [Brightness?, null]
                    keyboardAppearance: Brightness.light,
                    // 🏷️ validator: ফর্ম ভ্যালিডেশন
                    // 🔹 Default: null
                    // 📋 All Options: [FormFieldValidator<String>?, null]
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Name cannot be empty';
                      }
                      return null;
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/*
================================================================================
🇧🇩 লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: CupertinoTextFormFieldRow)
================================================================================
📌 উইজেটটির অবস্থান:
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 CupertinoTextFormFieldRow ]

📌 CupertinoTextFormFieldRow-এর মূল কাজ ও ভূমিকা:
1. উদ্দেশ্য:
   - iOS ফর্মে text input row তৈরি করে, যেখানে prefix label, validation, cursor styling, placeholder ও form validation একসাথে কাজ করে।

2. প্যারামিটার ম্যাপিং:
   - prefix, controller, placeholder, keyboardType, validator, onChanged, maxLength, cursorColor ইত্যাদি দিয়ে ফর্মের ইনপুট UXকে প্রোফেশনাল ও ব্যবহারবান্ধব করা যায়।
================================================================================
*/

/*
================================================================================
🇧🇩 2. লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Topic: CupertinoTextFormFieldRow)
================================================================================

📌 উইজেটটির অবস্থান (Widget Hierarchy):
   CupertinoApp ➔ CupertinoPageScaffold ➔ ... ➔ [ 🎯 CupertinoTextFormFieldRow ]

📌 CupertinoTextFormFieldRow-এর মূল কাজ ও ভূমিকা (Purpose & Role):

1. উদ্দেশ্য (Purpose):
   - CupertinoTextFormFieldRow কী সমস্যা সমাধান করে এবং Flutter UI-তে কোথায় ব্যবহার হয় তা বোঝা।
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
   - `padding`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `header`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `prefix`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `controller`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `horizontal`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।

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
   - CupertinoTextFormFieldRow-এর উদ্দেশ্য ও সঠিক ব্যবহারের ক্ষেত্র ব্যাখ্যা করতে পারা।
   - Section 1-এর runnable example থেকে গুরুত্বপূর্ণ configuration শনাক্ত করা।
   - Parent constraints, state এবং lifecycle-এর প্রভাব বুঝতে পারা।
   - বাস্তব responsive application-এ উপযুক্তভাবে ব্যবহার করতে পারা。

================================================================================
🇧🇩 3. CUPERTINOTEXTFORMFIELDROW – API / CONFIGURATION REFERENCE
================================================================================

CupertinoTextFormFieldRow:
  // 1. File: এই ফাইলে ব্যবহৃত named argument
  // 2. package: এই ফাইলে ব্যবহৃত named argument
  // 3. text: এই ফাইলে ব্যবহৃত named argument
  // 4. Default: এই ফাইলে ব্যবহৃত named argument
  // 5. Options: এই ফাইলে ব্যবহৃত named argument
  // 6. backgroundColor: এই ফাইলে ব্যবহৃত named argument
  // 7. foregroundColor: এই ফাইলে ব্যবহৃত named argument
  // 8. padding: এই ফাইলে ব্যবহৃত named argument
  // 9. header: এই ফাইলে ব্যবহৃত named argument
  // 10. prefix: এই ফাইলে ব্যবহৃত named argument
  // 11. controller: এই ফাইলে ব্যবহৃত named argument
  // 12. horizontal: এই ফাইলে ব্যবহৃত named argument
  // 13. vertical: এই ফাইলে ব্যবহৃত named argument
  // 14. placeholder: এই ফাইলে ব্যবহৃত named argument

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
   - `CupertinoTextFormFieldRow`-এর মূল ব্যবহার এই ফাইলের Section 1-এর runnable example-এ দেখানো হয়েছে।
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
   - CupertinoTextFormFieldRow, TextEditingController, BuildContext, LayoutBuilder, StatefulWidget
   - Padding
   - SizedBox
   - Center
   - LayoutBuilder

📌 H. Practice Tasks:
   1. Section 1-এর উদাহরণটি রান করে CupertinoTextFormFieldRow-এর মূল কাজ নিজের ভাষায় লিখুন।
   2. Section 1-এ ব্যবহৃত প্রতিটি named argument আলাদা করে পরিবর্তন করুন।
   3. একই উদাহরণ ছোট ও বড় screen-এ পরীক্ষা করুন।
   4. উপযুক্ত parent widget দিয়ে nesting পরিবর্তন করে ফলাফল তুলনা করুন।
   5. Empty, long এবং boundary-case input দিয়ে পরীক্ষা করুন।
   6. প্রযোজ্য হলে state, callback বা controller lifecycle যাচাই করুন।
   7. বাস্তব application-এর একটি ছোট use case তৈরি করুন এবং accessibility/performance পরীক্ষা করুন।

================================================================================
*/
