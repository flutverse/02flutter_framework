// File: 02.Feedback_Wrap.dart
import 'package:material_ui/material_ui.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    theme: ThemeData(colorSchemeSeed: Colors.teal),
    home: Scaffold(
      appBar: AppBar(
        title: const Text('02.Feedback Wrap Practice'),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: InkWell(
          onTap: () {
            Feedback.forTap(context);
          },
          child: const Padding(
            padding: EdgeInsets.all(24),
            child: Text('Tap feedback'),
          ),
        ),
      ),
    ),
  );
}

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
এই উদাহরণে Feedback API-এর মৌলিক ব্যবহার দেখানো হয়েছে।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
- Feedback class widget interaction-এর জন্য platform-standard sound/haptic feedback request এবং child-কে tap/long-press feedback behavior দিয়ে wrap করার helper দেয়।
- Callback trigger করে device/platform behavior পর্যবেক্ষণ করুন।

================================================================================
🇧🇩 3. LEARNING TOPIC – FEEDBACK
================================================================================
Feedback class widget interaction-এর জন্য platform-standard sound/haptic feedback request এবং child-কে tap/long-press feedback behavior দিয়ে wrap করার helper দেয়।

গুরুত্বপূর্ণ:
- Haptic ও system feedback platform/device অনুযায়ী ভিন্ন হতে পারে।
- Accessibility semantics শুধু visual label নয়; role, state ও action-ও সঠিকভাবে প্রকাশ করুন।
- RawGestureDetector low-level API; recognizer factory ও lifecycle সম্পর্কে ধারণা থাকা প্রয়োজন।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
Feedback:
- static Future<void> forTap(BuildContext context)
- static Future<void> forLongPress(BuildContext context)
- static GestureTapCallback wrapForTap(GestureTapCallback handler, BuildContext context)
- static GestureLongPressCallback wrapForLongPress(GestureLongPressCallback handler, BuildContext context)

প্রধান API:
- forTap(context): tap-এর জন্য platform feedback request।
- forLongPress(context): long-press-এর জন্য platform feedback request।
- wrapForTap(handler, context): tap handler-এর আগে platform feedback trigger করে callback return করে।
- wrapForLongPress(handler, context): long-press handler-এর আগে platform feedback trigger করে callback return করে।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- HapticFeedback: সরাসরি haptic request।
- InkWell: Material tap/press interaction ও ripple।
- GestureDetector: gesture recognition।
- SystemSound: system sound request।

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
- Feedback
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
