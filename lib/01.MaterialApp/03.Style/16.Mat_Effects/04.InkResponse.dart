import 'package:material_ui/material_ui.dart';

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
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('InkResponse Practice')),
        body: Center(
          child: Material(
            color: Colors.teal.shade50,
            child: InkResponse(
              onTap: () => debugPrint('InkResponse tapped'),
              containedInkWell: false,
              highlightShape: BoxShape.circle,
              radius: 80,
              splashColor: Colors.teal.withValues(alpha: 0.2),
              highlightColor: Colors.teal.withValues(alpha: 0.12),
              child: const SizedBox(
                width: 120,
                height: 120,
                child: Center(
                  child: Icon(
                    Icons.touch_app,
                    size: 48,
                    color: Colors.teal,
                  ),
                ),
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

1. InkResponse একটি StatelessWidget; এটি Material-এর উপর touch response তৈরি করে।
2. Material ancestor ink splash/highlight paint করার surface দেয়।
3. containedInkWell: false হলে splash widget bounds-এর বাইরে expand করতে পারে।
4. highlightShape: BoxShape.circle circular highlight তৈরি করে।
5. radius splash-এর maximum radius নির্ধারণ করে।
6. onTap gesture complete হলে callback চালায়।
7. InkWell হলো rectangular/contained behavior-সহ InkResponse-এর specialized subclass।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – INKRESPONSE
================================================================================

📌 InkResponse কী?
   - Material surface-এর একটি area-তে touch response, highlight ও splash তৈরি করে।
   - এটি StatelessWidget।
   - InkWell-এর base/superclass; InkWell হলো rectangular, contained variant।

📌 Default behavior:
   1. containedInkWell default false।
   2. highlightShape default BoxShape.circle।
   3. Splash tap location থেকে শুরু হয়।
   4. containedInkWell false হলে splash widget bounds ছাড়িয়ে grow/migrate করতে পারে।
   5. containedInkWell true হলে splash bounds-এর মধ্যে contained থাকে।
   6. Material ancestor required।

📌 InkResponse বনাম InkWell:
   - InkResponse: flexible shape, default circular highlight, splash overflow allowed।
   - InkWell: rectangular highlight, contained splash।
   - InkWell-এর জন্য containedInkWell/highlightShape manually set করার দরকার হয় না।

📌 Important:
   - borderRadius কেবল highlightShape rectangle হলে কার্যকর।
   - customBorder custom clip/highlight shape নির্ধারণ করতে পারে।
   - Material-এর clipBehavior ink reaction clip করে।
   - Opaque child decoration ripple ঢেকে দিতে পারে; Ink ব্যবহার করো।

📌 শেখার লক্ষ্য:
   - Circular/non-rectangular ink response তৈরি করা।
   - containedInkWell ও highlightShape configure করা।
   - InkResponse ও InkWell তুলনা করা।
   - Material/Ink relationship বোঝা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – INKRESPONSE
================================================================================

📌 Constructor:

const InkResponse({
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
  MaterialStatesController? statesController,
  Duration? hoverDuration,
})

📌 Main parameters:

1. child → Widget?
   - Child subtree।

2. onTap/onDoubleTap/onLongPress/onLongPressUp
   - Primary gesture callbacks।

3. onTapDown/onTapUp/onTapCancel
   - Primary tap lifecycle callbacks।

4. onSecondaryTap/onSecondaryTapDown/onSecondaryTapUp/onSecondaryTapCancel
   - Secondary mouse-button callbacks।

5. onHighlightChanged → ValueChanged<bool>?
   - Highlight state change callback।

6. onHover → ValueChanged<bool>?
   - Pointer hover enter/exit callback।

7. mouseCursor → MouseCursor?
   - Hover cursor।

8. containedInkWell → bool
   - Default false।
   - Splash widget bounds-এর মধ্যে থাকবে কি না।

9. highlightShape → BoxShape
   - Default BoxShape.circle।
   - Highlight geometry।

10. radius → double?
    - Splash radius।

11. borderRadius → BorderRadius?
    - Rectangular highlight/splash-এর corner radius।

12. customBorder → ShapeBorder?
    - Custom highlight/splash clipping shape।

13. focusColor/hoverColor/highlightColor/splashColor → Color?
    - Focus/hover/pressed/splash colors।

14. overlayColor → WidgetStateProperty<Color?>?
    - WidgetState অনুযায়ী overlay color।

15. splashFactory → InteractiveInkFeatureFactory?
    - Splash animation implementation।

16. enableFeedback → bool
    - Default true।
    - Acoustic/haptic feedback enable করে।

17. excludeFromSemantics → bool
    - Default false।
    - Gesture semantics exclude করে।

18. focusNode → FocusNode?
    - Explicit focus node।

19. canRequestFocus → bool
    - Default true।

20. onFocusChange → ValueChanged<bool>?
    - Focus state callback।

21. autofocus → bool
    - Default false।

22. statesController → WidgetStatesController?
    - Interactive widget states controller।

23. hoverDuration → Duration?
    - Hover animation duration।

================================================================================
🇧🇩 4.1 INKRESPONSE – IMPORTANT PROPERTIES
================================================================================

1. containedInkWell → bool
   - Splash containment behavior।

2. highlightShape → BoxShape
   - Circular/rectangular highlight।

3. radius → double?
   - Splash radius।

4. borderRadius → BorderRadius?
   - Rectangular highlight radius।

5. customBorder → ShapeBorder?
   - Custom shape clipping।

6. getRectCallback(RenderBox referenceBox) → RectCallback?
   - Highlight/splash bounds নির্ধারণে ব্যবহৃত callback।

================================================================================
🇧🇩 4.2 INKRESPONSE – COMMON CONFIGURATIONS
================================================================================

📌 A. Circular response

InkResponse(
  onTap: () => debugPrint('InkResponse example 1 tapped'),
  highlightShape: BoxShape.circle,
  child: const Icon(Icons.favorite),
);

📌 B. Rectangular contained response

InkResponse(
  onTap: () => debugPrint('InkResponse example 2 tapped'),
  containedInkWell: true,
  highlightShape: BoxShape.rectangle,
  borderRadius: BorderRadius.circular(12),
  child: const Padding(
    padding: EdgeInsets.all(20),
    child: Text('Contained'),
  ),
);

📌 C. Custom shape

InkResponse(
  onTap: () => debugPrint('InkResponse example 3 tapped'),
  customBorder: const CircleBorder(),
  child: const Icon(Icons.star, size: 64),
);

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. InkWell
   - Rectangular, contained ink response variant।

2. Material
   - Ink response painting surface।

3. Ink
   - Material surface-এ decoration/image paint করে।

4. GestureDetector
   - Ink effect ছাড়া gesture recognition।

5. WidgetStatesController
   - Interactive states manage করে।

6. WidgetStateProperty
   - State অনুযায়ী property value resolve করে।

7. ShapeBorder
   - Custom highlight/splash shape।

8. BoxShape
   - Circle/rectangle highlight enum।

9. InteractiveInkFeatureFactory
   - Splash feature factory।

10. FocusNode
    - Keyboard focus management।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Circular icon response

Material(
  child: InkResponse(
    onTap: () => debugPrint('InkResponse example 4 tapped'),
    radius: 36,
    child: const Padding(
      padding: EdgeInsets.all(16),
      child: Icon(Icons.favorite),
    ),
  ),
);

📌 B. Contained rectangle

InkResponse(
  onTap: () => debugPrint('InkResponse example 5 tapped'),
  containedInkWell: true,
  highlightShape: BoxShape.rectangle,
  borderRadius: BorderRadius.circular(16),
  child: const SizedBox(
    width: 220,
    height: 100,
    child: Center(child: Text('Rectangle response')),
  ),
);

📌 C. Custom shape
   - CircleBorder, StadiumBorder ও RoundedRectangleBorder compare করো।

📌 D. InkWell comparison
   - একই child-এ InkResponse ও InkWell ব্যবহার করে splash/highlight difference দেখো।

📌 E. Accessibility
   - FocusNode, autofocus ও onFocusChange ব্যবহার করে keyboard interaction পরীক্ষা করো।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- InkResponse
- InkWell
- Material
- Ink
- BoxShape
- ShapeBorder
- BorderRadius
- WidgetState
- WidgetStatesController
- WidgetStateProperty
- InteractiveInkFeatureFactory
- FocusNode
- GestureDetector

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Run the circular InkResponse example.
2. Change highlightShape to rectangle.
3. Compare containedInkWell true and false.
4. Change splash radius.
5. Apply borderRadius to rectangular highlight.
6. Use CircleBorder as customBorder.
7. Compare InkResponse and InkWell.
8. Test hover and keyboard focus.
9. Add state-based overlayColor.
10. Build a circular icon button using InkResponse.

================================================================================
*/
