// File: 02.InkWell.dart
import 'package:flutter/material.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    theme: ThemeData(colorSchemeSeed: Colors.teal),
    home: Scaffold(
      appBar: AppBar(
        title: const Text('02.InkWell Practice'),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Material(
          child: InkWell(
            onTap: () => debugPrint('InkWell tapped'),
            borderRadius: BorderRadius.circular(16),
            child: const Padding(
              padding: EdgeInsets.all(28),
              child: Text('Ripple tap'),
            ),
          ),
        ),
      ),
    ),
  );
}

/*
================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
- InkWell widget-এর মূল কাজ: Material ink splash ও tap/press interaction দেখায়। এটি Material ancestor-এর উপর আঁকে; তাই ripple দৃশ্যমান করতে Material widget বা Material surface প্রয়োজন।
- উদাহরণে callback ব্যবহার করে interaction-এর ফল debug console-এ দেখানো হয়েছে।

================================================================================
🇧🇩 3. LEARNING TOPIC – INKWELL
================================================================================
Material ink splash ও tap/press interaction দেখায়। এটি Material ancestor-এর উপর আঁকে; তাই ripple দৃশ্যমান করতে Material widget বা Material surface প্রয়োজন।

মনে রাখুন:
- InkWell নিজে layout-এর আকার নির্ধারণ করে না; child ও parent constraints অনুযায়ী layout হয়।
- Ink effect-এর ক্ষেত্রে Material ancestor গুরুত্বপূর্ণ।
- Raw pointer event এবং semantic gesture callback আলাদা স্তরের interaction API।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
InkWell({Key? key, Widget? child, GestureTapCallback? onTap, GestureTapCallback? onDoubleTap, GestureLongPressCallback? onLongPress, GestureTapDownCallback? onTapDown, GestureTapUpCallback? onTapUp, GestureTapCancelCallback? onTapCancel, GestureLongPressStartCallback? onLongPressStart, GestureLongPressMoveUpdateCallback? onLongPressMoveUpdate, GestureLongPressEndCallback? onLongPressEnd, GestureLongPressUpCallback? onLongPressUp, ValueChanged<bool>? onHover, ValueChanged<bool>? onFocusChange, BorderRadius? borderRadius, ShapeBorder? customBorder, Color? focusColor, Color? hoverColor, Color? highlightColor, Color? splashColor, InteractiveInkFeatureFactory? splashFactory, double? radius, bool? enableFeedback, bool excludeFromSemantics = false, FocusNode? focusNode, bool autofocus = false, WidgetStatesController? statesController, HitTestBehavior? hoverDuration, ...})

প্রধান parameter:
- child: InkWell-এর ভেতরের widget।
- onTap/onDoubleTap/onLongPress: সংশ্লিষ্ট gesture callback।
- borderRadius/customBorder: ink reaction-এর সীমানা।
- splashColor/highlightColor/hoverColor/focusColor: বিভিন্ন interaction state-এর রং।
- radius: splash-এর ব্যাসার্ধ।
- enableFeedback: haptic/sound feedback চালু রাখবে কি না।
- statesController: widget state observe/control করার controller।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- Material: ink feature আঁকার surface।
- GestureDetector: উচ্চস্তরের gesture recognition।
- PointerEvent: pointer event-এর base type।
- HitTestBehavior: pointer hit-test policy।
- WidgetStatesController: widget interaction state controller।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================
1. Callback-এ পাওয়া event/details-এর property print করে দেখুন।
2. Mouse, touch ও stylus input-এর পার্থক্য পরীক্ষা করুন।
3. Nested interaction-এর ক্ষেত্রে hit testing ও gesture resolution পর্যবেক্ষণ করুন।
4. Material ancestor সরিয়ে/যোগ করে ink effect তুলনা করুন (যেখানে প্রযোজ্য)।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================
- InkWell
- Material
- GestureDetector
- PointerEvent
- HitTestBehavior
- WidgetStatesController

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================
1. Example callback-এ event-এর আরও তথ্য দেখান।
2. Mouse ও touch input দিয়ে পরীক্ষা করুন।
3. Parent/child nesting বদলে hit-test ফলাফল পর্যবেক্ষণ করুন।
4. বাস্তব UI-তে একটি accessible interaction তৈরি করুন।

================================================================================
*/
