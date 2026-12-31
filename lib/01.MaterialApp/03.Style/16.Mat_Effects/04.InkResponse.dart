import 'package:flutter/material.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const InkResponsePracticeApp());

class InkResponsePracticeApp extends StatelessWidget {
  const InkResponsePracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: InkResponsePage(),
    );
  }
}

class InkResponsePage extends StatelessWidget {
  const InkResponsePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('InkResponse Practice')),
      body: Center(
        child: Material(
          color: Colors.teal.shade100,
          child: InkResponse(
            onTap: () {},
            onDoubleTap: () {},
            onLongPress: () {},
            containedInkWell: false,
            highlightShape: BoxShape.circle,
            radius: 90,
            splashColor: Colors.teal,
            highlightColor: Colors.teal.withValues(alpha: 0.2),
            child: const SizedBox(
              width: 160,
              height: 160,
              child: Center(
                child: Icon(Icons.touch_app, size: 64),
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
🇧🇩 2. CODE BREAKDOWN
================================================================================

1. Material ancestor ink response-এর painting surface দেয়।
2. InkResponse tap, double tap ও long press recognize করে।
3. containedInkWell false হলে splash child bounds-এর বাইরে expand করতে পারে।
4. highlightShape circle হওয়ায় highlight circular হয়।
5. radius splash-এর maximum radius নির্ধারণ করে।
6. splashColor ও highlightColor visual feedback customize করে।
7. InkResponse নিজে StatelessWidget; internal stateful implementation gesture/splash lifecycle manage করে।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – INKRESPONSE
================================================================================

📌 InkResponse কী?
   - Material surface-এর একটি area-কে touch/pointer interaction-এর জন্য enable করে।
   - InkWell-এর তুলনায় shape ও splash containment বেশি configurable।
   - এটি StatelessWidget; InkResponse-এর internal stateful element gesture/splash state manage করে।

📌 Important behavior:
   1. Material ancestor প্রয়োজন।
   2. containedInkWell default false।
   3. highlightShape default BoxShape.circle।
   4. radius splash radius নির্ধারণ করে।
   5. borderRadius শুধু highlightShape BoxShape.rectangle হলে effective।
   6. customBorder custom highlight/splash shape দেয়।
   7. containedInkWell true হলে splash response bounds-এর মধ্যে থাকে।
   8. false হলে splash bounds-এর বাইরে grow করতে পারে; Material clip তা সীমাবদ্ধ করতে পারে।
   9. onSecondaryTap callbacks mouse secondary button interaction handle করে।
   10. InkWell হলো InkResponse-এর rectangular, contained splash specialization।

📌 শেখার লক্ষ্য:
   - InkResponse ও InkWell-এর পার্থক্য বোঝা।
   - Circular/custom splash shape তৈরি করা।
   - containedInkWell ও highlightShape ব্যবহার করা।
   - Primary/secondary pointer callbacks ব্যবহার করা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – INKRESPONSE
================================================================================

InkResponse({
  Key? key,
  Widget? child,
  GestureTapCallback? onTap,
  GestureTapDownCallback? onTapDown,
  GestureTapUpCallback? onTapUp,
  GestureTapCallback? onTapCancel,
  GestureTapCallback? onDoubleTap,
  GestureLongPressCallback? onLongPress,
  GestureLongPressUpCallback? onLongPressUp,
  GestureTapCallback? onSecondaryTap,
  GestureTapUpCallback? onSecondaryTapUp,
  GestureTapDownCallback? onSecondaryTapDown,
  GestureTapCallback? onSecondaryTapCancel,
  ValueChanged<bool>? onHighlightChanged,
  ValueChanged<bool>? onHover,
  MouseCursor? mouseCursor,
  bool containedInkWell = false,
  BoxShape highlightShape = BoxShape.circle,
  double? radius,
  BorderRadius? borderRadius,
  ShapeBorder? customBorder,
  Color? focusColor,
  Color? hoverColor,
  Color? highlightColor,
  WidgetStateProperty<Color?>? overlayColor,
  Color? splashColor,
  InteractiveInkFeatureFactory? splashFactory,
  bool enableFeedback = true,
  bool excludeFromSemantics = false,
  FocusNode? focusNode,
  bool canRequestFocus = true,
  ValueChanged<bool>? onFocusChange,
  bool autofocus = false,
  WidgetStatesController? statesController,
  Duration? hoverDuration,
})

📌 Important parameters:

1. child → Widget?
   - InkResponse-এর child subtree।

2. onTap / onDoubleTap / onLongPress
   - Primary pointer gesture callbacks।

3. onTapDown / onTapUp / onTapCancel
   - Tap lifecycle callbacks।

4. onLongPressUp
   - Long press শেষে pointer উঠলে callback।

5. onSecondaryTap / onSecondaryTapDown / onSecondaryTapUp / onSecondaryTapCancel
   - Secondary mouse button callbacks।

6. onHighlightChanged → ValueChanged<bool>?
   - Highlight start/stop হলে callback।

7. onHover → ValueChanged<bool>?
   - Pointer enter/exit হলে callback।

8. containedInkWell → bool
   - Default false।
   - Splash bounds-এর মধ্যে contain করবে কি না।

9. highlightShape → BoxShape
   - Default BoxShape.circle।
   - Highlight shape circle/rectangle নির্ধারণ করে।

10. radius → double?
    - Splash maximum radius।

11. borderRadius → BorderRadius?
    - Rectangle highlight-এর corner radius; circle highlight-এ effective নয়।

12. customBorder → ShapeBorder?
    - Custom highlight/splash clipping shape।

13. splashColor / highlightColor / focusColor / hoverColor
    - Interaction state অনুযায়ী color।

14. overlayColor → WidgetStateProperty<Color?>?
    - Focus/hover/pressed state-এর overlay color।

15. splashFactory → InteractiveInkFeatureFactory?
    - Splash visual implementation।

16. mouseCursor → MouseCursor?
    - Pointer hover cursor।

17. enableFeedback → bool
    - Default true; haptic/audio feedback enable করে।

18. excludeFromSemantics → bool
    - Default false; semantics থেকে interaction বাদ দেয়।

19. focusNode / canRequestFocus / autofocus / onFocusChange
    - Keyboard focus management।

20. statesController → WidgetStatesController?
    - Interaction states externally control করে।
    - পুরোনো MaterialStatesController একই type-এর deprecated alias।

21. hoverDuration → Duration?
    - Hover highlight animation duration।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. InkWell
   - Rectangular contained splash-এর specialization।

2. Material
   - InkResponse-এর required painting surface।

3. Ink
   - Material surface-এ decoration paint করে।

4. InkFeature
   - Ink visual effect-এর base class।

5. InteractiveInkFeature
   - Splash/highlight animation implementation।

6. InteractiveInkFeatureFactory
   - Ink feature create করে।

7. WidgetStatesController
   - Widget interaction state externally control করে।

8. FocusNode
   - Keyboard focus state manage করে।

9. MouseCursor
   - Pointer cursor style নির্ধারণ করে।

10. ShapeBorder
    - Custom splash/highlight geometry।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Circular response

Material(
  child: InkResponse(
    onTap: () {},
    highlightShape: BoxShape.circle,
    radius: 60,
    child: const Padding(
      padding: EdgeInsets.all(24),
      child: Icon(Icons.favorite),
    ),
  ),
);

📌 B. Contained rectangular response

Material(
  borderRadius: BorderRadius.circular(16),
  clipBehavior: Clip.antiAlias,
  child: InkResponse(
    containedInkWell: true,
    highlightShape: BoxShape.rectangle,
    borderRadius: BorderRadius.circular(16),
    onTap: () {},
    child: const Padding(
      padding: EdgeInsets.all(20),
      child: Text('Contained response'),
    ),
  ),
);

📌 C. Custom border

InkResponse(
  customBorder: const StadiumBorder(),
  onTap: () {},
  child: const Padding(
    padding: EdgeInsets.all(20),
    child: Text('Stadium splash'),
  ),
);

📌 D. Secondary click

InkResponse(
  onSecondaryTap: () {},
  child: const Padding(
    padding: EdgeInsets.all(20),
    child: Text('Right-click target'),
  ),
);

📌 E. Compare with InkWell
   - InkResponse default circle highlight এবং uncontained splash।
   - InkWell rectangle highlight এবং contained splash।
   - InkWell internally InkResponse behavior specialize করে।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- InkResponse
- InkWell
- Material
- Ink
- InkFeature
- InteractiveInkFeature
- InteractiveInkFeatureFactory
- WidgetStatesController
- FocusNode
- MouseCursor
- ShapeBorder
- BorderRadius

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Run the example and tap the target.
2. Change highlightShape from circle to rectangle.
3. Toggle containedInkWell true/false.
4. Change splash radius.
5. Add a custom ShapeBorder.
6. Add onSecondaryTap for desktop right-click.
7. Add onHover and onFocusChange.
8. Compare InkResponse with InkWell.
9. Use WidgetStatesController to inspect pressed/hovered states.
10. Explain why Material ancestor is required.

================================================================================
*/
