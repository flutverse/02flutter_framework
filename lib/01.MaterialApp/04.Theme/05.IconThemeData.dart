import 'package:material_ui/material_ui.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const IconThemeDataPracticeApp());

class IconThemeDataPracticeApp extends StatelessWidget {
  const IconThemeDataPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorSchemeSeed: Colors.teal,
        iconTheme: const IconThemeData(
          size: 64,
          color: Colors.teal,
          fill: 1,
          weight: 600,
          grade: 0,
          opticalSize: 48,
        ),
      ),
      home: Builder(
        builder: (context) {
          final iconTheme = Theme.of(context).iconTheme;

          return Scaffold(
            appBar: AppBar(title: const Text('IconThemeData Practice')),
            body: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.flutter_dash),
                  const SizedBox(height: 20),
                  Text('Inherited size: ${iconTheme.size}'),
                  Text('Inherited color: ${iconTheme.color}'),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

/*
================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================

1. IconThemeData হলো icon appearance configuration object।
2. ThemeData.iconTheme-এ app-wide default icon configuration দেওয়া হয়েছে।
3. Icon widget নিজের size/color না পেলে nearest IconTheme থেকে values inherit করে।
4. fill, weight, grade ও opticalSize variable icon fonts-এর axes configure করে।
5. Theme.of(context).iconTheme দিয়ে current IconThemeData access করা হয়।
6. IconThemeData নিজে Widget নয়; IconTheme widget বা ThemeData-এর মাধ্যমে provide হয়।

================================================================================
🇧🇩 3. LEARNING TOPIC – ICONTHEMEDATA
================================================================================

📌 IconThemeData কী?
   - Icon widgets-এর common visual properties ধারণকারী immutable configuration class।
   - Size, color, opacity, shadows এবং variable icon font axes configure করে।
   - ThemeData.iconTheme/primaryIconTheme অথবা IconTheme widget-এর মাধ্যমে inherit হয়।

📌 Important properties:
   1. size: Icon-এর default size।
   2. color: Icon-এর default color।
   3. opacity: Icon opacity।
   4. shadows: Icon-এর shadow list।
   5. fill: Variable icon font fill axis।
   6. weight: Variable icon font weight axis।
   7. grade: Variable icon font grade axis।
   8. opticalSize: Variable icon font optical size axis।

📌 Important:
   1. IconThemeData Widget নয়।
   2. Constructor-এর properties optional; default null।
   3. Icon-এর explicit property inherited IconThemeData-কে override করতে পারে।
   4. IconTheme.of(context) nearest IconThemeData access করে।
   5. IconTheme.merge() parent icon theme-এর সঙ্গে local values merge করে।
   6. fill/weight/grade/opticalSize variable font support-এর উপর নির্ভর করে।

📌 শেখার লক্ষ্য:
   - IconThemeData ও IconTheme-এর পার্থক্য বোঝা।
   - Icon-এর inherited defaults configure করা।
   - Variable icon axes বোঝা।
   - copyWith/merge/lerp ব্যবহার করা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – ICONTHEMEDATA
================================================================================

📌 Constructor:

const IconThemeData({
  double? size,
  double? fill,
  double? weight,
  double? grade,
  double? opticalSize,
  Color? color,
  double? opacity,
  List<Shadow>? shadows,
})

📌 সব constructor parameter optional; default null।

1. size → double?
   - Icon default size।

2. fill → double?
   - Variable icon font fill axis।

3. weight → double?
   - Variable icon font weight axis।

4. grade → double?
   - Variable icon font grade axis।

5. opticalSize → double?
   - Variable icon font optical-size axis।

6. color → Color?
   - Default icon color।

7. opacity → double?
   - Icon opacity।

8. shadows → List<Shadow>?
   - Icon shadow effects।

================================================================================
🇧🇩 4.1 ICONTHEMEDATA – IMPORTANT METHODS
================================================================================

1. copyWith({
     double? size,
     double? fill,
     double? weight,
     double? grade,
     double? opticalSize,
     Color? color,
     double? opacity,
     List<Shadow>? shadows,
   }) → IconThemeData
   - Selected values override করে নতুন instance তৈরি করে।

2. merge(IconThemeData? other) → IconThemeData
   - Other-এর non-null properties current values-এর সঙ্গে merge করে।

3. IconThemeData.lerp(
     IconThemeData? a,
     IconThemeData? b,
     double t,
   ) → IconThemeData?
   - দুইটি icon theme-এর মধ্যে interpolation করে।

4. IconThemeData.fallback() → IconThemeData
   - Fallback icon theme configuration তৈরি করে।

================================================================================
🇧🇩 4.2 ICONTHEME – INHERITED WIDGET API
================================================================================

📌 Constructor:

const IconTheme({
  Key? key,
  required IconThemeData data,
  required Widget child,
})

1. data → IconThemeData
   - Required।
   - Descendant icons-এর inherited style।

2. child → Widget
   - Required।
   - যে subtree icon theme inherit করবে।

📌 Static methods:

1. IconTheme.of(BuildContext context) → IconThemeData
   - Nearest IconTheme ancestor-এর data ফেরত দেয়।

2. IconTheme.maybeOf(BuildContext context) → IconThemeData?
   - Ancestor থাকলে data, না থাকলে null।

3. IconTheme.merge({
     Key? key,
     IconThemeData? data,
     required Widget child,
   }) → Widget
   - Parent IconThemeData-এর সঙ্গে supplied values merge করে।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. IconTheme
   - IconThemeData descendant widgets-এ provide করে।

2. ThemeData
   - iconTheme ও primaryIconTheme ধারণ করে।

3. Icon
   - IconThemeData থেকে default values inherit করে।

4. IconButton
   - IconTheme/ThemeData-এর icon styling inherit করতে পারে।

5. Shadow
   - Icon shadow configuration।

6. Color
   - Icon color value।

7. Theme
   - App/local theme lookup।

8. BuildContext
   - Nearest inherited IconTheme lookup করে।

9. IconData
   - Icon glyph identity।

10. IconThemeData.lerp()
    - Theme animation/interpolation।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Local IconTheme

IconTheme(
  data: const IconThemeData(
    size: 48,
    color: Colors.teal,
  ),
  child: const Icon(Icons.home),
);

📌 B. Merge icon theme

IconTheme.merge(
  data: const IconThemeData(size: 36),
  child: const Icon(Icons.settings),
);

📌 C. Copy current icon theme

final updated = IconTheme.of(context).copyWith(
  color: Colors.teal,
  size: 40,
);

📌 D. Variable icon axes

const IconThemeData(
  fill: 1,
  weight: 600,
  grade: 0,
  opticalSize: 24,
);

📌 E. Explicit Icon override
   - Icon(size: ..., color: ...) দিলে inherited defaults override হয়।

📌 F. Primary icon theme
   - ThemeData.primaryIconTheme primary surface/context-এর icon style configure করে।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- IconThemeData
- IconTheme
- ThemeData
- Theme
- Icon
- IconButton
- IconData
- Shadow
- Color
- BuildContext
- InheritedTheme

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Run the example and inspect inherited icon size/color.
2. Change size and color.
3. Configure fill/weight/grade/opticalSize.
4. Create a local IconTheme.
5. Use IconTheme.merge().
6. Use IconTheme.of() and maybeOf().
7. Override inherited size/color on one Icon.
8. Compare iconTheme and primaryIconTheme.
9. Add shadows to IconThemeData.
10. Build a navigation row using one shared IconTheme.

================================================================================
*/
