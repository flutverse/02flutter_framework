import 'package:flutter/material.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const TextButtonThemePracticeApp());

class TextButtonThemePracticeApp extends StatelessWidget {
  const TextButtonThemePracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        textButtonTheme: TextButtonThemeData(
          style: TextButton.styleFrom(
            foregroundColor: Colors.teal,
            textStyle: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
            padding: const EdgeInsets.symmetric(
              horizontal: 20,
              vertical: 12,
            ),
          ),
        ),
      ),
      home: Scaffold(
        appBar: AppBar(title: const Text('TextButtonTheme Practice')),
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextButton(
                onPressed: () {},
                child: const Text('Text action'),
              ),
              const SizedBox(height: 8),
              TextButton(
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

1. TextButtonThemeData হলো TextButton-এর shared ButtonStyle configuration।
2. ThemeData.textButtonTheme-এ app-wide style দেওয়া হয়েছে।
3. TextButton.styleFrom() common ButtonStyle তৈরি করে।
4. foregroundColor button label/icon color নির্ধারণ করে।
5. textStyle typography configure করে।
6. padding content-এর চারপাশের spacing নির্ধারণ করে।
7. TextButton-এর explicit style inherited theme style override করতে পারে।

================================================================================
🇧🇩 3. LEARNING TOPIC – TEXTBUTTONTHEMEDATA
================================================================================

📌 TextButtonThemeData কী?
   - Descendant TextButton widgets-এর default ButtonStyle ধারণকারী immutable configuration।
   - ThemeData.textButtonTheme অথবা TextButtonTheme widget-এর মাধ্যমে provide হয়।

📌 Relationship:
   - TextButtonThemeData: theme configuration object।
   - TextButtonTheme: InheritedTheme widget।
   - TextButton: low-emphasis text-style action button।
   - ButtonStyle: widget states অনুযায়ী visual properties resolve করে।

📌 Important:
   1. TextButtonThemeData-এর প্রধান property style।
   2. style null হলে TextButton framework/ThemeData defaults ব্যবহার করে।
   3. TextButton.styleFrom() সহজে ButtonStyle তৈরি করে।
   4. ButtonStyle properties WidgetStateProperty হতে পারে।
   5. Pressed/hovered/focused/disabled states-এর জন্য state-based styles configure করা যায়।
   6. TextButton-এর default surface elevation নেই।
   7. onPressed null হলে TextButton disabled হয়।

📌 শেখার লক্ষ্য:
   - TextButtonThemeData ও TextButtonTheme-এর পার্থক্য বোঝা।
   - ThemeData.textButtonTheme configure করা।
   - ButtonStyle ও styleFrom() ব্যবহার করা।
   - TextButton state styles বোঝা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – TEXTBUTTONTHEMEDATA
================================================================================

📌 Constructor:

const TextButtonThemeData({
  ButtonStyle? style,
})

1. style → ButtonStyle?
   - Default null।
   - Descendant TextButton-এর default style।

📌 Methods:

1. copyWith({ButtonStyle? style}) → TextButtonThemeData
   - New style দিয়ে copy তৈরি করে।

2. TextButtonThemeData.lerp(
     TextButtonThemeData? a,
     TextButtonThemeData? b,
     double t,
   ) → TextButtonThemeData?
   - দুইটি theme data-এর মধ্যে interpolation করে।

================================================================================
🇧🇩 4.1 TEXTBUTTONTHEME – INHERITED WIDGET API
================================================================================

📌 Constructor:

const TextButtonTheme({
  Key? key,
  required TextButtonThemeData data,
  required Widget child,
})

1. data → TextButtonThemeData
   - Required।
   - Descendant TextButton-এর theme configuration।

2. child → Widget
   - Required।
   - Theme inherit করা subtree।

📌 Static method:

TextButtonTheme.of(BuildContext context) → TextButtonThemeData
   - Nearest TextButtonTheme ancestor-এর data ফেরত দেয়।

================================================================================
🇧🇩 4.2 TEXTBUTTON – IMPORTANT CONSTRUCTOR PARAMETERS
================================================================================

TextButton({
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
🇧🇩 4.3 TEXTBUTTON.STYLEFROM – COMMON PARAMETERS
================================================================================

TextButton.styleFrom({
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

📌 TextButton.styleFrom() ButtonStyle ফেরত দেয়; elevation/shadow configuration ElevatedButton-এর
   মতো TextButton-এর common styleFrom API নয়।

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

1. TextButton
   - Low-emphasis text action button।

2. TextButtonTheme
   - Theme data descendant TextButton-এ provide করে।

3. TextButtonThemeData
   - ButtonStyle theme configuration।

4. ButtonStyle
   - State-based button appearance।

5. ButtonStyleButton
   - Material button family base implementation।

6. WidgetStateProperty
   - Widget states অনুযায়ী style resolve করে।

7. WidgetStatesController
   - Button states observe/control করে।

8. FocusNode
   - Keyboard focus management।

9. OutlinedBorder
   - Button shape।

10. MaterialTapTargetSize
    - Minimum interaction target sizing।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Global text button theme

ThemeData(
  textButtonTheme: TextButtonThemeData(
    style: TextButton.styleFrom(
      foregroundColor: Colors.teal,
      textStyle: const TextStyle(fontWeight: FontWeight.bold),
    ),
  ),
);

📌 B. Local style

TextButton(
  style: TextButton.styleFrom(
    padding: const EdgeInsets.all(20),
    shape: const StadiumBorder(),
  ),
  onPressed: () {},
  child: const Text('Local style'),
);

📌 C. State-based style

ButtonStyle(
  foregroundColor: WidgetStateProperty.resolveWith((states) {
    if (states.contains(WidgetState.disabled)) return Colors.grey;
    if (states.contains(WidgetState.pressed)) return Colors.teal.shade900;
    return Colors.teal;
  }),
);

📌 D. Local TextButtonTheme

TextButtonTheme(
  data: TextButtonThemeData(
    style: TextButton.styleFrom(foregroundColor: Colors.teal),
  ),
  child: const MyTextButtonGroup(),
);

📌 E. Disabled state
   - onPressed: null দিয়ে disabled style observe করো।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- TextButton
- TextButtonTheme
- TextButtonThemeData
- ButtonStyle
- ButtonStyleButton
- WidgetState
- WidgetStateProperty
- WidgetStatesController
- FocusNode
- OutlinedBorder
- MaterialTapTargetSize

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Run the example and inspect themed TextButtons.
2. Change foregroundColor.
3. Change textStyle and padding.
4. Configure hover/pressed/disabled states.
5. Change shape and minimumSize.
6. Create a local TextButtonTheme.
7. Override style on one button.
8. Test keyboard focus and hover.
9. Compare TextButton and ElevatedButton.
10. Build a consistent text-action button theme.

================================================================================
*/
