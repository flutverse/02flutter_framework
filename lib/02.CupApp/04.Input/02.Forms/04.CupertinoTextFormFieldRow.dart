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
