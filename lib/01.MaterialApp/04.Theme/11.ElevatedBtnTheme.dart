import 'package:material_ui/material_ui.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const ElevatedButtonThemePracticeApp());

class ElevatedButtonThemePracticeApp extends StatelessWidget {
  const ElevatedButtonThemePracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.teal,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(
              horizontal: 24,
              vertical: 16,
            ),
            elevation: 4,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
      ),
      home: Scaffold(
        appBar: AppBar(title: const Text('ElevatedButtonTheme Practice')),
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ElevatedButton(
                onPressed: () {},
                child: const Text('Primary action'),
              ),
              const SizedBox(height: 12),
              ElevatedButton(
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

1. ElevatedButtonThemeData হলো ElevatedButton-এর shared ButtonStyle configuration।
2. ThemeData.elevatedButtonTheme-এ app-wide style দেওয়া হয়েছে।
3. ElevatedButton.styleFrom() common ButtonStyle তৈরি করার helper।
4. backgroundColor/foregroundColor button surface ও text/icon color নির্ধারণ করে।
5. padding button-এর content inset নির্ধারণ করে।
6. elevation ও shape button-এর Material surface configure করে।
7. ElevatedButton-এর explicit style inherited theme style override করতে পারে।

================================================================================
🇧🇩 3. LEARNING TOPIC – ELEVATEDBUTTONTHEMEDATA
================================================================================

📌 ElevatedButtonThemeData কী?
   - Descendant ElevatedButton widgets-এর default ButtonStyle ধারণকারী immutable configuration।
   - ThemeData.elevatedButtonTheme অথবা ElevatedButtonTheme widget-এর মাধ্যমে provide হয়।

📌 Relationship:
   - ElevatedButtonThemeData: theme configuration object।
   - ElevatedButtonTheme: InheritedTheme widget।
   - ElevatedButton: interactive button widget।
   - ButtonStyle: button states অনুযায়ী visual properties resolve করে।

📌 Important:
   1. ElevatedButtonThemeData-এর প্রধান property style।
   2. style null হলে ElevatedButton framework/ThemeData defaults ব্যবহার করে।
   3. ElevatedButton.styleFrom() সহজে ButtonStyle তৈরি করে।
   4. ButtonStyle-এর properties WidgetStateProperty হতে পারে।
   5. Disabled/hovered/focused/pressed states-এর জন্য state-based style configure করা যায়।
   6. ElevatedButton onPressed null হলে disabled হয়।

📌 শেখার লক্ষ্য:
   - ElevatedButtonThemeData ও ElevatedButtonTheme-এর পার্থক্য বোঝা।
   - ThemeData.elevatedButtonTheme configure করা।
   - ButtonStyle ও styleFrom() ব্যবহার করা।
   - WidgetState-based button appearance বোঝা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – ELEVATEDBUTTONTHEMEDATA
================================================================================

📌 Constructor:

const ElevatedButtonThemeData({
  ButtonStyle? style,
})

1. style → ButtonStyle?
   - Default null।
   - Descendant ElevatedButton-এর default visual style।

📌 ElevatedButtonThemeData-এর সরাসরি copyWith() method নেই।
   - style প্রয়োজনমতো ButtonStyle.merge() করে নতুন ElevatedButtonThemeData তৈরি করো।

📌 Static method:

ElevatedButtonThemeData.lerp(
  ElevatedButtonThemeData? a,
  ElevatedButtonThemeData? b,
  double t,
) → ElevatedButtonThemeData?
   - দুইটি theme data-এর মধ্যে interpolation করে।

================================================================================
🇧🇩 4.1 ELEVATEDBUTTONTHEME – INHERITED WIDGET API
================================================================================

📌 Constructor:

const ElevatedButtonTheme({
  Key? key,
  required ElevatedButtonThemeData data,
  required Widget child,
})

1. data → ElevatedButtonThemeData
   - Required।
   - Descendant ElevatedButton-এর style configuration।

2. child → Widget
   - Required।
   - যে subtree theme inherit করবে।

📌 Static method:

ElevatedButtonTheme.of(BuildContext context) → ElevatedButtonThemeData
   - Nearest ElevatedButtonTheme ancestor-এর data ফেরত দেয়।

================================================================================
🇧🇩 4.2 ELEVATEDBUTTON – IMPORTANT CONSTRUCTOR PARAMETERS
================================================================================

ElevatedButton({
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

1. child → Widget?
   - Button content।

2. onPressed → VoidCallback?
   - Required parameter; null হলে disabled।

3. onLongPress → VoidCallback?
   - Long-press callback।

4. onHover → ValueChanged<bool>?
   - Hover state callback।

5. onFocusChange → ValueChanged<bool>?
   - Focus state callback।

6. style → ButtonStyle?
   - Local style; theme style override করে।

7. focusNode → FocusNode?
   - Keyboard focus node।

8. autofocus → bool
   - Default false।

9. clipBehavior → Clip
   - Default Clip.none।

10. statesController → WidgetStatesController?
    - Button states externally observe/control করার controller।

================================================================================
🇧🇩 4.3 ELEVATEDBUTTON.STYLEFROM – COMMON PARAMETERS
================================================================================

ElevatedButton.styleFrom({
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

1. ElevatedButton
   - Raised Material action button।

2. ElevatedButtonTheme
   - Theme data descendant buttons-এ provide করে।

3. ElevatedButtonThemeData
   - ButtonStyle theme configuration।

4. ButtonStyle
   - State-based button appearance।

5. ButtonStyleButton
   - Material button family base implementation।

6. WidgetStateProperty
   - Widget states অনুযায়ী style value resolve করে।

7. MaterialStatesController
   - Button state externally manage/observe করে; এটি WidgetStatesController-এর Material alias।

8. FocusNode
   - Keyboard focus management।

9. OutlinedBorder
   - Button shape।

10. MaterialTapTargetSize
    - Minimum interaction target sizing behavior।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Global button theme

ThemeData(
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: Colors.teal,
      foregroundColor: Colors.white,
    ),
  ),
);

📌 B. Local button style

ElevatedButton(
  style: ElevatedButton.styleFrom(
    padding: const EdgeInsets.all(20),
    shape: const StadiumBorder(),
  ),
  onPressed: () {},
  child: const Text('Local style'),
);

📌 C. State-based ButtonStyle

ButtonStyle(
  backgroundColor: WidgetStateProperty.resolveWith((states) {
    if (states.contains(WidgetState.disabled)) return Colors.grey;
    if (states.contains(WidgetState.pressed)) return Colors.teal.shade900;
    return Colors.teal;
  }),
);

📌 D. Local ElevatedButtonTheme

ElevatedButtonTheme(
  data: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(backgroundColor: Colors.teal),
  ),
  child: const MyButtonGroup(),
);

📌 E. Disabled state
   - onPressed: null দিয়ে disabled style observe করো।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- ElevatedButton
- ElevatedButtonTheme
- ElevatedButtonThemeData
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

1. Run the example and inspect themed buttons.
2. Change backgroundColor and foregroundColor.
3. Change padding and elevation.
4. Use a StadiumBorder shape.
5. Create disabled button styling.
6. Use WidgetStateProperty for pressed/disabled colors.
7. Create a local ElevatedButtonTheme.
8. Override theme style on one button.
9. Test keyboard focus and hover.
10. Build a reusable button theme for an application.

================================================================================
*/
