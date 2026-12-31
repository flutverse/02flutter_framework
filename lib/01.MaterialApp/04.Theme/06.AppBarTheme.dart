import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() => runApp(const AppBarThemePracticeApp());

class AppBarThemePracticeApp extends StatelessWidget {
  const AppBarThemePracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.teal,
          foregroundColor: Colors.white,
          centerTitle: true,
          elevation: 0,
          scrolledUnderElevation: 3,
          systemOverlayStyle: SystemUiOverlayStyle.light,
        ),
      ),
      home: Scaffold(
        appBar: AppBar(
          title: const Text('AppBarTheme Practice'),
        ),
        body: ListView.builder(
          itemCount: 30,
          itemBuilder: (context, index) => ListTile(
            title: Text('Scrollable item ${index + 1}'),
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

1. ThemeData.appBarTheme-এ AppBarTheme object assign করা হয়েছে।
2. backgroundColor AppBar surface color নির্ধারণ করে।
3. foregroundColor title/actions/leading-এর default foreground color দেয়।
4. centerTitle title alignment নির্ধারণ করে।
5. scrolledUnderElevation scroll content AppBar-এর নিচে গেলে elevation control করে।
6. systemOverlayStyle status/navigation system UI appearance configure করে।
7. ListView scroll করলে scrolledUnderElevation behavior দেখা যায়।

================================================================================
🇧🇩 3. LEARNING TOPIC – APPBARTHEME
================================================================================

📌 AppBarTheme কী?
   - AppBar widget-এর default visual configuration object।
   - ThemeData.appBarTheme বা local AppBarTheme widget/provider-এর মাধ্যমে configure হয়।
   - AppBar নিজস্ব explicit property দিলে সেই value theme default-কে override করে।
   - এটি Widget নয়; immutable theme data class।

📌 Important behavior:
   1. Constructor-এর properties nullable; null হলে AppBar/ThemeData defaults ব্যবহৃত হয়।
   2. Material 3-এ background default সাধারণত ColorScheme.surface।
   3. Foreground default সাধারণত ColorScheme.onSurface।
   4. centerTitle platform/theme behavior অনুযায়ী default হয়।
   5. elevation ও scrolledUnderElevation আলাদা states control করে।
   6. systemOverlayStyle status bar ও system navigation bar configure করে।
   7. toolbarHeight AppBar toolbar height control করে।
   8. titleTextStyle/toolbarTextStyle text appearance configure করে।
   9. iconTheme/actionsIconTheme icon appearance configure করে।
   10. AppBarTheme.copyWith() দিয়ে selected defaults override করা যায়।

📌 শেখার লক্ষ্য:
   - AppBarTheme ও AppBar-এর পার্থক্য বোঝা।
   - ThemeData.appBarTheme ব্যবহার করা।
   - Scroll-under elevation configure করা।
   - SystemUiOverlayStyle ব্যবহার করা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – APPBARTHEME
================================================================================

📌 Common constructor:

AppBarTheme({
  Color? backgroundColor,
  Color? foregroundColor,
  double? elevation,
  Color? shadowColor,
  Color? surfaceTintColor,
  ShapeBorder? shape,
  IconThemeData? iconTheme,
  IconThemeData? actionsIconTheme,
  bool? centerTitle,
  double? titleSpacing,
  double? toolbarHeight,
  TextStyle? toolbarTextStyle,
  TextStyle? titleTextStyle,
  SystemUiOverlayStyle? systemOverlayStyle,
  double? leadingWidth,
  double? toolbarOpacity,
  double? bottomOpacity,
  double? scrolledUnderElevation,
  ...
})

📌 Note:
   - AppBarTheme constructor-এ আরও component configuration properties আছে।
   - এখানে frequently used parameters দেখানো হয়েছে; এটি full constructor signature নয়।

1. backgroundColor → Color?
   - AppBar background color।

2. foregroundColor → Color?
   - Title, leading ও actions-এর default foreground color।

3. elevation → double?
   - Default elevation।

4. shadowColor → Color?
   - AppBar shadow color।

5. surfaceTintColor → Color?
   - Material 3 surface tint overlay color।

6. shape → ShapeBorder?
   - AppBar shape/border geometry।

7. iconTheme → IconThemeData?
   - Leading icon theme।

8. actionsIconTheme → IconThemeData?
   - Actions icon theme।

9. centerTitle → bool?
   - Title center align হবে কি না।

10. titleSpacing → double?
    - Leading ও title-এর spacing।

11. toolbarHeight → double?
    - Toolbar height।

12. toolbarTextStyle → TextStyle?
    - Toolbar text style।

13. titleTextStyle → TextStyle?
    - Title text style।

14. systemOverlayStyle → SystemUiOverlayStyle?
    - Status/navigation system UI style।

15. leadingWidth → double?
    - Leading widget-এর width।

16. toolbarOpacity → double?
    - Toolbar content opacity।

17. bottomOpacity → double?
    - AppBar bottom widget opacity।

18. scrolledUnderElevation → double?
    - Scrolled-under state elevation।

================================================================================
🇧🇩 4.1 APPBARTHEME – IMPORTANT METHODS
================================================================================

1. copyWith({...}) → AppBarTheme
   - Selected properties override করে নতুন AppBarTheme তৈরি করে।

2. merge(AppBarTheme? other) → AppBarTheme
   - Other-এর non-null values current theme-এর সঙ্গে merge করে।

3. AppBarTheme.lerp(AppBarTheme? a, AppBarTheme? b, double t) → AppBarTheme?
   - দুই theme-এর মধ্যে interpolation করে।

4. debugFillProperties(DiagnosticPropertiesBuilder properties) → void
   - Diagnostic properties যোগ করে।

5. toString() → String
   - Theme description ফেরত দেয়।

================================================================================
🇧🇩 4.2 SYSTEMUIOVERLAYSTYLE – IMPORTANT PROPERTIES
================================================================================

📌 Constructor commonly used fields:

1. statusBarColor → Color?
   - Android status bar background color; platform/system edge-to-edge behavior প্রভাব ফেলতে পারে।

2. statusBarIconBrightness → Brightness?
   - Android status bar icon/text brightness।

3. statusBarBrightness → Brightness?
   - iOS status bar content brightness hint।

4. systemNavigationBarColor → Color?
   - Android system navigation bar color।

5. systemNavigationBarIconBrightness → Brightness?
   - Android navigation bar icon brightness।

6. systemNavigationBarDividerColor → Color?
   - System navigation bar divider color।

7. systemNavigationBarContrastEnforced → bool?
   - Navigation bar contrast enforcement।

8. systemStatusBarContrastEnforced → bool?
   - Status bar contrast enforcement।

9. systemNavigationBarMode → SystemUiMode?
   - System navigation bar mode/configuration।

10. copyWith({...}) → SystemUiOverlayStyle
    - Selected system UI properties override করে।

📌 Common constants:
   - SystemUiOverlayStyle.light
   - SystemUiOverlayStyle.dark

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. AppBar
   - AppBarTheme consume করে।

2. ThemeData
   - appBarTheme property-তে AppBarTheme রাখে।

3. Theme
   - Nearest ThemeData access করে।

4. SystemUiOverlayStyle
   - Status/navigation system UI configuration।

5. SystemChrome
   - System UI overlay style apply করে।

6. IconThemeData
   - AppBar icon defaults।

7. TextStyle
   - Title/toolbar text appearance।

8. ShapeBorder
   - AppBar shape।

9. ColorScheme
   - Material 3 surface/foreground colors।

10. Scaffold
    - AppBar placement ও scroll-under behavior-এর parent।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Configure locally

AppBarTheme(
  backgroundColor: Colors.teal,
  foregroundColor: Colors.white,
  centerTitle: true,
);

📌 B. Copy theme

final updated = Theme.of(context).appBarTheme.copyWith(
  elevation: 0,
  centerTitle: false,
);

📌 C. Apply system overlay

AppBar(
  systemOverlayStyle: SystemUiOverlayStyle.light,
  title: const Text('Title'),
);

📌 D. Scroll-under elevation
   - ListView-এর সঙ্গে AppBar ব্যবহার করো।
   - scrolledUnderElevation 0/3/6 তুলনা করো।

📌 E. Explicit AppBar override
   - AppBar.backgroundColor দিলে ThemeData.appBarTheme.backgroundColor override হয়।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- AppBarTheme
- AppBar
- ThemeData
- Theme
- SystemUiOverlayStyle
- SystemChrome
- IconThemeData
- TextStyle
- ShapeBorder
- ColorScheme
- Scaffold

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Run the example and scroll the ListView.
2. Change backgroundColor and foregroundColor.
3. Set centerTitle true/false.
4. Compare elevation and scrolledUnderElevation.
5. Change toolbarHeight.
6. Add titleTextStyle and toolbarTextStyle.
7. Customize iconTheme/actionsIconTheme.
8. Apply SystemUiOverlayStyle.light and dark.
9. Override theme values directly on AppBar.
10. Explain how AppBarTheme differs from AppBar.

================================================================================
*/
