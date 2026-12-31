import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const KIsWebPracticeApp());

class KIsWebPracticeApp extends StatelessWidget {
  const KIsWebPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('kIsWeb Practice')),
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('Is Web: $kIsWeb'),
              Text('Target platform: ${defaultTargetPlatform.name}'),
              const SizedBox(height: 16),
              if (kIsWeb)
                const Text('Web-specific content')
              else
                const Text('Native application content'),
            ],
          ),
        ),
      ),
    );
  }
}

/*
================================================================================
🇧🇩 2. KISWEB – CONCEPT
================================================================================

📌 kIsWeb-এর কাজ:
   - Application Web-এর জন্য compile হয়েছে কি না জানায়।
   - এটি bool compile-time constant।
   - Web-only UI, plugin feature বা platform-specific behavior নির্বাচন করতে ব্যবহার হয়।

📌 এটি Widget নয়:
   - kIsWeb হলো foundation library-এর top-level constant।
   - এটি নিজে Widget tree বা state তৈরি করে না।

📌 গুরুত্বপূর্ণ পার্থক্য:
   1. kIsWeb
      - App Web target-এর জন্য compile হয়েছে কি না জানায়।

   2. defaultTargetPlatform
      - Flutter framework কোন TargetPlatform-এ চলছে তা জানায়।
      - Web-এ browser যে platform-এ চলছে, সেটি অনুযায়ী value দেয়।

   3. dart:io Platform
      - Native OS information দেয়।
      - Web-compatible file-এ সরাসরি dart:io import করা যায় না।

📌 শেখার লক্ষ্য:
   - Web target শনাক্ত করা।
   - kIsWeb ও defaultTargetPlatform-এর পার্থক্য বোঝা।
   - Web ও native code separation-এর প্রয়োজন বোঝা।

================================================================================
🇧🇩 3. KISWEB – API REFERENCE
================================================================================

📌 kIsWeb

const bool kIsWeb

   - Library: package:flutter/foundation.dart
   - Type: bool
   - Value:
       true  → application Web-এর জন্য compile হয়েছে।
       false → application Web-এর জন্য compile হয়নি।
   - এটি compile-time constant; runtime parameter নয়।

📌 Basic usage:

if (kIsWeb) {
  // Web-specific behavior
} else {
  // Non-web behavior
}

================================================================================
🇧🇩 4. KISWEB VS OTHER PLATFORM APIs
================================================================================

1. kIsWeb
   - Web build শনাক্ত করে।
   - Web/native branch নির্বাচন করার জন্য ব্যবহার করো।

2. defaultTargetPlatform
   - Current Flutter target platform ফেরত দেয়।
   - Web-এ browser platform অনুযায়ী TargetPlatform দেয়।
   - Test environment-এ default value Android হতে পারে।

3. Theme.of(context).platform
   - Material widget-এর platform-adaptive style/behavior জানতে ব্যবহার করো।
   - ThemeData.platform দিয়ে override করা যায়।

4. dart:io Platform
   - Native OS API-এর জন্য ব্যবহার করো।
   - Web build-এ সরাসরি import করলে compile সমস্যা হতে পারে।

📌 Important:
   - শুধু if (kIsWeb) লিখে dart:io import নিরাপদ করা যায় না।
   - Import compile time-এ resolve হয়।
   - Shared web/native source-এ native-only API দরকার হলে conditional import বা
     platform interface/plugin ব্যবহার করো।

📌 Related:
   - defaultTargetPlatform
   - TargetPlatform
   - ThemeData.platform
   - dart:io Platform

================================================================================
🇧🇩 5. EXTRA LEARNING AND PRACTICE
================================================================================

📌 A. Web-only UI

if (kIsWeb) {
  return const Text('Web version');
}

📌 B. Native-only UI

if (!kIsWeb) {
  return const Text('Native version');
}

📌 C. Web plus target platform

if (kIsWeb) {
  final browserPlatform = defaultTargetPlatform;
  debugPrint('Web browser platform: $browserPlatform');
}

📌 D. Plugin feature guard

if (!kIsWeb) {
  // Native-only plugin feature.
}

📌 Practice Tasks:
   1. Web build-এ kIsWeb-এর value দেখাও।
   2. Android/iOS build-এ value তুলনা করো।
   3. Web-only message এবং native-only message দেখাও।
   4. kIsWeb ও defaultTargetPlatform একসঙ্গে ব্যবহার করো।
   5. Web-compatible shared file থেকে dart:io import সরিয়ে conditional import pattern
      নিয়ে অনুশীলন করো।

================================================================================
*/
