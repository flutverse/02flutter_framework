import 'package:flutter/material.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const OutlinedButtonThemePracticeApp());

class OutlinedButtonThemePracticeApp extends StatelessWidget {
  const OutlinedButtonThemePracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        outlinedButtonTheme: OutlinedButtonThemeData(
          style: OutlinedButton.styleFrom(
            foregroundColor: Colors.teal,
            side: const BorderSide(color: Colors.teal, width: 2),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            padding: const EdgeInsets.symmetric(
              horizontal: 24,
              vertical: 12,
            ),
          ),
        ),
      ),
      home: Scaffold(
        appBar: AppBar(title: const Text('OutlinedButtonTheme Practice')),
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              OutlinedButton(
                onPressed: () {},
                child: const Text('Outlined action'),
              ),
              const SizedBox(height: 8),
              OutlinedButton(
                onPressed: () {},
                child: const Text('Second action'),
              ),
            ],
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

1. OutlinedButtonThemeData হলো OutlinedButton-এর shared ButtonStyle configuration।
2. ThemeData.outlinedButtonTheme-এ app-wide style দেওয়া হয়েছে।
3. OutlinedButton.styleFrom() common ButtonStyle তৈরি করে।
4. foregroundColor button label/icon color নির্ধারণ করে।
5. side border color ও width নির্ধারণ করে।
6. shape border geometry configure করে।
7. padding button content-এর চারপাশের spacing নির্ধারণ করে।
8. OutlinedButton-এর explicit style inherited theme style override করতে পারে।

================================================================================
🇧🇩 3. LEARNING TOPIC – OUTLINEDBUTTONTHEMEDATA
================================================================================

📌 OutlinedButtonThemeData কী?
   - Descendant OutlinedButton widgets-এর default ButtonStyle ধারণকারী immutable configuration।
   - ThemeData.outlinedButtonTheme অথবা OutlinedButtonTheme widget-এর মাধ্যমে provide হয়।

📌 Relationship:
   - OutlinedButtonThemeData: theme configuration object।
   - OutlinedButtonTheme: InheritedTheme widget।
   - OutlinedButton: visible border-সহ Material action button।
   - ButtonStyle: WidgetState অনুযায়ী visual properties resolve করে।

📌 Important:
   1. OutlinedButtonThemeData-এর প্রধান property style।
   2. style null হলে OutlinedButton framework/ThemeData defaults ব্যবহার করে।
   3. OutlinedButton.styleFrom() ButtonStyle helper।
   4. side property border appearance configure করে।
   5. shape property border/outline geometry configure করে।
   6. ButtonStyle state-based colors, side ও shape resolve করতে পারে।
   7. onPressed null হলে button disabled হয়।

📌 শেখার লক্ষ্য:
   - OutlinedButtonThemeData ও OutlinedButtonTheme-এর পার্থক্য বোঝা।
   - ThemeData.outlinedButtonTheme configure করা।
   - side ও shape configure করা।
   - State-based ButtonStyle বোঝা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – OUTLINEDBUTTONTHEMEDATA
================================================================================

📌 Constructor:

const OutlinedButtonThemeData({
  ButtonStyle? style,
})

1. style → ButtonStyle?
   - Default null।
   - Descendant OutlinedButton-এর default style।

📌 Methods:

1. copyWith({ButtonStyle? style}) → OutlinedButtonThemeData
   - New style দিয়ে copy তৈরি করে।

2. OutlinedButtonThemeData.lerp(
     OutlinedButtonThemeData? a,
     OutlinedButtonThemeData? b,
     double t,
   ) → OutlinedButtonThemeData?
   - দুইটি theme data-এর মধ্যে interpolation করে।

================================================================================
🇧🇩 4.1 OUTLINEDBUTTONTHEME – INHERITED WIDGET API
================================================================================

📌 Constructor:

const OutlinedButtonTheme({
  Key? key,
  required OutlinedButtonThemeData data,
  required Widget child,
})

1. data → OutlinedButtonThemeData
   - Required।
   - Descendant OutlinedButton-এর theme configuration।

2. child → Widget
   - Required।
   - Theme inherit করা subtree।

📌 Static method:

OutlinedButtonTheme.of(BuildContext context) → OutlinedButtonThemeData
   - Nearest OutlinedButtonTheme ancestor-এর data ফেরত দেয়।

================================================================================
🇧🇩 4.2 OUTLINEDBUTTON – IMPORTANT CONSTRUCTOR PARAMETERS
================================================================================

OutlinedButton({
  Key? key,
  required Widget? child,
  required VoidCallback? onPressed,
  VoidCallback? onLongPress,
  ValueChanged<bool>? onHover,
  ValueChanged<bool>? onFocusChange,
  ButtonStyle? style,
  FocusNode? focusNode,
  bool autofocus = false,
  Clip clipBehavior = Clip.none,
  WidgetStatesController? statesController,
})

1. child → Widget?
   - Button content।

2. onPressed → VoidCallback?
   - Required; null হলে disabled।

3. onLongPress → VoidCallback?
   - Long-press callback।

4. onHover/onFocusChange
   - Hover/focus state callbacks।

5. style → ButtonStyle?
   - Local style; theme style override করে।

6. focusNode → FocusNode?
   - Keyboard focus node।

7. autofocus → bool
   - Default false।

8. clipBehavior → Clip
   - Default Clip.none।

9. statesController → WidgetStatesController?
   - Interactive states observe/control করার controller।

================================================================================
🇧🇩 4.3 OUTLINEDBUTTON.STYLEFROM – COMMON PARAMETERS
================================================================================

OutlinedButton.styleFrom({
  Color? foregroundColor,
  Color? backgroundColor,
  Color? disabledForegroundColor,
  Color? disabledBackgroundColor,
  Color? overlayColor,
  TextStyle? textStyle,
  EdgeInsetsGeometry? padding,
  Size? minimumSize,
  Size? fixedSize,
  Size? maximumSize,
  BorderSide? side,
  OutlinedBorder? shape,
  MouseCursor? enabledMouseCursor,
  MouseCursor? disabledMouseCursor,
  VisualDensity? visualDensity,
  MaterialTapTargetSize? tapTargetSize,
  Duration? animationDuration,
  bool? enableFeedback,
  AlignmentGeometry? alignment,
  InteractiveInkFeatureFactory? splashFactory,
})

📌 side: BorderSide? outline-এর color/width/style configure করে।
📌 shape: OutlinedBorder button geometry configure করে।

================================================================================
🇧🇩 4.4 BUTTONSTYLE – IMPORTANT PROPERTIES
================================================================================

1. foregroundColor → WidgetStateProperty<Color?>?
2. backgroundColor → WidgetStateProperty<Color?>?
3. overlayColor → WidgetStateProperty<Color?>?
4. textStyle → WidgetStateProperty<TextStyle?>?
5. padding → WidgetStateProperty<EdgeInsetsGeometry?>?
6. minimumSize → WidgetStateProperty<Size?>?
7. fixedSize → WidgetStateProperty<Size?>?
8. maximumSize → WidgetStateProperty<Size?>?
9. side → WidgetStateProperty<BorderSide?>?
10. shape → WidgetStateProperty<OutlinedBorder?>?
11. mouseCursor → WidgetStateProperty<MouseCursor?>?
12. visualDensity → VisualDensity?
13. tapTargetSize → MaterialTapTargetSize?
14. animationDuration → Duration?
15. enableFeedback → bool?
16. alignment → AlignmentGeometry?
17. splashFactory → InteractiveInkFeatureFactory?

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. OutlinedButton
   - Border/outline-সহ Material action button।

2. OutlinedButtonTheme
   - Theme data descendant OutlinedButton-এ provide করে।

3. OutlinedButtonThemeData
   - ButtonStyle theme configuration।

4. ButtonStyle
   - State-based button appearance।

5. ButtonStyleButton
   - Material button family base implementation।

6. WidgetStateProperty
   - Widget states অনুযায়ী style resolve করে।

7. WidgetStatesController
   - Button states observe/control করে।

8. BorderSide
   - Outline color/width/style।

9. OutlinedBorder
   - Button shape।

10. FocusNode
    - Keyboard focus management।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Global outline style

ThemeData(
  outlinedButtonTheme: OutlinedButtonThemeData(
    style: OutlinedButton.styleFrom(
      foregroundColor: Colors.teal,
      side: const BorderSide(color: Colors.teal, width: 2),
    ),
  ),
);

📌 B. Stadium shape

OutlinedButton(
  style: OutlinedButton.styleFrom(
    shape: const StadiumBorder(),
  ),
  onPressed: () {},
  child: const Text('Pill button'),
);

📌 C. State-based side

ButtonStyle(
  side: WidgetStateProperty.resolveWith((states) {
    if (states.contains(WidgetState.disabled)) {
      return const BorderSide(color: Colors.grey);
    }
    if (states.contains(WidgetState.pressed)) {
      return const BorderSide(color: Colors.teal, width: 3);
    }
    return const BorderSide(color: Colors.teal, width: 1);
  }),
);

📌 D. Local OutlinedButtonTheme

OutlinedButtonTheme(
  data: OutlinedButtonThemeData(
    style: OutlinedButton.styleFrom(
      side: const BorderSide(color: Colors.teal),
    ),
  ),
  child: const MyOutlinedButtonGroup(),
);

📌 E. Disabled state
   - onPressed: null দিয়ে disabled border/foreground style observe করো।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- OutlinedButton
- OutlinedButtonTheme
- OutlinedButtonThemeData
- ButtonStyle
- ButtonStyleButton
- WidgetState
- WidgetStateProperty
- WidgetStatesController
- BorderSide
- OutlinedBorder
- FocusNode

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Run the example and inspect outlined buttons.
2. Change border color and width.
3. Change shape to StadiumBorder.
4. Change padding and minimumSize.
5. Configure hover/pressed/disabled side.
6. Create a local OutlinedButtonTheme.
7. Override style on one button.
8. Test keyboard focus and hover.
9. Compare OutlinedButton with TextButton and ElevatedButton.
10. Build a reusable outlined action button theme.

================================================================================
*/
