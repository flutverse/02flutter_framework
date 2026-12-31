import 'package:material_ui/material_ui.dart';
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
        appBarTheme: const AppBarThemeData(
          backgroundColor: Colors.teal,
          foregroundColor: Colors.white,
          centerTitle: true,
          elevation: 0,
          scrolledUnderElevation: 3,
          systemOverlayStyle: SystemUiOverlayStyle.light,
        ),
      ),
      home: Scaffold(
        appBar: AppBar(title: const Text('AppBarTheme Practice')),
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

1. ThemeData.appBarTheme-এ AppBarThemeData object assign করা হয়েছে।
2. backgroundColor AppBar surface color নির্ধারণ করে।
3. foregroundColor title/actions/leading-এর default foreground color দেয়।
4. centerTitle title alignment নির্ধারণ করে।
5. scrolledUnderElevation scroll content AppBar-এর নিচে গেলে elevation control করে।
6. systemOverlayStyle status/navigation system UI appearance configure করে।
7. ListView scroll করলে scrolledUnderElevation behavior দেখা যায়।

================================================================================
🇧🇩 3. LEARNING TOPIC – APPBARTHEME
================================================================================

📌 Flutter-এ দুটি related API আছে:

1. AppBarThemeData
   - AppBar-এর immutable configuration data class।
   - ThemeData.appBarTheme-এর value type।
   - copyWith() ও lerp() দিয়ে configure/interpolate করা যায়।

2. AppBarTheme
   - InheritedTheme widget।
   - একটি subtree-তে AppBarThemeData provide করে।
   - AppBarTheme.of(context) দিয়ে nearest data access করা যায়।

📌 Important behavior:
   1. ThemeData.appBarTheme-এর type AppBarThemeData।
   2. AppBarTheme widget-এর data parameter-এ AppBarThemeData দিতে হয়।
   3. AppBar explicit property দিলে সেই value theme default override করে।
   4. Material 3-এ background default সাধারণত ColorScheme.surface।
   5. Foreground default সাধারণত ColorScheme.onSurface।
   6. centerTitle platform/theme behavior অনুযায়ী default হয়।
   7. elevation ও scrolledUnderElevation আলাদা states control করে।
   8. systemOverlayStyle status bar ও system navigation bar configure করে।
   9. toolbarHeight AppBar toolbar height control করে।
   10. titleTextStyle/toolbarTextStyle text appearance configure করে।

📌 শেখার লক্ষ্য:
   - AppBarTheme ও AppBarThemeData-এর পার্থক্য বোঝা।
   - ThemeData.appBarTheme ব্যবহার করা।
   - Local AppBarTheme scope তৈরি করা।
   - Scroll-under elevation configure করা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – APPBARTHEMEDATA
================================================================================

📌 Constructor:

AppBarThemeData({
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
  double? leadingWidth,
  double? toolbarHeight,
  TextStyle? toolbarTextStyle,
  TextStyle? titleTextStyle,
  SystemUiOverlayStyle? systemOverlayStyle,
  double? scrolledUnderElevation,
  EdgeInsetsGeometry? actionsPadding,
})

📌 All properties default null; AppBar/ThemeData fallback values ব্যবহার করে।

1. backgroundColor → Color?
   - AppBar background color।

2. foregroundColor → Color?
   - Title, leading ও actions-এর default foreground color।

3. elevation → double?
   - Default elevation।

4. scrolledUnderElevation → double?
   - Scroll-under state elevation।

5. shadowColor → Color?
   - AppBar shadow color।

6. surfaceTintColor → Color?
   - Material 3 surface tint overlay color।

7. shape → ShapeBorder?
   - AppBar shape/border geometry।

8. iconTheme → IconThemeData?
   - Leading icon theme।

9. actionsIconTheme → IconThemeData?
   - Actions icon theme।

10. centerTitle → bool?
    - Title center align হবে কি না।

11. titleSpacing → double?
    - Leading ও title-এর spacing।

12. leadingWidth → double?
    - Leading widget-এর width।

13. toolbarHeight → double?
    - Toolbar height।

14. toolbarTextStyle → TextStyle?
    - Toolbar text style।

15. titleTextStyle → TextStyle?
    - Title text style।

16. systemOverlayStyle → SystemUiOverlayStyle?
    - Status/navigation system UI style।

17. actionsPadding → EdgeInsetsGeometry?
    - Actions area padding।

================================================================================
🇧🇩 4.1 APPBARTHEMEDATA – IMPORTANT METHODS
================================================================================

1. copyWith({...}) → AppBarThemeData
   - Selected properties override করে নতুন data object তৈরি করে।

2. AppBarThemeData.lerp(AppBarThemeData a, AppBarThemeData b, double t)
   → AppBarThemeData
   - দুই data object-এর মধ্যে interpolation করে।

3. debugFillProperties(DiagnosticPropertiesBuilder properties) → void
   - Diagnostic properties যোগ করে।

4. toString() → String
   - Data description ফেরত দেয়।

================================================================================
🇧🇩 4.2 APPBARTHEME – INHERITED WIDGET API
================================================================================

📌 Simplified constructor:

AppBarTheme({
  Key? key,
  AppBarThemeData? data,
  Widget? child,
  ...
})

1. data → AppBarThemeData?
   - Local AppBar theme configuration।

2. child → Widget?
   - যে subtree theme inherit করবে।

📌 Constructor-এর direct style parameters legacy convenience API হিসেবে আছে।
   data দিলে direct style parameters দেওয়া যাবে না।

📌 Static methods:

1. AppBarTheme.of(BuildContext context) → AppBarThemeData
   - Nearest AppBarTheme ancestor-এর data ফেরত দেয়।

2. AppBarTheme.lerp(AppBarTheme? a, AppBarTheme? b, double t) → AppBarTheme
   - দুই inherited theme widget interpolate করে।

3. updateShouldNotify(AppBarTheme oldWidget) → bool
   - Inherited data change হলে descendants rebuild notify করে।

4. wrap(BuildContext context, Widget child) → Widget
   - Theme wrapping behavior preserve করে।

================================================================================
🇧🇩 4.3 SYSTEMUIOVERLAYSTYLE – IMPORTANT PROPERTIES
================================================================================

1. statusBarColor → Color?
   - Android status bar background color।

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

📌 Common constants:
   - SystemUiOverlayStyle.light
   - SystemUiOverlayStyle.dark

📌 SystemChrome.setSystemUIOverlayStyle() দিয়ে system overlay style manually apply করা যায়।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. AppBar
   - AppBarThemeData consume করে।

2. ThemeData
   - appBarTheme property-তে AppBarThemeData রাখে।

3. AppBarTheme
   - Local inherited theme widget।

4. AppBarThemeData
   - AppBar configuration data class।

5. SystemUiOverlayStyle
   - Status/navigation system UI configuration।

6. SystemChrome
   - System UI overlay style apply করে।

7. IconThemeData
   - AppBar icon defaults।

8. TextStyle
   - Title/toolbar text appearance।

9. ShapeBorder
   - AppBar shape।

10. ColorScheme
    - Material 3 surface/foreground colors।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. App-wide theme

ThemeData(
  appBarTheme: const AppBarThemeData(
    backgroundColor: Colors.teal,
    foregroundColor: Colors.white,
  ),
);

📌 B. Local inherited theme

AppBarTheme(
  data: const AppBarThemeData(
    centerTitle: true,
    elevation: 0,
  ),
  child: Scaffold(
    appBar: AppBar(title: const Text('Local theme')),
    body: const SizedBox(),
  ),
);

📌 C. Copy data

final updated = Theme.of(context).appBarTheme.copyWith(
  elevation: 0,
  centerTitle: false,
);

📌 D. Apply system overlay

AppBar(
  systemOverlayStyle: SystemUiOverlayStyle.light,
  title: const Text('Title'),
);

📌 E. Scroll-under elevation
   - ListView-এর সঙ্গে AppBar ব্যবহার করো।
   - scrolledUnderElevation 0/3/6 তুলনা করো।

📌 F. Explicit AppBar override
   - AppBar.backgroundColor দিলে AppBarThemeData.backgroundColor override হয়।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- AppBarTheme
- AppBarThemeData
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
2. Change AppBarThemeData backgroundColor/foregroundColor.
3. Set centerTitle true/false.
4. Compare elevation and scrolledUnderElevation.
5. Change toolbarHeight.
6. Add titleTextStyle and toolbarTextStyle.
7. Customize iconTheme/actionsIconTheme.
8. Apply SystemUiOverlayStyle.light and dark.
9. Wrap a subtree with AppBarTheme(data: ...).
10. Explain how AppBarTheme differs from AppBarThemeData.

================================================================================
*/
