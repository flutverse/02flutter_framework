import 'package:material_ui/material_ui.dart';

void main() => runApp(const FloatingActionButtonThemePracticeApp());

class FloatingActionButtonThemePracticeApp extends StatelessWidget {
  const FloatingActionButtonThemePracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        floatingActionButtonTheme: const FloatingActionButtonThemeData(
          backgroundColor: Colors.teal,
          foregroundColor: Colors.white,
          elevation: 6,
          focusElevation: 6,
          hoverElevation: 8,
          highlightElevation: 6,
          disabledElevation: 0,
          iconSize: 28,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(16)),
          ),
        ),
      ),
      home: Scaffold(
        appBar: AppBar(title: const Text('FloatingActionButtonTheme Practice')),
        body: const Center(child: Text('App-wide FAB theme')),
        floatingActionButton: FloatingActionButton(
          onPressed: _handleTap,
          child: const Icon(Icons.add),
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

1. ThemeData.floatingActionButtonTheme-এ FloatingActionButtonThemeData assign করা হয়েছে।
2. backgroundColor ও foregroundColor FAB surface/icon color নির্ধারণ করে।
3. elevation/focusElevation/hoverElevation/highlightElevation state অনুযায়ী shadow depth দেয়।
4. disabledElevation disabled অবস্থার elevation।
5. iconSize FAB child-এর IconTheme size নির্ধারণ করে।
6. shape Material surface-এর outline geometry নির্ধারণ করে।
7. Scaffold.floatingActionButton slot-এ FAB বসানো হয়েছে।

================================================================================
🇧🇩 3. LEARNING TOPIC – FLOATINGACTIONBUTTONTHEMEDATA
================================================================================

📌 FloatingActionButtonThemeData কী?
   - Descendant FloatingActionButton widgets-এর default visual configuration object।
   - ThemeData.floatingActionButtonTheme অথবা FloatingActionButtonTheme widget-এর মাধ্যমে provide হয়।

📌 Relationship:
   - FloatingActionButtonThemeData: immutable theme configuration।
   - FloatingActionButtonTheme: InheritedTheme widget।
   - FloatingActionButton: floating action button widget।

📌 Important:
   1. FloatingActionButtonThemeData-এর সব properties default null।
   2. Null হলে FloatingActionButton নিজের Material defaults ব্যবহার করে।
   3. Local FloatingActionButton property theme value override করে।
   4. Small/regular/large/extended FAB-এর size constraints আলাদা configure করা যায়।
   5. extendedPadding/extendedTextStyle/extendedIconLabelSpacing extended FAB-এর জন্য।
   6. iconSize FAB child-এর icon theme size নির্ধারণ করে।
   7. mouseCursor WidgetStateProperty দিয়ে state-aware cursor configure করে।
   8. FloatingActionButtonTheme.of(context) nearest data ফেরত দেয়।

📌 শেখার লক্ষ্য:
   - FloatingActionButtonThemeData ও FloatingActionButtonTheme-এর পার্থক্য বোঝা।
   - App-wide ও local FAB theme configure করা।
   - Size constraints ও extended FAB styling বোঝা।
   - Elevation states configure করা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – FLOATINGACTIONBUTTONTHEMEDATA
================================================================================

📌 Constructor:

const FloatingActionButtonThemeData({
  Color? foregroundColor,
  Color? backgroundColor,
  Color? focusColor,
  Color? hoverColor,
  Color? splashColor,
  double? elevation,
  double? focusElevation,
  double? hoverElevation,
  double? disabledElevation,
  double? highlightElevation,
  ShapeBorder? shape,
  bool? enableFeedback,
  double? iconSize,
  BoxConstraints? sizeConstraints,
  BoxConstraints? smallSizeConstraints,
  BoxConstraints? largeSizeConstraints,
  BoxConstraints? extendedSizeConstraints,
  double? extendedIconLabelSpacing,
  EdgeInsetsGeometry? extendedPadding,
  TextStyle? extendedTextStyle,
  WidgetStateProperty<MouseCursor?>? mouseCursor,
})

📌 All properties default null; FloatingActionButton supplies its defaults.

1. foregroundColor → Color?
   - FAB icon/content foreground color।

2. backgroundColor → Color?
   - Enabled FAB background color।

3. focusColor → Color?
   - Focus state fill color।

4. hoverColor → Color?
   - Hover state fill color।

5. splashColor → Color?
   - Ink splash color।

6. elevation → double?
   - Enabled FAB elevation।

7. focusElevation → double?
   - Focus state elevation।

8. hoverElevation → double?
   - Hover state elevation।

9. disabledElevation → double?
   - Disabled FAB elevation।

10. highlightElevation → double?
    - Press/highlight state elevation।

11. shape → ShapeBorder?
    - FAB Material shape।

12. enableFeedback → bool?
    - Haptic/audio feedback enable করবে কি না।

13. iconSize → double?
    - FAB child IconTheme size।

14. sizeConstraints → BoxConstraints?
    - Regular FAB size constraints।

15. smallSizeConstraints → BoxConstraints?
    - FloatingActionButton.small size constraints।

16. largeSizeConstraints → BoxConstraints?
    - FloatingActionButton.large size constraints।

17. extendedSizeConstraints → BoxConstraints?
    - FloatingActionButton.extended size constraints।

18. extendedIconLabelSpacing → double?
    - Extended FAB icon ও label-এর spacing।

19. extendedPadding → EdgeInsetsGeometry?
    - Extended FAB content padding।

20. extendedTextStyle → TextStyle?
    - Extended FAB label text style।

21. mouseCursor → WidgetStateProperty<MouseCursor?>?
    - Pointer state অনুযায়ী mouse cursor।

================================================================================
🇧🇩 4.1 FLOATINGACTIONBUTTONTHEMEDATA – METHODS
================================================================================

1. copyWith({...}) → FloatingActionButtonThemeData
   - Selected properties override করে নতুন data object তৈরি করে।

2. FloatingActionButtonThemeData.lerp(
     FloatingActionButtonThemeData? a,
     FloatingActionButtonThemeData? b,
     double t,
   ) → FloatingActionButtonThemeData?
   - দুই theme data-এর মধ্যে interpolation করে।

3. debugFillProperties(DiagnosticPropertiesBuilder properties) → void
   - Diagnostic properties যোগ করে।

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
   - Required; descendant FAB configuration।

2. child → Widget
   - Required; theme inherit করা subtree।

📌 Static method:

FloatingActionButtonTheme.of(BuildContext context)
    → FloatingActionButtonThemeData
   - Nearest FloatingActionButtonTheme ancestor-এর data ফেরত দেয়।

================================================================================
🇧🇩 4.3 FLOATINGACTIONBUTTON – RELATED CONSTRUCTORS
================================================================================

1. FloatingActionButton({...})
   - Regular FAB।

2. FloatingActionButton.small({...})
   - Small FAB; smallSizeConstraints ব্যবহার করে।

3. FloatingActionButton.large({...})
   - Large FAB; largeSizeConstraints ব্যবহার করে।

4. FloatingActionButton.extended({
     Widget? icon,
     required Widget label,
     double? extendedIconLabelSpacing,
     EdgeInsetsGeometry? extendedPadding,
     TextStyle? extendedTextStyle,
     ...
   })
   - Icon/label-সহ extended FAB; extended-specific theme properties ব্যবহার করে।

📌 Constructor-specific values local FAB arguments দিয়ে theme override করতে পারে।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. FloatingActionButton
   - Floating action widget।

2. FloatingActionButtonTheme
   - Theme data descendant FAB-এ provide করে।

3. FloatingActionButtonThemeData
   - FAB visual configuration object।

4. ThemeData
   - App-wide floatingActionButtonTheme রাখে।

5. Scaffold
   - floatingActionButton slot দেয়।

6. ShapeBorder
   - FAB shape।

7. BoxConstraints
   - FAB size constraints।

8. WidgetStateProperty
   - Mouse cursor state resolve করে।

9. IconThemeData
   - Icon size/color defaults।

10. ButtonStyle
    - সাধারণ button style; FAB theme-এর replacement নয়।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Local theme

FloatingActionButtonTheme(
  data: const FloatingActionButtonThemeData(
    backgroundColor: Colors.teal,
    foregroundColor: Colors.white,
    iconSize: 30,
  ),
  child: const MyFabGroup(),
);

📌 B. Small/large constraints

FloatingActionButtonThemeData(
  smallSizeConstraints: const BoxConstraints.tightFor(
    width: 44,
    height: 44,
  ),
  largeSizeConstraints: const BoxConstraints.tightFor(
    width: 96,
    height: 96,
  ),
);

📌 C. Extended FAB

FloatingActionButtonThemeData(
  extendedIconLabelSpacing: 12,
  extendedPadding: const EdgeInsets.symmetric(horizontal: 24),
  extendedTextStyle: const TextStyle(fontWeight: FontWeight.bold),
);

📌 D. State elevation
   - elevation/focusElevation/hoverElevation/highlightElevation/disabledElevation compare করো।

📌 E. Explicit override
   - FloatingActionButton.backgroundColor দিলে theme backgroundColor override হয়।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- FloatingActionButtonThemeData
- FloatingActionButtonTheme
- FloatingActionButton
- ThemeData
- Scaffold
- ShapeBorder
- BoxConstraints
- WidgetStateProperty
- MouseCursor
- IconThemeData

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Run the example and inspect the themed FAB.
2. Change backgroundColor and foregroundColor.
3. Change elevation and each state elevation.
4. Change iconSize.
5. Change shape to CircleBorder and RoundedRectangleBorder.
6. Configure regular/small/large size constraints.
7. Configure extendedPadding and extendedTextStyle.
8. Create a local FloatingActionButtonTheme.
9. Override one FAB property locally.
10. Explain how FloatingActionButtonThemeData differs from ButtonStyle.

================================================================================
*/
