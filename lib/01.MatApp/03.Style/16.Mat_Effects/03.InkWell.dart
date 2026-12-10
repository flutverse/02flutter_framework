import 'package:flutter/material.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() {
  runApp(const InkWellPracticeApp());
}

class InkWellPracticeApp extends StatelessWidget {
  const InkWellPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('InkWell Widget Practice')),
        body: Center(
          child: Material(
            child: InkWell(
              onTap: () {},
              onDoubleTap: () {},
              onLongPress: () {},
              onTapDown: (_) {},
              onTapUp: (_) {},
              onTapCancel: () {},
              onHighlightChanged: (_) {},
              onHover: (_) {},
              onFocusChange: (_) {},
              mouseCursor: SystemMouseCursors.click,
              focusColor: Colors.blue.withValues(alpha: 0.12),
              hoverColor: Colors.blue.withValues(alpha: 0.04),
              highlightColor: Colors.blue.withValues(alpha: 0.12),
              splashColor: Colors.blue.withValues(alpha: 0.18),
              splashFactory: InkRipple.splashFactory,
              radius: 40,
              borderRadius: BorderRadius.circular(16),
              customBorder: null,
              enableFeedback: true,
              excludeFromSemantics: false,
              focusNode: null,
              canRequestFocus: true,
              autofocus: false,
              overlayColor: WidgetStateProperty.resolveWith((states) => null),
              statesController: null,
              child: const Padding(
                padding: EdgeInsets.all(28),
                child: Text("Tap ripple"),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/*
================================================================================
🇧🇩 2. লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: InkWell)
================================================================================

📌 উইজেটটির অবস্থান (Widget Hierarchy):
   MaterialApp ➔ Scaffold ➔ Center ➔ Material ➔ [ 🎯 InkWell ]

📌 InkWell-এর মূল কাজ ও ভূমিকা (Purpose & Role):

1. উদ্দেশ্য (Purpose):
   - Material surface-এর উপর tap ripple interaction দেখানো।
   - InkWell extends InkResponse।

2. প্যারামিটার ম্যাপিং (Parameter Mapping):
   - onTap/onDoubleTap/onLongPress: gesture callbacks।
   - onTapDown/onTapUp/onTapCancel: pointer callbacks।
   - onHighlightChanged/onHover/onFocusChange: state callbacks।
   - mouseCursor: MouseCursor।
   - focusColor/hoverColor/highlightColor/splashColor: colors।
   - splashFactory: InteractiveInkFeatureFactory।
   - radius: double - splash radius।
   - borderRadius/customBorder: border।
   - enableFeedback: bool।
   - excludeFromSemantics: bool।
   - focusNode/canRequestFocus/autofocus: focus।
   - overlayColor: WidgetStateProperty<Color?>।
   - statesController: WidgetStatesController।
   - child: Widget।

3. প্রধান বৈশিষ্ট্য (Key Features):
   - Tap Ripple
   - Gesture Handling
   - Ink Response (companion)

4. Child Relationship:
   - InkWell একটি SingleChildRenderObjectWidget।
   - child প্রদান করা যায়।

5. State Management:
   - InkWell একটি StatefulWidget।

6. গুরুত্বপূর্ণ বিষয়:
   - Material parent প্রয়োজন।
   - InkWell extends InkResponse; companion InkResponse params documented below।

📌 শেখার লক্ষ্য (Learning Objectives):
   - InkWell ripple বোঝা।
   - InkResponse companion params বোঝা।

================================================================================
🇧🇩 3. INKWELL – ALL PROPERTIES WITH DEFAULT VALUES
================================================================================

InkWell(
  // 1. child
  // Type: Widget?
  // Default: null
  child: null,

  // 2. onTap
  // Type: GestureTapCallback?
  // Default: null
  onTap: null,

  // 3. onDoubleTap
  // Type: GestureTapCallback?
  // Default: null
  onDoubleTap: null,

  // 4. onLongPress
  // Type: GestureLongPressCallback?
  // Default: null
  onLongPress: null,

  // 5. onTapDown
  // Type: GestureTapDownCallback?
  // Default: null
  onTapDown: null,

  // 6. onTapUp
  // Type: GestureTapUpCallback?
  // Default: null
  onTapUp: null,

  // 7. onTapCancel
  // Type: GestureTapCancelCallback?
  // Default: null
  onTapCancel: null,

  // 8. onHighlightChanged
  // Type: ValueChanged<bool>?
  // Default: null
  onHighlightChanged: null,

  // 9. onHover
  // Type: ValueChanged<bool>?
  // Default: null
  onHover: null,

  // 10. onFocusChange
  // Type: ValueChanged<bool>?
  // Default: null
  onFocusChange: null,

  // 11. mouseCursor
  // Type: MouseCursor?
  // Default: null
  mouseCursor: null,

  // 12. focusColor
  // Type: Color?
  // Default: null
  focusColor: null,

  // 13. hoverColor
  // Type: Color?
  // Default: null
  hoverColor: null,

  // 14. highlightColor
  // Type: Color?
  // Default: null
  highlightColor: null,

  // 15. splashColor
  // Type: Color?
  // Default: null
  splashColor: null,

  // 16. splashFactory
  // Type: InteractiveInkFeatureFactory?
  // Default: null
  splashFactory: null,

  // 17. radius
  // Type: double?
  // Default: null
  radius: null,

  // 18. borderRadius
  // Type: BorderRadius?
  // Default: null
  borderRadius: null,

  // 19. customBorder
  // Type: ShapeBorder?
  // Default: null
  customBorder: null,

  // 20. enableFeedback
  // Type: bool
  // Default: true
  enableFeedback: true,

  // 21. excludeFromSemantics
  // Type: bool
  // Default: false
  excludeFromSemantics: false,

  // 22. focusNode
  // Type: FocusNode?
  // Default: null
  focusNode: null,

  // 23. canRequestFocus
  // Type: bool
  // Default: true
  canRequestFocus: true,

  // 24. autofocus
  // Type: bool
  // Default: false
  autofocus: false,

  // 25. overlayColor
  // Type: WidgetStateProperty<Color?>?
  // Default: null
  overlayColor: null,

  // 26. statesController
  // Type: WidgetStatesController?
  // Default: null
  statesController: null,
);

================================================================================
🇧🇩 4. INKRESPONSE (COMPANION) – ALL MAIN PROPERTIES WITH DEFAULT VALUES
================================================================================

InkResponse(
  // 1. child
  // Type: Widget?
  // Default: null
  child: null,

  // 2. onTap
  // Type: GestureTapCallback?
  // Default: null
  onTap: null,

  // 3. onDoubleTap
  // Type: GestureTapCallback?
  // Default: null
  onDoubleTap: null,

  // 4. onLongPress
  // Type: GestureLongPressCallback?
  // Default: null
  onLongPress: null,

  // 5. onTapDown
  // Type: GestureTapDownCallback?
  // Default: null
  onTapDown: null,

  // 6. onTapUp
  // Type: GestureTapUpCallback?
  // Default: null
  onTapUp: null,

  // 7. onTapCancel
  // Type: GestureTapCancelCallback?
  // Default: null
  onTapCancel: null,

  // 8. onHighlightChanged
  // Type: ValueChanged<bool>?
  // Default: null
  onHighlightChanged: null,

  // 9. containedInkWell
  // Type: bool
  // Default: false
  containedInkWell: false,

  // 10. highlightShape
  // Type: BoxShape
  // Default: BoxShape.circle
  highlightShape: BoxShape.circle,

  // 11. radius
  // Type: double?
  // Default: null
  radius: null,

  // 12. borderRadius
  // Type: BorderRadius?
  // Default: null
  borderRadius: null,

  // 13. customBorder
  // Type: ShapeBorder?
  // Default: null
  customBorder: null,

  // 14. highlightColor
  // Type: Color?
  // Default: null
  highlightColor: null,

  // 15. splashColor
  // Type: Color?
  // Default: null
  splashColor: null,

  // 16. splashFactory
  // Type: InteractiveInkFeatureFactory?
  // Default: null
  splashFactory: null,

  // 17. enableFeedback
  // Type: bool
  // Default: true
  enableFeedback: true,

  // 18. excludeFromSemantics
  // Type: bool
  // Default: false
  excludeFromSemantics: false,

  // 19. focusNode
  // Type: FocusNode?
  // Default: null
  focusNode: null,

  // 20. canRequestFocus
  // Type: bool
  // Default: true
  canRequestFocus: true,

  // 21. autofocus
  // Type: bool
  // Default: false
  autofocus: false,
);

================================================================================
🇧🇩 5. EXTRA LEARNING (ADDITIONAL PRACTICE)
================================================================================

📌 A. Basic InkWell
Material(child: InkWell(onTap: () {}, child: Text("Tap")));

📌 B. InkWell with borderRadius
InkWell(onTap: () {}, borderRadius: BorderRadius.circular(16), child: Text("Tap"));

📌 C. Important Related Widgets:
   - Material
   - Ink
   - InkWell
   - InkResponse

📌 D. Practice Tasks:
   1. Add onTap ripple.
   2. Set splashColor and highlightColor.
   3. Use borderRadius.
   4. Compare InkWell vs InkResponse (containedInkWell).

================================================================================
*/
