// File: 02.SF_Pro_SystemFonts.dart
import 'package:flutter/material.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Scaffold(
      appBar: AppBar(
        title: const Text('SF Pro / System Fonts Practice'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'SF Pro Text',
              // 🏷️ style: SF Pro text rendering style
              // 🔹 Default: ambient DefaultTextStyle
              // 📋 All Options: [TextStyle বা null]
              style: const TextStyle(
                // 🏷️ fontFamily: platform font family
                // 🔹 Default: inherited font family
                // 📋 All Options: [String বা null]
                fontFamily: '.SF Pro Text',
                // 🏷️ fontSize: অক্ষরের মাপ
                // 🔹 Default: 14.0
                // 📋 All Options: [double বা null]
                fontSize: 26,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'System UI fallback',
              // 🏷️ style: system font stack-এর style
              // 🔹 Default: ambient DefaultTextStyle
              // 📋 All Options: [TextStyle বা null]
              style: const TextStyle(
                // 🏷️ fontFamily: system family name
                // 🔹 Default: platform default
                // 📋 All Options: [String বা null]
                fontFamily: 'System',
                // 🏷️ fontFamilyFallback: বিকল্প font-এর তালিকা
                // 🔹 Default: null
                // 📋 All Options: [List<String> বা null]
                fontFamilyFallback: <String>['.SF Pro Text', 'Arial'],
                // 🏷️ fontSize: অক্ষরের মাপ
                // 🔹 Default: 14.0
                // 📋 All Options: [double বা null]
                fontSize: 20,
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

/*
================================================================================
🇧🇩 আর্কিটেকচারাল সামারি (Learning Widget: SF Pro/System Fonts)
================================================================================
📌 উইজেট ট্রি:
   MaterialApp ➔ Scaffold ➔ AppBar ➔ Center ➔ Column ➔ Text

📌 মূল উদ্দেশ্য:
   iOS-এর .SF Pro Text family এবং System family দেখানো। নির্দিষ্ট font না
   পেলে fontFamilyFallback platform-সমর্থিত বিকল্প ব্যবহার করে।

📌 প্যারামিটার ম্যাপিং:
   TextStyle-এর fontFamily, fontFamilyFallback ও fontSize অক্ষরের family,
   fallback এবং visual scale নিয়ন্ত্রণ করে।
================================================================================
*/
