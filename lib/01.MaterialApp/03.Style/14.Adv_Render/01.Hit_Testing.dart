import 'package:material_ui/material_ui.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const HitTestingPracticeApp());

class HitTestingPracticeApp extends StatelessWidget {
  const HitTestingPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('Hit Testing Practice')),
        body: Center(
          child: Listener(
            behavior: HitTestBehavior.opaque,
            onPointerDown: (event) {
              debugPrint(
                'Pointer down at: ${event.localPosition}',
              );
            },
            onPointerUp: (event) {
              debugPrint('Pointer up');
            },
            child: Container(
              width: 240,
              height: 140,
              color: Colors.transparent,
              alignment: Alignment.center,
              child: const Text('Tap anywhere in this area'),
            ),
          ),
        ),
      ),
    );
  }
}

/*
================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================

1. Listener pointer events directly receive pointer down/up events।
2. behavior: HitTestBehavior.opaque পুরো rectangular bounds-কে hit-test target করে।
3. Container transparent হলেও pointer hit গ্রহণ করে।
4. onPointerDown event-এর localPosition child coordinate-এ pointer location দেয়।
5. Hit testing pointer event-এর target path তৈরি করে।
6. Gesture recognition hit testing-এর পরে gesture arena-তে পরিচালিত হয়।

================================================================================
🇧🇩 3. LEARNING TOPIC – HIT TESTING
================================================================================

📌 Hit Testing কী?
   - Pointer event screen-এর কোন RenderObject/Widget subtree-তে পৌঁছাবে তা নির্ধারণের process।
   - Pointer down-এর সময় framework Render Tree traverse করে HitTestResult path তৈরি করে।
   - পরে pointer events ওই hit-test path-এর targets-এ dispatch হয়।

📌 Hit testing flow:
   1. Pointer screen position-এ down হয়।
   2. RenderView থেকে RenderObject tree hit test শুরু হয়।
   3. Parent/child RenderObject geometry অনুযায়ী target check করে।
   4. HitTestResult-এ matching targets যোগ হয়।
   5. Pointer event hit-test path-এর targets-এ dispatch হয়।
   6. Gesture recognizers gesture arena-তে compete করে।

📌 HitTestBehavior:
   1. deferToChild: child hit হলে parent target হতে পারে।
   2. opaque: নিজের bounds hit target; পিছনের sibling target-কে hit-test path-এ যেতে দেয় না।
   3. translucent: নিজের bounds hit target এবং পিছনের target-গুলোকেও hit-test-এ অংশ নিতে দেয়।

📌 Hit Testing বনাম Gesture Recognition:
   - Hit testing: কোন targets pointer event পাবে তা নির্ধারণ করে।
   - Gesture recognition: Tap/drag/long-press-এর মতো gesture কে win করবে তা gesture arena নির্ধারণ করে।
   - HitTestBehavior নিজে gesture arena winner নির্ধারণ করে না।

📌 শেখার লক্ষ্য:
   - Hit-test path বোঝা।
   - HitTestBehavior-এর পার্থক্য বোঝা।
   - Listener ও GestureDetector-এর কাজ আলাদা করা।
   - Gesture arena-এর সঙ্গে hit testing-এর সম্পর্ক বোঝা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – HITTESTBEHAVIOR
================================================================================

📌 Enum:

enum HitTestBehavior {
  deferToChild,
  opaque,
  translucent,
}

1. HitTestBehavior.deferToChild
   - Default behavior for many gesture/pointer widgets।
   - Child hit না হলে current render object target নাও হতে পারে।

2. HitTestBehavior.opaque
   - নিজের bounds-এর মধ্যে hit target হয়।
   - পিছনের sibling target-কে hit-test path-এ যেতে বাধা দেয়।

3. HitTestBehavior.translucent
   - নিজের bounds-এর মধ্যে hit target হয়।
   - পিছনের target-গুলোকেও hit-test path-এ অংশ নিতে দেয়।

================================================================================
🇧🇩 4.1 LISTENER – POINTER EVENT API
================================================================================

📌 Listener constructor:

Listener({
  Key? key,
  PointerDownEventListener? onPointerDown,
  PointerMoveEventListener? onPointerMove,
  PointerUpEventListener? onPointerUp,
  PointerHoverEventListener? onPointerHover,
  PointerCancelEventListener? onPointerCancel,
  PointerPanZoomStartEventListener? onPointerPanZoomStart,
  PointerPanZoomUpdateEventListener? onPointerPanZoomUpdate,
  PointerPanZoomEndEventListener? onPointerPanZoomEnd,
  PointerSignalEventListener? onPointerSignal,
  HitTestBehavior behavior = HitTestBehavior.deferToChild,
  Widget? child,
})

1. onPointerDown → PointerDownEventListener?
   - Pointer down event callback।

2. onPointerMove → PointerMoveEventListener?
   - Pointer move event callback।

3. onPointerUp → PointerUpEventListener?
   - Pointer up event callback।

4. onPointerHover → PointerHoverEventListener?
   - Hover event callback।

5. onPointerCancel → PointerCancelEventListener?
   - Pointer cancel callback।

6. onPointerSignal → PointerSignalEventListener?
   - Scroll/other pointer signal callback।

7. behavior → HitTestBehavior
   - Default deferToChild।

8. child → Widget?
   - Child subtree।

================================================================================
🇧🇩 4.2 RENDERBOX – HIT TEST METHODS
================================================================================

1. hitTest(
     BoxHitTestResult result, {
       required Offset position,
     }
   ) → bool
   - Local box coordinate-এ pointer hit হয়েছে কি না পরীক্ষা করে।

2. hitTestSelf(Offset position) → bool
   - নিজস্ব RenderBox pointer target হবে কি না নির্ধারণ করে।

3. hitTestChildren(
     BoxHitTestResult result, {
       required Offset position,
     }
   ) → bool
   - Child RenderBox-গুলোকে hit test করে।

📌 Custom RenderBox implement করলে parent/child coordinate transform ও hit-test order ঠিক রাখতে হয়।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. HitTestResult
   - Hit-test path entries ধারণ করে।

2. HitTestEntry
   - একটি hit-test target ধারণ করে।

3. BoxHitTestResult
   - RenderBox hit-test result।

4. SliverHitTestResult
   - RenderSliver hit-test result।

5. Listener
   - Raw pointer events receive করে।

6. GestureDetector
   - Tap/drag/long-press-এর মতো gestures recognize করে।

7. GestureArenaManager
   - Gesture recognizers-এর competition manage করে।

8. PointerEvent
   - Pointer input event base class।

9. RenderBox
   - Box layout ও hit-test implementation।

10. HitTestBehavior
    - Pointer target behavior enum।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Opaque transparent area

Listener(
  behavior: HitTestBehavior.opaque,
  onPointerDown: (_) => debugPrint('Hit'),
  child: const SizedBox(
    width: 200,
    height: 100,
  ),
);

📌 B. Defer to child

Listener(
  behavior: HitTestBehavior.deferToChild,
  onPointerDown: (_) => debugPrint('Child hit'),
  child: const Icon(Icons.touch_app, size: 80),
);

📌 C. Translucent overlay
   - Stack-এর উপরের transparent Listener-এ translucent behavior দাও।
   - পিছনের sibling-ও hit-test path-এ অংশ নিতে পারে; gesture callbacks gesture arena-র নিয়ম মানবে।

📌 D. GestureDetector
   - onTap/onLongPress high-level gesture recognizers।
   - Listener raw pointer down/move/up events দেয়।

📌 E. Local/global positions
   - PointerEvent.localPosition ও globalPosition compare করো।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- HitTestBehavior
- HitTestResult
- HitTestEntry
- BoxHitTestResult
- SliverHitTestResult
- Listener
- GestureDetector
- GestureArenaManager
- PointerEvent
- RenderObject
- RenderBox
- RenderView

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Run the Listener example and tap transparent areas.
2. Compare deferToChild and opaque.
3. Compare opaque and translucent in a Stack.
4. Print localPosition and globalPosition.
5. Use Listener for pointer down/move/up.
6. Use GestureDetector for onTap and onLongPress.
7. Explain hit testing versus gesture recognition.
8. Inspect hitTestSelf() in a custom RenderBox.
9. Create a custom hit-test shape.
10. Explain how HitTestResult is built and dispatched.

================================================================================
*/
