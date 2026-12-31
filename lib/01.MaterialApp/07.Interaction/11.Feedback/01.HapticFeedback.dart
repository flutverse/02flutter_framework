// File: 01.HapticFeedback.dart
import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    theme: ThemeData(colorSchemeSeed: Colors.teal),
    home: Scaffold(
      appBar: AppBar(
        title: const Text('01.HapticFeedback Practice'),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: IconButton(
          onPressed: () {
            HapticFeedback.lightImpact();
          },
          icon: const Icon(Icons.vibration),
          tooltip: 'Haptic feedback',
        ),
      ),
    ),
  );
}

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
এই উদাহরণে HapticFeedback API-এর মৌলিক ব্যবহার দেখানো হয়েছে।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
- HapticFeedback platform channel-এর মাধ্যমে device-এ haptic vibration feedback request পাঠায়। এটি Widget নয়; static asynchronous method ব্যবহার করা হয়।
- Callback trigger করে device/platform behavior পর্যবেক্ষণ করুন।

================================================================================
🇧🇩 3. LEARNING TOPIC – HAPTICFEEDBACK
================================================================================
HapticFeedback platform channel-এর মাধ্যমে device-এ haptic vibration feedback request পাঠায়। এটি Widget নয়; static asynchronous method ব্যবহার করা হয়।

গুরুত্বপূর্ণ:
- Haptic ও system feedback platform/device অনুযায়ী ভিন্ন হতে পারে।
- Accessibility semantics শুধু visual label নয়; role, state ও action-ও সঠিকভাবে প্রকাশ করুন।
- RawGestureDetector low-level API; recognizer factory ও lifecycle সম্পর্কে ধারণা থাকা প্রয়োজন।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
HapticFeedback:
- static Future<void> lightImpact()
- static Future<void> mediumImpact()
- static Future<void> heavyImpact()
- static Future<void> selectionClick()
- static Future<void> vibrate()

প্রধান API:
- lightImpact/mediumImpact/heavyImpact: বিভিন্ন impact strength-এর haptic request।
- selectionClick: selection change-এর জন্য subtle haptic request।
- vibrate: generic vibration request।
- প্রতিটি method Future<void> return করে; actual effect device/platform support ও system settings-এর উপর নির্ভর করতে পারে।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- Feedback: tap/long-press sound বা haptic feedback helper।
- SystemSound: platform system sound request।
- ServicesBinding: platform services access-এর ভিত্তি।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================
1. Supported device-এ callback trigger করে feedback পরীক্ষা করুন।
2. Accessibility Scanner/Screen Reader দিয়ে semantic label ও action পরীক্ষা করুন।
3. RawGestureDetector-এর বদলে GestureDetector যথেষ্ট কি না বিবেচনা করুন।
4. Platform behavior অনুপস্থিত হলে graceful fallback রাখুন।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================
- HapticFeedback
- BuildContext
- GestureDetector
- Semantics
- HapticFeedback
- GestureRecognizer

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================
1. Example-এর interaction-এ feedback যোগ করুন।
2. Screen reader-এ accessible description পরীক্ষা করুন।
3. একই behavior high-level ও low-level API দিয়ে তুলনা করুন।
4. বাস্তব application-এর একটি ছোট accessible interaction তৈরি করুন।
================================================================================
*/
