import 'package:material_ui/material_ui.dart';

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
              horizontal: 20,
              vertical: 12,
            ),
          ),
        ),
      ),
      home: Scaffold(
        appBar: AppBar(title: const Text('OutlinedButtonTheme Practice')),
        body:  Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              OutlinedButton(
                onPressed: null,
                child: Text('Disabled action'),
              ),
              OutlinedButton(
                onPressed: _handleTap,
                child: Text('Outlined action'),
              ),
              OutlinedButton.icon(
                onPressed: _handleTap,
                icon: Icon(Icons.edit),
                label: Text('Edit'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  static void _handleTap() {}
}

/*
================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================

1. ThemeData.outlinedButtonTheme-এ OutlinedButtonThemeData assign করা হয়েছে।
2. OutlinedButtonThemeData.style হলো shared ButtonStyle।
3. OutlinedButton.styleFrom() common ButtonStyle তৈরি করে।
4. foregroundColor text/icon color নির্ধারণ করে।
5. side BorderSide দিয়ে outline color ও width configure করা হয়।
6. shape button-এর outline geometry নির্ধারণ করে।
7. onPressed null হলে button disabled হয়।

================================================================================
🇧🇩 3. LEARNING TOPIC – OUTLINEDBUTTONTHEMEDATA
================================================================================

📌 OutlinedButtonThemeData কী?
   - Descendant OutlinedButton widgets-এর default ButtonStyle ধারণকারী immutable configuration।
   - ThemeData.outlinedButtonTheme অথবা OutlinedButtonTheme widget-এর মাধ্যমে provide হয়।

📌 Relationship:
   - OutlinedButtonThemeData: theme configuration object।
   - OutlinedButtonTheme: InheritedTheme widget।
   - OutlinedButton: outlined Material action button।
   - ButtonStyle: widget states অনুযায়ী visual properties resolve করে।

📌 Important:
   1. OutlinedButtonThemeData-এর প্রধান property style।
   2. style null হলে framework/ThemeData defaults ব্যবহৃত হয়।
   3. OutlinedButton.styleFrom() সহজে ButtonStyle তৈরি করে।
   4. side হলো state-based BorderSide property।
   5. shape হলো state-based OutlinedBorder property।
   6. overlayColor pressed/hovered/focused overlay configure করে।
   7. Disabled/hovered/focused/pressed states-এর জন্য WidgetStateProperty ব্যবহার করা যায়।
   8. Local OutlinedButton.style inherited theme override করতে পারে।

📌 শেখার লক্ষ্য:
   - OutlinedButtonThemeData ও OutlinedButtonTheme-এর পার্থক্য বোঝা।
   - ThemeData.outlinedButtonTheme configure করা।
   - side ও shape style করা।
   - ButtonStyle state properties ব্যবহার করা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – OUTLINEDBUTTONTHEMEDATA
================================================================================

📌 Constructor:

const OutlinedButtonThemeData({
  ButtonStyle? style,
})

1. style → ButtonStyle?
   - Default null।
   - Descendant OutlinedButton-এর default visual style।

📌 OutlinedButtonThemeData-এর সরাসরি copyWith() method নেই।
   - নতুন style দিয়ে নতুন OutlinedButtonThemeData তৈরি করো।

📌 Static method:

OutlinedButtonThemeData.lerp(
     OutlinedButtonThemeData? a,
     OutlinedButtonThemeData? b,
     double t,
   ) → OutlinedButtonThemeData?
   - দুই theme data-এর মধ্যে interpolation করে।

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
   - Descendant OutlinedButton-এর style configuration।

2. child → Widget
   - Required।
   - যে subtree theme inherit করবে।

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
  Clip? clipBehavior,
  MaterialStatesController? statesController,
})

📌 OutlinedButton.icon({
  Key? key,
  required Widget icon,
  required Widget label,
  required VoidCallback? onPressed,
  ...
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

6. focusNode/autofocus
   - Keyboard focus configuration।

7. clipBehavior → Clip
   - Default Clip.none।

8. statesController → WidgetStatesController?
   - Button state externally observe/control করার controller।

================================================================================
🇧🇩 4.3 OUTLINEDBUTTON.STYLEFROM – COMMON PARAMETERS
================================================================================

OutlinedButton.styleFrom({
  Color? foregroundColor,
  Color? backgroundColor,
  Color? disabledForegroundColor,
  Color? disabledBackgroundColor,
  Color? shadowColor,
  Color? surfaceTintColor,
  Color? iconColor,
  double? iconSize,
  IconAlignment? iconAlignment,
  Color? disabledIconColor,
  Color? overlayColor,
  double? elevation,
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
  ButtonLayerBuilder? backgroundBuilder,
  ButtonLayerBuilder? foregroundBuilder,
})

📌 styleFrom() একটি helper; ButtonStyle object ফেরত দেয়।

================================================================================
🇧🇩 4.4 BUTTONSTYLE – IMPORTANT PROPERTIES
================================================================================

1. foregroundColor → WidgetStateProperty<Color?>?
2. backgroundColor → WidgetStateProperty<Color?>?
3. overlayColor → WidgetStateProperty<Color?>?
4. shadowColor → WidgetStateProperty<Color?>?
5. surfaceTintColor → WidgetStateProperty<Color?>?
6. elevation → WidgetStateProperty<double?>?
7. textStyle → WidgetStateProperty<TextStyle?>?
8. padding → WidgetStateProperty<EdgeInsetsGeometry?>?
9. minimumSize → WidgetStateProperty<Size?>?
10. fixedSize → WidgetStateProperty<Size?>?
11. maximumSize → WidgetStateProperty<Size?>?
12. side → WidgetStateProperty<BorderSide?>?
13. shape → WidgetStateProperty<OutlinedBorder?>?
14. mouseCursor → WidgetStateProperty<MouseCursor?>?
15. visualDensity → VisualDensity?
16. tapTargetSize → MaterialTapTargetSize?
17. animationDuration → Duration?
18. enableFeedback → bool?
19. alignment → AlignmentGeometry?
20. splashFactory → InteractiveInkFeatureFactory?
21. iconColor → WidgetStateProperty<Color?>?
22. iconSize → WidgetStateProperty<double?>?
23. iconAlignment → IconAlignment?
24. backgroundBuilder → ButtonLayerBuilder?
25. foregroundBuilder → ButtonLayerBuilder?

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. OutlinedButton
   - Border/outline emphasis action button।

2. OutlinedButtonTheme
   - Theme data descendant buttons-এ provide করে।

3. OutlinedButtonThemeData
   - ButtonStyle theme configuration।

4. ButtonStyle
   - State-based button appearance।

5. ButtonStyleButton
   - Material button family base implementation।

6. WidgetStateProperty
   - Widget states অনুযায়ী style value resolve করে।

7. MaterialStatesController
   - Button state externally manage/observe করে; এটি WidgetStatesController-এর Material alias।

8. BorderSide
   - Button outline color/width।

9. OutlinedBorder
   - Button shape।

10. MaterialTapTargetSize
    - Minimum interaction target sizing behavior।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Global theme

ThemeData(
  outlinedButtonTheme: OutlinedButtonThemeData(
    style: OutlinedButton.styleFrom(
      foregroundColor: Colors.teal,
      side: const BorderSide(color: Colors.teal, width: 2),
    ),
  ),
);

📌 B. Pill-shaped button

OutlinedButton(
  style: OutlinedButton.styleFrom(
    shape: const StadiumBorder(),
  ),
  onPressed: () {},
  child: const Text('Pill button'),
);

📌 C. State-based outline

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
    style: OutlinedButton.styleFrom(side: const BorderSide(color: Colors.teal)),
  ),
  child: const MyButtonGroup(),
);

📌 E. Disabled state
   - onPressed: null দিয়ে disabled outline style observe করো।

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
- MaterialTapTargetSize

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Run the example and inspect themed buttons.
2. Change foregroundColor.
3. Change BorderSide color and width.
4. Change shape to StadiumBorder.
5. Create disabled button styling.
6. Use WidgetStateProperty for pressed/disabled outline.
7. Create a local OutlinedButtonTheme.
8. Override theme style on one button.
9. Add icon using OutlinedButton.icon().
10. Compare OutlinedButton with TextButton and ElevatedButton.

================================================================================
*/
