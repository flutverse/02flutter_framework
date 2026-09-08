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
