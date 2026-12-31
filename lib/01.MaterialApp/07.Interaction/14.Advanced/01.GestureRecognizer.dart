// File: 01.GestureRecognizer.dart
import 'package:material_ui/material_ui.dart';
import 'package:flutter/gestures.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    theme: ThemeData(colorSchemeSeed: Colors.teal),
    home: Scaffold(
      appBar: AppBar(
        title: const Text('01.GestureRecognizer Practice'),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: RawGestureDetector(
          gestures: <Type, GestureRecognizerFactory>{
            TapGestureRecognizer:
                GestureRecognizerFactoryWithHandlers<TapGestureRecognizer>(
                  () => TapGestureRecognizer(),
                  (instance) {
                    instance.onTap = () => debugPrint('Raw tap recognizer activated');
                  },
                ),
          },
          child: const Padding(
            padding: EdgeInsets.all(24),
            child: Text('Raw gesture'),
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
এই উদাহরণে GestureRecognizer API-এর মৌলিক ব্যবহার দেখানো হয়েছে।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
- GestureRecognizer হলো Flutter gesture recognition-এর ভিত্তিগত API। RawGestureDetector-এর মাধ্যমে recognizer factory register করে custom gesture handling করা যায়। সাধারণ tap/drag-এর জন্য GestureDetector বেশি সহজ।
- Callback trigger করে device/platform behavior পর্যবেক্ষণ করুন।

================================================================================
🇧🇩 3. LEARNING TOPIC – GESTURERECOGNIZER
================================================================================
GestureRecognizer হলো Flutter gesture recognition-এর ভিত্তিগত API। RawGestureDetector-এর মাধ্যমে recognizer factory register করে custom gesture handling করা যায়। সাধারণ tap/drag-এর জন্য GestureDetector বেশি সহজ।

গুরুত্বপূর্ণ:
- Haptic ও system feedback platform/device অনুযায়ী ভিন্ন হতে পারে।
- Accessibility semantics শুধু visual label নয়; role, state ও action-ও সঠিকভাবে প্রকাশ করুন।
- RawGestureDetector low-level API; recognizer factory ও lifecycle সম্পর্কে ধারণা থাকা প্রয়োজন।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
abstract class GestureRecognizer extends GestureArenaMember:
- addPointer(PointerDownEvent event)
- addPointerPanZoom(PointerPanZoomStartEvent event)
- dispose()
- rejectGesture(int pointer)
- acceptGesture(int pointer)

RawGestureDetector({
  Key? key, Widget? child,
  required Map<Type, GestureRecognizerFactory> gestures,
  bool excludeFromSemantics = false,
  HitTestBehavior behavior = HitTestBehavior.deferToChild,
  bool? semantics,
})

প্রধান API:
- gestures: recognizer Type থেকে GestureRecognizerFactory mapping।
- GestureRecognizerFactoryWithHandlers<T>: recognizer তৈরি ও configure করে।
- TapGestureRecognizer: tap recognition; onTap callback configure করা যায়।
- behavior: hit-test behavior।
- excludeFromSemantics: recognizer-এর semantics বাদ দেবে কি না।
- recognizer dispose ও pointer lifecycle সঠিকভাবে framework-কে manage করতে দিন।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- GestureArenaManager: competing recognizer resolve করে।
- GestureArenaMember: arena participant contract।
- TapGestureRecognizer: tap recognizer।
- PanGestureRecognizer: pan recognizer।
- LongPressGestureRecognizer: long-press recognizer।
- GestureDetector: common gesture-এর high-level wrapper।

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
- GestureRecognizer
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
