import 'package:material_ui/material_ui.dart';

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
              horizontal: 16,
              vertical: 10,
            ),
          ),
        ),
      ),
      home: Scaffold(
        appBar: AppBar(title: const Text('TextButtonTheme Practice')),
        body:  Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextButton(
                onPressed: null,
                child: Text('Disabled action'),
              ),
              TextButton(
                onPressed: _handleTap,
                child: Text('Text action'),
              ),
              TextButton.icon(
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

1. ThemeData.textButtonTheme-এ TextButtonThemeData assign করা হয়েছে।
2. TextButtonThemeData.style হলো shared ButtonStyle।
3. TextButton.styleFrom() common style তৈরি করে।
4. foregroundColor text/icon color নির্ধারণ করে।
5. textStyle ও padding button content appearance/spacing control করে।
6. onPressed null হলে button disabled হয়।
7. TextButton.icon() icon ও label পাশাপাশি দেখায়।

================================================================================
🇧🇩 3. LEARNING TOPIC – TEXTBUTTONTHEMEDATA
================================================================================

📌 TextButtonThemeData কী?
   - Descendant TextButton widgets-এর default ButtonStyle ধারণকারী immutable configuration।
   - ThemeData.textButtonTheme অথবা TextButtonTheme widget-এর মাধ্যমে provide হয়।

📌 Relationship:
   - TextButtonThemeData: theme configuration object।
   - TextButtonTheme: InheritedTheme widget।
   - TextButton: low-emphasis Material action button।
   - ButtonStyle: widget states অনুযায়ী visual properties resolve করে।

📌 Important:
   1. TextButtonThemeData-এর প্রধান property style।
   2. style null হলে TextButton framework/ThemeData defaults ব্যবহার করে।
   3. TextButton.styleFrom() সহজে ButtonStyle তৈরি করে।
   4. ButtonStyle properties WidgetStateProperty হতে পারে।
   5. Disabled/hovered/focused/pressed states-এর জন্য state-based style configure করা যায়।
   6. TextButton background সাধারণত transparent; এটি ElevatedButton-এর মতো elevated surface নয়।
   7. TextButton onPressed null হলে disabled হয়।
   8. Local TextButton.style inherited theme style override করতে পারে।

📌 শেখার লক্ষ্য:
   - TextButtonThemeData ও TextButtonTheme-এর পার্থক্য বোঝা।
   - ThemeData.textButtonTheme configure করা।
   - ButtonStyle ও styleFrom() ব্যবহার করা।
   - WidgetState-based button appearance বোঝা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – TEXTBUTTONTHEMEDATA
================================================================================

📌 Constructor:

const TextButtonThemeData({
  ButtonStyle? style,
})

1. style → ButtonStyle?
   - Default null।
   - Descendant TextButton-এর default visual style।

📌 TextButtonThemeData-এর সরাসরি copyWith() method নেই।
   - নতুন style দিয়ে নতুন TextButtonThemeData তৈরি করো।

📌 Static method:

TextButtonThemeData.lerp(
     TextButtonThemeData? a,
     TextButtonThemeData? b,
     double t,
   ) → TextButtonThemeData?
   - দুই theme data-এর মধ্যে interpolation করে।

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
   - Descendant TextButton-এর style configuration।

2. child → Widget
   - Required।
   - যে subtree theme inherit করবে।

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
  Clip? clipBehavior,
  MaterialStatesController? statesController,
})

📌 TextButton.icon({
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

4. onHover → ValueChanged<bool>?
   - Hover state callback।

5. onFocusChange → ValueChanged<bool>?
   - Focus state callback।

6. style → ButtonStyle?
   - Local style; inherited theme override করে।

7. focusNode/autofocus
   - Keyboard focus configuration।

8. clipBehavior → Clip
   - Default Clip.none।

9. statesController → WidgetStatesController?
   - Button state externally observe/control করার controller।

================================================================================
🇧🇩 4.3 TEXTBUTTON.STYLEFROM – COMMON PARAMETERS
================================================================================

TextButton.styleFrom({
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

1. TextButton
   - Low-emphasis text action button।

2. TextButtonTheme
   - Theme data descendant buttons-এ provide করে।

3. TextButtonThemeData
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
  textButtonTheme: TextButtonThemeData(
    style: TextButton.styleFrom(
      foregroundColor: Colors.teal,
      padding: const EdgeInsets.all(16),
    ),
  ),
);

📌 B. Local style

TextButton(
  style: TextButton.styleFrom(
    foregroundColor: Colors.teal,
    textStyle: const TextStyle(fontWeight: FontWeight.bold),
  ),
  onPressed: () {},
  child: const Text('Local style'),
);

📌 C. State-based ButtonStyle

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
  child: const MyButtonGroup(),
);

📌 E. Disabled state
   - onPressed: null দিয়ে disabled appearance observe করো।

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

1. Run the example and inspect themed buttons.
2. Change foregroundColor and textStyle.
3. Change padding and shape.
4. Create disabled button styling.
5. Use WidgetStateProperty for pressed/disabled colors.
6. Create a local TextButtonTheme.
7. Override theme style on one button.
8. Add icon using TextButton.icon().
9. Test keyboard focus and hover.
10. Compare TextButton with ElevatedButton and OutlinedButton.

================================================================================
*/
