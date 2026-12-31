// File: 04.Listener.dart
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
        title: const Text('04.Listener Practice'),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Listener(
          onPointerDown: (event) => debugPrint('Pointer down: ${event.localPosition}'),
          onPointerMove: (event) => debugPrint('Pointer move: ${event.delta}'),
          onPointerUp: (event) => debugPrint('Pointer up'),
          child: Container(
            width: 220,
            height: 120,
            color: Colors.teal,
            child: const Center(child: Text('Pointer')),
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
- Listener widget-এর মূল কাজ: Raw pointer event (down, move, up, cancel, signal) সরাসরি observe করে। এটি tap বা drag-এর মতো উচ্চস্তরের gesture interpret করে না।
- উদাহরণে callback ব্যবহার করে interaction-এর ফল debug console-এ দেখানো হয়েছে।

================================================================================
🇧🇩 3. LEARNING TOPIC – LISTENER
================================================================================
Raw pointer event (down, move, up, cancel, signal) সরাসরি observe করে। এটি tap বা drag-এর মতো উচ্চস্তরের gesture interpret করে না।

মনে রাখুন:
- Listener নিজে layout-এর আকার নির্ধারণ করে না; child ও parent constraints অনুযায়ী layout হয়।
- Ink effect-এর ক্ষেত্রে Material ancestor গুরুত্বপূর্ণ।
- Raw pointer event এবং semantic gesture callback আলাদা স্তরের interaction API।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
Listener({Key? key, Widget? child, PointerDownEventListener? onPointerDown, PointerMoveEventListener? onPointerMove, PointerUpEventListener? onPointerUp, PointerCancelEventListener? onPointerCancel, PointerSignalEventListener? onPointerSignal, PointerHoverEventListener? onPointerHover, PointerPanZoomStartEventListener? onPointerPanZoomStart, PointerPanZoomUpdateEventListener? onPointerPanZoomUpdate, PointerPanZoomEndEventListener? onPointerPanZoomEnd, HitTestBehavior behavior = HitTestBehavior.deferToChild, bool includeSemantics = true})

প্রধান parameter:
- onPointerDown/onPointerMove/onPointerUp/onPointerCancel: raw pointer lifecycle callback।
- onPointerSignal: scroll signal-সহ pointer signal পায়।
- onPointerHover: hover event পায়।
- behavior: pointer hit-test behavior।
- includeSemantics: child semantics tree-তে অন্তর্ভুক্ত থাকবে কি না।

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
- Listener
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
