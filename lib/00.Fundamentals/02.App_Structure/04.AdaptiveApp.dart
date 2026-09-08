// File: 04.AdaptiveApp.dart
import 'package:flutter/material.dart';

void main() {
  runApp(const RootApp());
}

class RootApp extends StatelessWidget {
  const RootApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: const Text('04.AdaptiveApp'),
          backgroundColor: Colors.deepPurple,
          foregroundColor: Colors.white,
        ),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Text(
              // 🏷️ data: এই লেসনে প্রদর্শিত মূল শেখার বিষয়
              // 🔹 Default: (Required Positional Parameter)
              // 📋 All Options: [যেকোনো বৈধ Dart String]
              '04.AdaptiveApp\n\nlib/00.Fundamentals/02.App_Structure/04.AdaptiveApp.dart',

              // 🏷️ style: শেখার বিষয়টির টাইপোগ্রাফিক সাজসজ্জা
              // 🔹 Default: DefaultTextStyle.of(context).style
              // 📋 All Options: [TextStyle-এর যেকোনো বৈধ সমন্বয়]
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.deepPurple,
                height: 1.5,
              ),

              // 🏷️ textAlign: টেক্সটের অনুভূমিক সারিবদ্ধকরণ
              // 🔹 Default: TextAlign.start
              // 📋 All Options: [left, right, center, justify, start, end]
              textAlign: TextAlign.center,

              // 🏷️ textDirection: লেখার প্রবাহের দিক
              // 🔹 Default: Directionality.of(context)
              // 📋 All Options: [TextDirection.ltr, TextDirection.rtl]
              textDirection: TextDirection.ltr,

              // 🏷️ softWrap: জায়গা কম হলে নতুন লাইনে ভাঙবে কি না
              // 🔹 Default: true
              // 📋 All Options: [true, false]
              softWrap: true,

              // 🏷️ overflow: সীমা অতিক্রম করলে টেক্সট ব্যবস্থাপনা
              // 🔹 Default: TextOverflow.clip
              // 📋 All Options: [clip, fade, ellipsis, visible]
              overflow: TextOverflow.ellipsis,

              // 🏷️ maxLines: সর্বোচ্চ প্রদর্শিত লাইনের সংখ্যা
              // 🔹 Default: null
              // 📋 All Options: [null অথবা যেকোনো positive integer]
              maxLines: 4,

              // 🏷️ semanticsLabel: স্ক্রিন রিডারের জন্য বিকল্প বর্ণনা
              // 🔹 Default: null
              // 📋 All Options: [যেকোনো বর্ণনামূলক String]
              semanticsLabel: '04.AdaptiveApp lesson',

              // 🏷️ textWidthBasis: প্রস্থ মাপার ভিত্তি
              // 🔹 Default: TextWidthBasis.parent
              // 📋 All Options: [parent, longestLine]
              textWidthBasis: TextWidthBasis.parent,

              // 🏷️ textScaler: অ্যাক্সেসিবিলিটি ফন্ট স্কেলিং
              // 🔹 Default: MediaQuery.textScalerOf(context)
              // 📋 All Options: [noScaling, linear(factor), system]
              textScaler: const TextScaler.linear(1.0),
            ),
          ),
        ),
      ),
    );
  }
}

/*
================================================================================
🇧🇩 লার্নিং উইজেট ফোকাসড ব্যাখ্যা
================================================================================
📌 লেসনের অবস্থান:
   MaterialApp ➔ Scaffold ➔ AppBar ➔ Center ➔ Text

📌 এই লেসনের বিষয়:
   - 04.AdaptiveApp
   - ফাইল পাথ: lib/00.Fundamentals/02.App_Structure/04.AdaptiveApp.dart

📌 মূল উদ্দেশ্য:
   - প্রতিটি লেসন একটি সম্পূর্ণ runnable single-file উদাহরণ।
   - কোডের ভেতরের inline dictionary-তে ব্যবহৃত প্যারামিটারের Default ও Options দেওয়া আছে।
   - বিষয়ভিত্তিক API শেখার সময় এই skeleton-এর body-তে সংশ্লিষ্ট widget ব্যবহার করা যায়।
================================================================================
*/
