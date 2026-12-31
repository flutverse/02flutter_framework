import 'package:flutter/material.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const FABThemePracticeApp());

class FABThemePracticeApp extends StatelessWidget {
  const FABThemePracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        floatingActionButtonTheme: FloatingActionButtonThemeData(
          backgroundColor: Colors.teal,
          foregroundColor: Colors.white,
          elevation: 8,
          focusElevation: 8,
          hoverElevation: 8,
          highlightElevation: 8,
          disabledElevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          enableFeedback: true,
        ),
      ),
      home: Scaffold(
        appBar: AppBar(title: const Text('FAB Theme Practice')),
        body: const Center(child: Text('Floating action button theme')),
        floatingActionButton: FloatingActionButton(
          onPressed: () {},
          tooltip: 'Add item',
          child: const Icon(Icons.add),
        ),
      ),
    );
  }
}

/*
================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================

1. FloatingActionButtonThemeData হলো FAB family-এর shared visual configuration।
2. ThemeData.floatingActionButtonTheme-এ app-wide defaults দেওয়া হয়েছে।
3. backgroundColor ও foregroundColor FAB surface/icon colors নির্ধারণ করে।
4. elevation, focusElevation, hoverElevation, highlightElevation ও disabledElevation
   interaction states-এর shadow depth configure করে।
5. shape FAB surface geometry নির্ধারণ করে।
6. Scaffold.floatingActionButton slot-এ FAB রাখা হয়েছে।
7. FloatingActionButton-এর explicit properties inherited theme override করতে পারে।

================================================================================
🇧🇩 3. LEARNING TOPIC – FLOATINGACTIONBUTTONTHEMEDATA
================================================================================

📌 FloatingActionButtonThemeData কী?
   - FloatingActionButton widgets-এর default appearance/behavior configuration।
   - ThemeData.floatingActionButtonTheme অথবা FloatingActionButtonTheme widget-এর মাধ্যমে provide হয়।
   - এটি Widget নয়; immutable theme data class।

📌 Relationship:
   - FloatingActionButtonThemeData: configuration object।
   - FloatingActionButtonTheme: InheritedTheme widget।
   - FloatingActionButton: screen-এর primary floating action trigger।

📌 Important:
   1. FAB theme-এর সব properties optional; null হলে widget/theme fallback values ব্যবহৃত হয়।
   2. ThemeData.floatingActionButtonTheme app-wide defaults provide করে।
   3. Local FAB properties theme values override করে।
   4. mini/isExtended FAB widget configuration; এগুলো FloatingActionButtonThemeData property নয়।
   5. Tooltip ও heroTag FAB widget-এর property; theme data নয়।
   6. Scaffold.floatingActionButton FAB-এর common placement slot।

📌 শেখার লক্ষ্য:
   - FABThemeData ও FloatingActionButtonTheme-এর পার্থক্য বোঝা।
   - ThemeData.floatingActionButtonTheme configure করা।
   - State-specific elevation configure করা।
   - Small/large/extended FAB variants বোঝা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – FLOATINGACTIONBUTTONTHEMEDATA
================================================================================

📌 Constructor:

FloatingActionButtonThemeData({
  Color? foregroundColor,
  Color? backgroundColor,
  Color? focusColor,
  Color? hoverColor,
  Color? splashColor,
  double? elevation,
  double? focusElevation,
  double? hoverElevation,
  double? highlightElevation,
  double? disabledElevation,
  ShapeBorder? shape,
  bool? enableFeedback,
  double? extendedIconLabelSpacing,
  EdgeInsetsGeometry? extendedPadding,
  TextStyle? extendedTextStyle,
  IconThemeData? extendedIconTheme,
  BoxConstraints? sizeConstraints,
  BoxConstraints? smallSizeConstraints,
  BoxConstraints? largeSizeConstraints,
  BoxConstraints? extendedSizeConstraints,
  MouseCursor? mouseCursor,
})

1. foregroundColor → Color?
   - FAB icon/foreground color।

2. backgroundColor → Color?
   - FAB surface color।

3. focusColor → Color?
   - Focus state overlay color।

4. hoverColor → Color?
   - Hover state overlay color।

5. splashColor → Color?
   - Splash color।

6. elevation → double?
   - Default elevation।

7. focusElevation → double?
   - Focus state elevation।

8. hoverElevation → double?
   - Hover state elevation।

9. highlightElevation → double?
   - Pressed/highlight state elevation।

10. disabledElevation → double?
    - Disabled state elevation।

11. shape → ShapeBorder?
    - FAB surface shape।

12. enableFeedback → bool?
    - Acoustic/haptic feedback enable করবে কি না।

13. extendedIconLabelSpacing → double?
    - Extended FAB icon ও label-এর spacing।

14. extendedPadding → EdgeInsetsGeometry?
    - Extended FAB content padding।

15. extendedTextStyle → TextStyle?
    - Extended FAB label style।

16. extendedIconTheme → IconThemeData?
    - Extended FAB icon theme।

17. sizeConstraints → BoxConstraints?
    - Regular FAB size constraints।

18. smallSizeConstraints → BoxConstraints?
    - Small FAB size constraints।

19. largeSizeConstraints → BoxConstraints?
    - Large FAB size constraints।

20. extendedSizeConstraints → BoxConstraints?
    - Extended FAB size constraints।

21. mouseCursor → MouseCursor?
    - Pointer hover cursor।

================================================================================
🇧🇩 4.1 FLOATINGACTIONBUTTONTHEMEDATA – METHODS
================================================================================

1. copyWith({...}) → FloatingActionButtonThemeData
   - Selected values override করে নতুন theme data তৈরি করে।

2. FloatingActionButtonThemeData.lerp(
     FloatingActionButtonThemeData? a,
     FloatingActionButtonThemeData? b,
     double t,
   ) → FloatingActionButtonThemeData?
   - দুইটি FAB theme-এর মধ্যে interpolation করে।

================================================================================
🇧🇩 4.2 FLOATINGACTIONBUTTONTHEME – INHERITED WIDGET API
================================================================================

📌 Constructor:

const FloatingActionButtonTheme({
  Key? key,
  required FloatingActionButtonThemeData data,
  required Widget child,
})

1. data → FloatingActionButtonThemeData
   - Required।
   - Descendant FAB widgets-এর theme configuration।

2. child → Widget
   - Required।
   - Theme inherit করা subtree।

📌 Static method:

FloatingActionButtonTheme.of(BuildContext context)
    → FloatingActionButtonThemeData

   - Nearest FloatingActionButtonTheme ancestor-এর data ফেরত দেয়।

================================================================================
🇧🇩 4.3 FLOATINGACTIONBUTTON – IMPORTANT CONSTRUCTORS
================================================================================

📌 A. FloatingActionButton()

FloatingActionButton({
  Key? key,
  Widget? child,
  String? tooltip,
  Object? heroTag,
  Color? foregroundColor,
  Color? backgroundColor,
  Color? focusColor,
  Color? hoverColor,
  Color? splashColor,
  Object? elevation,
  double? focusElevation,
  double? hoverElevation,
  double? highlightElevation,
  double? disabledElevation,
  VoidCallback? onPressed,
  MouseCursor? mouseCursor,
  bool mini = false,
  ShapeBorder? shape,
  Clip clipBehavior = Clip.none,
  FocusNode? focusNode,
  bool autofocus = false,
  MaterialTapTargetSize? materialTapTargetSize,
  bool isExtended = false,
  bool enableFeedback = true,
})

📌 B. FloatingActionButton.small()
   - Small FAB variant।

📌 C. FloatingActionButton.large()
   - Large FAB variant।

📌 D. FloatingActionButton.extended()
   - Label-সহ extended FAB; icon optional।

📌 Common widget properties:
   - onPressed null হলে disabled।
   - tooltip accessibility/hover hint।
   - heroTag route transition-এর Hero identity।
   - mini/isExtended FAB variant/layout configure করে।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. FloatingActionButton
   - Floating action button widget।

2. FloatingActionButtonTheme
   - Theme data descendant FAB-এ provide করে।

3. FloatingActionButtonThemeData
   - FAB visual configuration object।

4. Scaffold
   - floatingActionButton placement slot দেয়।

5. ShapeBorder
   - FAB shape।

6. BoxConstraints
   - FAB size constraints।

7. IconThemeData
   - Extended FAB icon styling।

8. Hero
   - FAB route transition animation identity।

9. ThemeData
   - App-wide FAB theme।

10. MouseCursor
    - Mouse pointer appearance।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Small FAB

FloatingActionButton.small(
  onPressed: () {},
  child: const Icon(Icons.add),
);

📌 B. Large FAB

FloatingActionButton.large(
  onPressed: () {},
  child: const Icon(Icons.add),
);

📌 C. Extended FAB

FloatingActionButton.extended(
  onPressed: () {},
  icon: const Icon(Icons.add),
  label: const Text('Create'),
);

📌 D. Local theme

FloatingActionButtonTheme(
  data: const FloatingActionButtonThemeData(
    backgroundColor: Colors.teal,
    foregroundColor: Colors.white,
  ),
  child: const MyFAB(),
);

📌 E. State elevation
   - focusElevation, hoverElevation, highlightElevation ও disabledElevation compare করো।

📌 F. Theme override
   - ThemeData values set করে individual FAB-এ backgroundColor/shape override করো।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- FloatingActionButton
- FloatingActionButtonTheme
- FloatingActionButtonThemeData
- Scaffold
- ShapeBorder
- BoxConstraints
- IconThemeData
- Hero
- ThemeData
- MouseCursor
- FloatingActionButtonLocation

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Run the example and inspect FAB theme.
2. Change backgroundColor and foregroundColor.
3. Change elevation for focus/hover/pressed/disabled states.
4. Change shape to CircleBorder and RoundedRectangleBorder.
5. Create small and large FAB variants.
6. Create an extended FAB with icon and label.
7. Configure extendedPadding and extendedIconLabelSpacing.
8. Create a local FloatingActionButtonTheme.
9. Override theme properties on one FAB.
10. Build a Scaffold with a themed FAB and custom location.

================================================================================
*/
