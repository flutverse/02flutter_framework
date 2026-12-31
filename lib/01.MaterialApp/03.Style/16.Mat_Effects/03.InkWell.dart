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
   - InkWell একটি StatefulWidget এবং InkResponse-এর subclass।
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
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. InkResponse
   - InkWell-এর superclass; general ink gesture response।

2. Ink
   - Material surface-এ decoration paint করে যাতে splash উপরে দেখা যায়।

3. Material
   - Ink feature-এর drawing surface ও MaterialInkController দেয়।

4. InteractiveInkFeature
   - Splash/highlight visual reaction implementation।

5. InteractiveInkFeatureFactory
   - Ink feature create করে।

6. WidgetStatesController
   - Widget interaction states externally control করে।

7. FocusNode
   - Keyboard focus manage করে।

8. MouseCursor
   - Pointer hover cursor নির্ধারণ করে।

9. BorderRadius
   - InkWell splash clip/corner geometry।

10. ShapeBorder
    - Custom splash boundary shape।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Basic InkWell

Material(
  child: InkWell(
    onTap: () {},
    child: const Padding(
      padding: EdgeInsets.all(20),
      child: Text('Tap'),
    ),
  ),
);

📌 B. Rounded ripple

Material(
  borderRadius: BorderRadius.circular(16),
  clipBehavior: Clip.antiAlias,
  child: InkWell(
    onTap: () {},
    borderRadius: BorderRadius.circular(16),
    child: const Padding(
      padding: EdgeInsets.all(20),
      child: Text('Rounded tap'),
    ),
  ),
);

📌 C. Custom splash factory

InkWell(
  onTap: () {},
  splashFactory: InkSparkle.splashFactory,
  child: const Text('Sparkle splash'),
);

📌 D. Keyboard focus

InkWell(
  focusNode: myFocusNode,
  autofocus: true,
  onTap: () {},
  child: const Text('Focusable action'),
);

📌 E. External state controller

final statesController = WidgetStatesController();

InkWell(
  statesController: statesController,
  onTap: () {},
  child: const Text('Controlled states'),
);

📌 F. Important behavior
   - Material ancestor ছাড়া splash paint হয় না।
   - Opaque child decoration splash ঢেকে দিতে পারে; Ink ব্যবহার করো।
   - InkWell-এর shape Material clip-এর সঙ্গে মিলিয়ে রাখো।
   - onTap callback null হলে tap action disabled হয়।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- InkWell
- InkResponse
- Material
- Ink
- MaterialInkController
- InteractiveInkFeature
- InteractiveInkFeatureFactory
- WidgetStatesController
- FocusNode
- MouseCursor
- BorderRadius
- ShapeBorder

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Run the example and tap the InkWell.
2. Add a Material ancestor and compare without it.
3. Change splashColor and highlightColor.
4. Change splashFactory.
5. Use borderRadius and customBorder.
6. Add onDoubleTap and onLongPress.
7. Add keyboard focus and autofocus.
8. Compare InkWell and InkResponse.
9. Use Ink for a decorated background so splash remains visible.
10. Explain why InkWell itself does not paint an ordinary background decoration.

================================================================================
*/