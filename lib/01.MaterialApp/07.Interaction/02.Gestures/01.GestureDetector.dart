// File: 01.GestureDetector.dart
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
        title: const Text('01.GestureDetector Practice'),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: GestureDetector(
          onTap: () => debugPrint('Tap detected'),
          onDoubleTap: () => debugPrint('Double tap detected'),
          onLongPress: () => debugPrint('Long press detected'),
          onPanUpdate: (details) => debugPrint('Pan delta: ${details.delta}'),
          child: Container(
            width: 220,
            height: 120,
            color: Colors.teal,
            child: const Center(child: Text('Gesture')),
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
- `GestureDetector` child widget-এর উপর pointer gesture শনাক্ত করে।
- `onTap`: একবার tap হলে callback চলে।
- `onDoubleTap`: double tap হলে callback চলে।
- `onLongPress`: দীর্ঘক্ষণ press করলে callback চলে।
- `onPanUpdate`: pan gesture চলাকালে pointer-এর delta পাওয়া যায়।
- `details.delta`: আগের pointer অবস্থান থেকে বর্তমান অবস্থানের পরিবর্তন।

================================================================================
🇧🇩 3. LEARNING TOPIC – GESTUREDETECTOR
================================================================================
`GestureDetector` হলো gesture-recognition widget। এটি নিজে দৃশ্যমান UI আঁকে না; child widget-এর interaction শনাক্ত করে callback চালায়।

ব্যবহার:
- custom card, tile বা container-এ tap/long-press interaction যোগ করা।
- drag/pan interaction-এর pointer movement পাওয়া।
- একাধিক gesture recognizer-এর মধ্যে Flutter-এর gesture arena অনুযায়ী gesture resolve করা।

গুরুত্বপূর্ণ:
- শুধু gesture callback যোগ করলেই child-এর visual feedback তৈরি হয় না। Material ripple চাইলে `InkWell` বা `InkResponse` বিবেচনা করুন।
- `behavior` দিয়ে hit-test behavior নির্ধারণ করা যায়। `opaque` ও `translucent`-এর ক্ষেত্রে child/parent hit testing-এর পার্থক্য বুঝুন।
- `onPan...` এবং `onHorizontalDrag...` / `onVerticalDrag...` একই axis-এ একসঙ্গে ব্যবহার করলে gesture recognizer conflict হতে পারে।
- Accessibility-এর জন্য semantic action ও উপযুক্ত control ব্যবহার নিশ্চিত করুন।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
GestureDetector({
  Key? key,
  Widget? child,
  GestureTapDownCallback? onTapDown,
  GestureTapUpCallback? onTapUp,
  GestureTapCallback? onTap,
  GestureTapCancelCallback? onTapCancel,
  GestureTapDownCallback? onSecondaryTapDown,
  GestureTapUpCallback? onSecondaryTapUp,
  GestureTapCallback? onSecondaryTap,
  GestureTapCancelCallback? onSecondaryTapCancel,
  GestureTapDownCallback? onTertiaryTapDown,
  GestureTapUpCallback? onTertiaryTapUp,
  GestureTapCallback? onTertiaryTap,
  GestureTapCancelCallback? onTertiaryTapCancel,
  GestureTapDownCallback? onDoubleTapDown,
  GestureTapCallback? onDoubleTap,
  GestureTapCancelCallback? onDoubleTapCancel,
  GestureLongPressCallback? onLongPress,
  GestureLongPressStartCallback? onLongPressStart,
  GestureLongPressMoveUpdateCallback? onLongPressMoveUpdate,
  GestureLongPressUpCallback? onLongPressUp,
  GestureLongPressEndCallback? onLongPressEnd,
  GestureDragDownCallback? onVerticalDragDown,
  GestureDragStartCallback? onVerticalDragStart,
  GestureDragUpdateCallback? onVerticalDragUpdate,
  GestureDragEndCallback? onVerticalDragEnd,
  GestureDragCancelCallback? onVerticalDragCancel,
  GestureDragDownCallback? onHorizontalDragDown,
  GestureDragStartCallback? onHorizontalDragStart,
  GestureDragUpdateCallback? onHorizontalDragUpdate,
  GestureDragEndCallback? onHorizontalDragEnd,
  GestureDragCancelCallback? onHorizontalDragCancel,
  GestureDragDownCallback? onPanDown,
  GestureDragStartCallback? onPanStart,
  GestureDragUpdateCallback? onPanUpdate,
  GestureDragEndCallback? onPanEnd,
  GestureDragCancelCallback? onPanCancel,
  GestureScaleStartCallback? onScaleStart,
  GestureScaleUpdateCallback? onScaleUpdate,
  GestureScaleEndCallback? onScaleEnd,
  HitTestBehavior? behavior,
  bool excludeFromSemantics = false,
  DragStartBehavior dragStartBehavior = DragStartBehavior.start,
  bool trackpadScrollCausesScale = false,
  double trackpadScrollToScaleFactor = kDefaultTrackpadScrollToScaleFactor,
  Set<PointerDeviceKind>? supportedDevices,
})

প্রধান parameter:
- `child`: যে widget-এর interaction শনাক্ত হবে।
- `onTap`: tap callback।
- `onDoubleTap`: double-tap callback।
- `onLongPress`: long-press callback।
- `onPanUpdate`: pan চলাকালে `DragUpdateDetails` দেয়।
- `behavior`: `HitTestBehavior` দিয়ে hit-test পদ্ধতি নির্ধারণ করে।
- `excludeFromSemantics`: gesture detector-এর semantic contribution বাদ দেয় কি না।
- `dragStartBehavior`: drag শুরু হওয়ার reference behavior।
- `trackpadScrollCausesScale`: trackpad scroll-কে scale gesture হিসেবে গণ্য করবে কি না।
- `trackpadScrollToScaleFactor`: trackpad scroll থেকে scale পরিবর্তনের factor।
- `supportedDevices`: কোন pointer device kind gesture-এ অংশ নেবে তা সীমিত করে।

Callback ও type:
- `GestureTapCallback`: সাধারণত `void Function()`।
- `GestureDragUpdateCallback`: `DragUpdateDetails` গ্রহণ করে।
- `DragUpdateDetails.delta`: `Offset`; pointer movement-এর পরিবর্তন।
- `HitTestBehavior`: `deferToChild`, `opaque`, `translucent` enum value।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- `GestureDetector`: gesture recognition।
- `GestureRecognizer`: gesture শনাক্ত করার ভিত্তিগত API।
- `DragUpdateDetails`: drag/pan update-এর তথ্য।
- `HitTestBehavior`: pointer hit-test policy।
- `PointerDeviceKind`: touch, mouse, stylus ইত্যাদি device kind।
- `InkWell`: Material ripple-সহ সাধারণ tap interaction।
- `Listener`: raw pointer event শোনে; উচ্চস্তরের gesture recognition করে না।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================
1. `onTapDown`, `onTapUp` ও `onTapCancel` দিয়ে tap lifecycle পর্যবেক্ষণ করুন।
2. `behavior: HitTestBehavior.opaque` ও `translucent` তুলনা করুন।
3. Pan callback-এ `details.delta` ব্যবহার করে একটি movable box তৈরি করুন।
4. `GestureDetector` ও `InkWell`-এর feedback তুলনা করুন।
5. Nested detector-এ parent ও child gesture কীভাবে resolve হয় পরীক্ষা করুন।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================
- `DragUpdateDetails`
- `TapDownDetails`
- `LongPressStartDetails`
- `HitTestBehavior`
- `PointerDeviceKind`
- `InkWell`
- `Listener`
- `RawGestureDetector`

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================
1. Tap, double tap এবং long press-এর জন্য আলাদা message দেখান।
2. Pan gesture দিয়ে একটি box সরান।
3. HitTestBehavior-এর তিনটি value পরীক্ষা করুন।
4. একই child-এ GestureDetector ও InkWell ব্যবহার করে পার্থক্য লিখুন।
5. Nested gesture detector তৈরি করে gesture arena-এর ফলাফল পর্যবেক্ষণ করুন।

================================================================================
*/
