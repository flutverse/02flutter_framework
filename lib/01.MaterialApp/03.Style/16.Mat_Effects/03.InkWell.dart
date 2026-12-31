import 'package:material_ui/material_ui.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const InkWellPracticeApp());

class InkWellPracticeApp extends StatelessWidget {
  const InkWellPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('InkWell Widget Practice')),
        body: Center(
          child: Material(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            clipBehavior: Clip.antiAlias,
            child: Ink(
              decoration: BoxDecoration(
                color: Colors.teal.shade100,
                borderRadius: BorderRadius.circular(16),
              ),
              child: InkWell(
                onTap: () => debugPrint('Tapped'),
                onLongPress: () => debugPrint('Long pressed'),
                onHover: (hovering) => debugPrint('Hover: $hovering'),
                mouseCursor: SystemMouseCursors.click,
                overlayColor: WidgetStateProperty.resolveWith((states) {
                  if (states.contains(WidgetState.pressed)) {
                    return Colors.teal.withValues(alpha: 0.18);
                  }
                  return null;
                }),
                borderRadius: BorderRadius.circular(16),
                child: const SizedBox(
                  width: 240,
                  height: 120,
                  child: Center(child: Text('Tap for ripple')),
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

1. InkWell একটি StatelessWidget এবং InkResponse-এর subclass।
2. Material ancestor ink splash/highlight paint করার surface দেয়।
3. Ink decoration Material surface-এ paint করে, তাই ripple decoration-এর উপরে visible থাকে।
4. onTap ও onLongPress gesture callbacks।
5. overlayColor pressed/focused/hovered states-এর color নির্ধারণ করে।
6. borderRadius rectangular highlight/splash bounds round করে।
7. Material.clipBehavior splash-কে Material surface-এর shape-এর মধ্যে clip করে।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – INKWELL
================================================================================

📌 InkWell কী?
   - Material surface-এর rectangular area-তে touch interaction ও ink ripple তৈরি করে।
   - এটি InkResponse-এর specialized subclass।
   - এটি StatelessWidget; gesture/ink response behavior Element/recognizer infrastructure-এ
     manage হয়।

📌 Important behavior:
   1. Material ancestor required।
   2. InkWell-এর default highlight shape rectangle এবং containedInkWell true।
   3. borderRadius rectangular splash/highlight-এর corner round করে।
   4. customBorder দিলে custom shape অনুযায়ী splash/highlight clip হয়।
   5. Material clip না করলে InkWell-এর splash parent surface-এর বাইরে দেখা যেতে পারে।
   6. Opaque Container/Image InkWell ও Material-এর মাঝখানে থাকলে ripple ঢেকে যেতে পারে;
      Ink ব্যবহার করো।
   7. Material-এর size splash চলাকালে animate করলে splash clipping ঠিকভাবে track নাও করতে পারে।
   8. Keyboard focus, hover ও semantics support করে।

📌 InkWell বনাম InkResponse:
   - InkWell: rectangular contained ripple/highlight।
   - InkResponse: flexible shape; default highlightShape circle এবং containedInkWell false।

📌 শেখার লক্ষ্য:
   - Tap/long-press callbacks ব্যবহার করা।
   - Ripple/highlight style configure করা।
   - Material/Ink relationship বোঝা।
   - Focus/hover/semantics support বোঝা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – INKWELL
================================================================================

📌 Constructor:

const InkWell({
  Key? key,
  Widget? child,
  GestureTapCallback? onTap,
  GestureTapCallback? onDoubleTap,
  GestureLongPressCallback? onLongPress,
  GestureLongPressUpCallback? onLongPressUp,
  GestureTapDownCallback? onTapDown,
  GestureTapUpCallback? onTapUp,
  GestureTapCallback? onTapCancel,
  GestureTapCallback? onSecondaryTap,
  GestureTapUpCallback? onSecondaryTapUp,
  GestureTapDownCallback? onSecondaryTapDown,
  GestureTapCallback? onSecondaryTapCancel,
  ValueChanged<bool>? onHighlightChanged,
  ValueChanged<bool>? onHover,
  MouseCursor? mouseCursor,
  Color? focusColor,
  Color? hoverColor,
  Color? highlightColor,
  WidgetStateProperty<Color?>? overlayColor,
  Color? splashColor,
  InteractiveInkFeatureFactory? splashFactory,
  double? radius,
  BorderRadius? borderRadius,
  ShapeBorder? customBorder,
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
   - InkWell-এর child subtree।

2. onTap → GestureTapCallback?
   - Tap complete হলে callback।

3. onDoubleTap → GestureTapCallback?
   - Double tap callback।

4. onLongPress → GestureLongPressCallback?
   - Long press callback।

5. onLongPressUp → GestureLongPressUpCallback?
   - Long press-এর পরে pointer উঠলে callback।

6. onTapDown/onTapUp/onTapCancel
   - Tap gesture-এর down/up/cancel lifecycle callbacks।

7. onSecondaryTap/onSecondaryTapDown/onSecondaryTapUp/onSecondaryTapCancel
   - Mouse secondary-button tap callbacks।

8. onHighlightChanged → ValueChanged<bool>?
   - Highlight state শুরু/শেষ হলে callback।

9. onHover → ValueChanged<bool>?
   - Pointer hover enter/exit callback।

10. onFocusChange → ValueChanged<bool>?
    - Focus state পরিবর্তনে callback।

11. mouseCursor → MouseCursor?
    - Hover-এর সময় mouse cursor।

12. focusColor → Color?
    - Focus state color।

13. hoverColor → Color?
    - Hover state color।

14. highlightColor → Color?
    - Pressed/highlight color।

15. overlayColor → WidgetStateProperty<Color?>?
    - Focus/hover/pressed overlay color।

16. splashColor → Color?
    - Ripple splash color।

17. splashFactory → InteractiveInkFeatureFactory?
    - Splash animation implementation।

18. radius → double?
    - Splash radius।

19. borderRadius → BorderRadius?
    - Rectangular splash/highlight corner radius।

20. customBorder → ShapeBorder?
    - Custom splash/highlight clipping shape।

21. enableFeedback → bool
    - Default true।
    - Acoustic/haptic feedback enable করে।

22. excludeFromSemantics → bool
    - Default false।
    - Gesture semantics বাদ দেবে কি না।

23. focusNode → FocusNode?
    - Explicit focus node।

24. canRequestFocus → bool
    - Default true।
    - Focus request allow করবে কি না।

25. autofocus → bool
    - Default false।
    - Initial focus request করবে কি না।

26. statesController → WidgetStatesController?
    - Interactive widget states externally observe/control করার controller।

27. hoverDuration → Duration?
    - Hover animation duration।

================================================================================
🇧🇩 4.1 INKWELL – INHERITED INKRESPONSE PROPERTIES
================================================================================

1. containedInkWell → bool
   - InkWell-এ true।
   - Splash rectangular bounds-এর মধ্যে contained থাকে।

2. highlightShape → BoxShape
   - InkWell-এ BoxShape.rectangle।
   - Highlight shape নির্ধারণ করে।

3. getRectCallback(RenderBox referenceBox) → RectCallback?
   - Highlight/splash clipping rectangle determine করতে সাহায্য করে।

📌 এগুলো InkResponse থেকে inherited behavior; InkWell constructor-এ আলাদা parameter নয়।

================================================================================
🇧🇩 4.2 INKWELL – STATE AND ACCESSIBILITY
================================================================================

1. WidgetState.pressed
   - Pressed state।

2. WidgetState.hovered
   - Hover state।

3. WidgetState.focused
   - Focus state।

4. WidgetState.disabled
   - Disabled state; gesture callbacks ও state configuration অনুযায়ী।

5. WidgetStatesController
   - State changes observe করতে পারে।
   - External controller তৈরি করলে owner-এর lifecycle-এ dispose করতে হবে।

6. Semantics
   - InkWell defaultভাবে gesture semantics সরবরাহ করে।
   - excludeFromSemantics true করলে gesture semantics exclude হয়।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. InkResponse
   - Flexible Material ink response base widget।

2. Material
   - Ink reaction-এর painting surface।

3. Ink
   - Material-এর উপর decoration/image paint করে যাতে splash visible থাকে।

4. GestureDetector
   - Ink splash ছাড়া gesture recognition।

5. WidgetStatesController
   - Interactive WidgetState set manage করে।

6. WidgetStateProperty
   - State অনুযায়ী property value resolve করে।

7. InteractiveInkFeatureFactory
   - Ink splash/highlight implementation factory।

8. FocusNode
   - Keyboard focus manage করে।

9. MouseCursor
   - Mouse pointer appearance।

10. ShapeBorder
    - Custom splash clipping shape।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Basic ripple

Material(
  child: InkWell(
    onTap: () => debugPrint('InkWell example 1 tapped'),
    child: const Padding(
      padding: EdgeInsets.all(20),
      child: Text('Tap me'),
    ),
  ),
);

📌 B. Rounded ripple

InkWell(
  onTap: () => debugPrint('InkWell example 2 tapped'),
  borderRadius: BorderRadius.circular(16),
  child: const SizedBox(
    width: 200,
    height: 100,
    child: Center(child: Text('Rounded ripple')),
  ),
);

📌 C. Custom shape

InkWell(
  onTap: () => debugPrint('InkWell example 3 tapped'),
  customBorder: const CircleBorder(),
  child: const SizedBox(
    width: 120,
    height: 120,
    child: Icon(Icons.favorite),
  ),
);

📌 D. State-based overlay

overlayColor: WidgetStateProperty.resolveWith((states) {
  if (states.contains(WidgetState.pressed)) return Colors.teal;
  if (states.contains(WidgetState.hovered)) return Colors.teal.shade100;
  return null;
});

📌 E. Use Ink when decorated

Material(
  child: Ink(
    decoration: BoxDecoration(color: Colors.teal.shade100),
    child: InkWell(
      onTap: () => debugPrint('InkWell example 4 tapped'),
      child: const Padding(
        padding: EdgeInsets.all(20),
        child: Text('Ripple over decoration'),
      ),
    ),
  ),
);

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- InkWell
- InkResponse
- Material
- Ink
- WidgetState
- WidgetStatesController
- WidgetStateProperty
- FocusNode
- MouseCursor
- InteractiveInkFeatureFactory
- ShapeBorder
- GestureDetector

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Run the example and test tap/long-press.
2. Change splashColor and highlightColor.
3. Configure overlayColor for pressed/hovered/focused states.
4. Change radius and borderRadius.
5. Use customBorder with CircleBorder.
6. Compare InkWell and InkResponse.
7. Compare InkWell and GestureDetector.
8. Test keyboard focus and mouse hover.
9. Add a WidgetStatesController and observe states.
10. Build a card with rounded ripple and accessible focus behavior.

================================================================================
*/
