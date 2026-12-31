import 'package:material_ui/material_ui.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const InputDecorationThemePracticeApp());

class InputDecorationThemePracticeApp extends StatelessWidget {
  const InputDecorationThemePracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        inputDecorationTheme: const InputDecorationThemeData(
          border: OutlineInputBorder(),
          filled: true,
          fillColor: Color(0xFFE8F5F3),
          labelStyle: TextStyle(color: Colors.teal),
          hintStyle: TextStyle(color: Colors.grey),
          contentPadding: EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 14,
          ),
        ),
      ),
      home: Scaffold(
        appBar: AppBar(title: const Text('InputDecorationTheme Practice')),
        body: const Center(
          child: SizedBox(
            width: 280,
            child: TextField(
              decoration: InputDecoration(
                labelText: 'Name',
                hintText: 'Enter your name',
                prefixIcon: Icon(Icons.person),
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

1. InputDecorationThemeData হলো InputDecorator/TextField-এর shared decoration configuration।
2. ThemeData.inputDecorationTheme-এ app-wide defaults দেওয়া হয়েছে।
3. border ও filled/fillColor field decoration-এর shape/fill নির্ধারণ করে।
4. labelStyle ও hintStyle label/hint typography configure করে।
5. TextField-এর InputDecoration শুধু labelText, hintText ও prefixIcon দিয়েছে।
6. Unspecified decoration values theme থেকে apply হয়।
7. InputDecoration.applyDefaults() theme defaults ও local decoration combine করে।

================================================================================
🇧🇩 3. LEARNING TOPIC – INPUTDECORATIONTHEMEDATA
================================================================================

📌 InputDecorationThemeData কী?
   - InputDecorator, TextField ও TextFormField-এর default decoration configuration।
   - Border, fill, label, hint, helper, error, icon, padding ও density configure করে।
   - ThemeData.inputDecorationTheme অথবা InputDecorationTheme widget-এর মাধ্যমে provide হয়।

📌 Important relationship:
   - InputDecorationThemeData: immutable configuration object।
   - InputDecorationTheme: InheritedTheme widget।
   - InputDecoration: একটি TextField-এর local decoration configuration।
   - InputDecorator: decoration layout/painting করে।

📌 Important:
   1. ThemeData.inputDecorationTheme current type InputDecorationThemeData।
   2. Local InputDecoration values theme defaults override করে।
   3. InputDecoration.applyDefaults(themeData) theme ও local decoration merge করে।
   4. filled true হলে fillColor decoration container-এ apply হয়।
   5. focusedBorder, enabledBorder, errorBorder ও disabledBorder আলাদা states configure করে।
   6. floatingLabelBehavior ও floatingLabelAlignment label position/behavior নির্ধারণ করে।
   7. contentPadding/constraints field layout-এ প্রভাব ফেলে।

📌 শেখার লক্ষ্য:
   - Theme data ও local InputDecoration-এর পার্থক্য বোঝা।
   - Border/fill/label/hint/error states configure করা।
   - Prefix/suffix icon style ও constraints বোঝা।
   - applyDefaults/copyWith/merge ব্যবহার করা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – INPUTDECORATIONTHEMEDATA
================================================================================

📌 Constructor:

const InputDecorationThemeData({
  TextStyle? labelStyle,
  TextStyle? floatingLabelStyle,
  TextStyle? helperStyle,
  int? helperMaxLines,
  TextStyle? hintStyle,
  Duration? hintFadeDuration,
  int? hintMaxLines,
  TextStyle? errorStyle,
  int? errorMaxLines,
  FloatingLabelBehavior floatingLabelBehavior = FloatingLabelBehavior.auto,
  FloatingLabelAlignment floatingLabelAlignment = FloatingLabelAlignment.start,
  bool isDense = false,
  EdgeInsetsGeometry? contentPadding,
  bool isCollapsed = false,
  Color? iconColor,
  TextStyle? prefixStyle,
  Color? prefixIconColor,
  BoxConstraints? prefixIconConstraints,
  TextStyle? suffixStyle,
  Color? suffixIconColor,
  BoxConstraints? suffixIconConstraints,
  TextStyle? counterStyle,
  bool filled = false,
  Color? fillColor,
  BorderSide? activeIndicatorBorder,
  BorderSide? outlineBorder,
  Color? focusColor,
  Color? hoverColor,
  InputBorder? errorBorder,
  InputBorder? focusedBorder,
  InputBorder? focusedErrorBorder,
  InputBorder? disabledBorder,
  InputBorder? enabledBorder,
  InputBorder? border,
  bool alignLabelWithHint = false,
  BoxConstraints? constraints,
  VisualDensity? visualDensity,
})

📌 Important parameter groups:

1. labelStyle/floatingLabelStyle → TextStyle?
   - Normal ও floating label style।

2. helperStyle/helperMaxLines → TextStyle?/int?
   - Helper text style/line limit।

3. hintStyle/hintFadeDuration/hintMaxLines
   - Hint typography, fade duration ও line limit।

4. errorStyle/errorMaxLines
   - Error text style/line limit।

5. floatingLabelBehavior → FloatingLabelBehavior
   - Default auto।

6. floatingLabelAlignment → FloatingLabelAlignment
   - Default start।

7. isDense → bool
   - Default false; compact layout।

8. contentPadding → EdgeInsetsGeometry?
   - Input content padding।

9. isCollapsed → bool
   - Default false; decoration layout collapse।

10. iconColor/prefixIconColor/suffixIconColor
    - Leading/prefix/suffix icon colors।

11. prefixStyle/suffixStyle/counterStyle
    - Prefix/suffix/counter text styles।

12. prefixIconConstraints/suffixIconConstraints
    - Icon widget size constraints।

13. filled → bool
    - Default false; fillColor paint করবে কি না।

14. fillColor → Color?
    - Filled container background।

15. activeIndicatorBorder/outlineBorder → BorderSide?
    - Material 3 underline/outline border side configuration।

16. focusColor/hoverColor
    - Focus/hover fill colors।

17. errorBorder/focusedErrorBorder
    - Error state border variants।

18. disabledBorder/enabledBorder/focusedBorder
    - Enabled/focused state border variants।

19. border → InputBorder?
    - Default/general border।

20. alignLabelWithHint → bool
    - Default false; multiline hint alignment behavior।

21. constraints → BoxConstraints?
    - InputDecorator size constraints।

22. visualDensity → VisualDensity?
    - Compact/expanded visual layout density।

================================================================================
🇧🇩 4.1 INPUTDECORATIONTHEMEDATA – METHODS
================================================================================

1. copyWith({...}) → InputDecorationThemeData
   - Selected properties override করে নতুন theme data তৈরি করে।

2. merge(InputDecorationThemeData? other) → InputDecorationThemeData
   - Other-এর non-null values current theme data-তে merge করে।

================================================================================
🇧🇩 4.2 INPUTDECORATIONTHEME – INHERITED WIDGET API
================================================================================

📌 Constructor:

InputDecorationTheme({
  Key? key,
  TextStyle? labelStyle,
  TextStyle? floatingLabelStyle,
  TextStyle? helperStyle,
  int? helperMaxLines,
  TextStyle? hintStyle,
  Duration? hintFadeDuration,
  int? hintMaxLines,
  TextStyle? errorStyle,
  int? errorMaxLines,
  FloatingLabelBehavior? floatingLabelBehavior,
  FloatingLabelAlignment? floatingLabelAlignment,
  bool? isDense,
  EdgeInsetsGeometry? contentPadding,
  bool? isCollapsed,
  Color? iconColor,
  TextStyle? prefixStyle,
  Color? prefixIconColor,
  BoxConstraints? prefixIconConstraints,
  TextStyle? suffixStyle,
  Color? suffixIconColor,
  BoxConstraints? suffixIconConstraints,
  TextStyle? counterStyle,
  bool? filled,
  Color? fillColor,
  BorderSide? activeIndicatorBorder,
  BorderSide? outlineBorder,
  Color? focusColor,
  Color? hoverColor,
  InputBorder? errorBorder,
  InputBorder? focusedBorder,
  InputBorder? focusedErrorBorder,
  InputBorder? disabledBorder,
  InputBorder? enabledBorder,
  InputBorder? border,
  bool? alignLabelWithHint,
  BoxConstraints? constraints,
  VisualDensity? visualDensity,
  InputDecorationThemeData? data,
  Widget? child,
})

📌 InputDecorationTheme.of(BuildContext context) → InputDecorationThemeData
   - Nearest InputDecorationTheme ancestor-এর data ফেরত দেয়।

================================================================================
🇧🇩 4.3 INPUTDECORATION – IMPORTANT PARAMETERS
================================================================================

1. labelText/label
   - Field label।

2. hintText/hint
   - Input placeholder text/widget।

3. helperText/helper
   - Helper information।

4. errorText/error
   - Validation error message/widget।

5. prefixIcon/suffixIcon
   - Leading/trailing icon widgets।

6. prefixText/suffixText
   - Leading/trailing text।

7. border
   - Default/general input border।

8. enabledBorder/focusedBorder
   - Enabled/focused states-এর border।

9. errorBorder/focusedErrorBorder
   - Error states-এর border।

10. filled/fillColor
    - Decoration background fill।

11. contentPadding
    - Inner content spacing।

12. counter/counterText
    - Character counter content।

13. InputDecoration.applyDefaults(InputDecorationThemeData theme)
    - Theme defaults local decoration-এ apply করে।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. InputDecoration
   - Individual field-এর decoration configuration।

2. InputDecorator
   - Decoration layout ও painting করে।

3. TextField
   - Material text input widget।

4. TextFormField
   - Form integration-সহ text input।

5. InputBorder
   - Input field border abstraction।

6. OutlineInputBorder
   - Rounded rectangular border।

7. UnderlineInputBorder
   - Underline border।

8. FloatingLabelBehavior
   - Label floating behavior enum।

9. FloatingLabelAlignment
   - Floating label alignment enum।

10. ThemeData
    - App-wide inputDecorationTheme provide করে।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Focused border

InputDecoration(
  labelText: 'Email',
  focusedBorder: OutlineInputBorder(
    borderSide: BorderSide(color: Colors.teal, width: 2),
  ),
);

📌 B. Prefix and suffix icons

InputDecoration(
  labelText: 'Password',
  prefixIcon: const Icon(Icons.lock),
  suffixIcon: const Icon(Icons.visibility),
);

📌 C. Error state

InputDecoration(
  labelText: 'Email',
  errorText: 'Invalid email address',
  errorBorder: OutlineInputBorder(
    borderSide: BorderSide(color: Colors.red),
  ),
);

📌 D. Local theme

InputDecorationTheme(
  data: const InputDecorationThemeData(
    filled: true,
    fillColor: Color(0xFFE8F5F3),
  ),
  child: const TextField(),
);

📌 E. Apply defaults manually

final decoration = const InputDecoration(
  labelText: 'Name',
).applyDefaults(Theme.of(context).inputDecorationTheme);

📌 F. Form validation
   - TextFormField ও Form ব্যবহার করে error/helper states পরীক্ষা করো।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- InputDecorationThemeData
- InputDecorationTheme
- InputDecoration
- InputDecorator
- TextField
- TextFormField
- InputBorder
- OutlineInputBorder
- UnderlineInputBorder
- FloatingLabelBehavior
- FloatingLabelAlignment
- VisualDensity
- BoxConstraints

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Run the example and inspect inherited decoration.
2. Change filled and fillColor.
3. Compare OutlineInputBorder and UnderlineInputBorder.
4. Configure labelStyle and hintStyle.
5. Configure focusedBorder and errorBorder.
6. Add prefixIcon and suffixIcon.
7. Change contentPadding and isDense.
8. Create a local InputDecorationTheme.
9. Use InputDecoration.applyDefaults().
10. Build a Form with consistent themed validation fields.

================================================================================
*/
