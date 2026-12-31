import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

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
          scrolledUnderElevation: 4,
          titleTextStyle: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
          systemOverlayStyle: SystemUiOverlayStyle.light,
        ),
      ),
      home: Scaffold(
        appBar: AppBar(
          title: const Text('AppBarTheme Practice'),
          actions: const [Icon(Icons.settings)],
        ),
        body: ListView.builder(
          itemCount: 30,
          itemBuilder: (context, index) {
            return ListTile(title: Text('List item $index'));
          },
        ),
      ),
    );
  }
}

/*
================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================

1. AppBarThemeData হলো AppBar-এর visual configuration object।
2. ThemeData.appBarTheme-এ app-wide AppBar defaults দেওয়া হয়েছে।
3. backgroundColor AppBar surface color নির্ধারণ করে।
4. foregroundColor title/actions/foreground elements-এর default color দেয়।
5. centerTitle title alignment নির্ধারণ করে।
6. scrolledUnderElevation content AppBar-এর নিচে scroll হলে elevation নির্ধারণ করে।
7. systemOverlayStyle status/navigation bar system UI appearance configure করে।

================================================================================
🇧🇩 3. LEARNING TOPIC – APPBARTHEME
================================================================================

📌 AppBarTheme কী?
   - Descendant AppBar widgets-এর default properties provide করা InheritedTheme।
   - AppBarThemeData হলো actual immutable configuration object।
   - ThemeData.appBarTheme-এর মাধ্যমে app-wide defaults provide করা যায়।

📌 AppBarTheme বনাম AppBarThemeData:
   - AppBarTheme: InheritedTheme widget; local subtree-তে data provide করে।
   - AppBarThemeData: background, elevation, title/icon styles-এর configuration।
   - ThemeData.appBarTheme property AppBarThemeData ধারণ করে।

📌 Important:
   1. AppBarTheme-এর সব direct style properties default null।
   2. AppBarThemeData.copyWith() দিয়ে selected defaults change করা যায়।
   3. AppBarTheme.of(context) nearest AppBarThemeData ফেরত দেয়।
   4. AppBarTheme constructor-এর legacy color parameter deprecated; backgroundColor ব্যবহার করো।
   5. scrolledUnderElevation Material 3 scroll-under state-এর জন্য গুরুত্বপূর্ণ।
   6. systemOverlayStyle status bar/navigation system icons/colors control করে।
   7. AppBar-এর explicit property inherited theme value override করে।

📌 শেখার লক্ষ্য:
   - AppBarTheme ও AppBarThemeData-এর পার্থক্য বোঝা।
   - ThemeData.appBarTheme configure করা।
   - Local AppBarTheme provide করা।
   - SystemUiOverlayStyle ও scroll-under elevation বোঝা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – APPBARTHEME
================================================================================

📌 A. AppBarTheme constructor

const AppBarTheme({
  Key? key,
  Color? backgroundColor,
  Color? foregroundColor,
  double? elevation,
  double? scrolledUnderElevation,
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
  EdgeInsetsGeometry? actionsPadding,
  AppBarThemeData? data,
  Widget? child,
})

📌 সব parameters optional; default null।

1. backgroundColor → Color?
   - Descendant AppBar-এর background color।

2. foregroundColor → Color?
   - Title/actions/foreground default color।

3. elevation → double?
   - AppBar elevation।

4. scrolledUnderElevation → double?
   - Content AppBar-এর নিচে scroll হলে elevation।

5. shadowColor → Color?
   - AppBar shadow color।

6. surfaceTintColor → Color?
   - Material 3 surface tint।

7. shape → ShapeBorder?
   - AppBar shape/border geometry।

8. iconTheme → IconThemeData?
   - Leading/default icons style।

9. actionsIconTheme → IconThemeData?
   - Actions icons style।

10. centerTitle → bool?
    - Title center হবে কি না।

11. titleSpacing → double?
    - Title-এর horizontal spacing।

12. leadingWidth → double?
    - Leading widget-এর width।

13. toolbarHeight → double?
    - Toolbar height।

14. toolbarTextStyle → TextStyle?
    - Toolbar text style।

15. titleTextStyle → TextStyle?
    - Title text style।

16. systemOverlayStyle → SystemUiOverlayStyle?
    - Status/navigation system UI appearance।

17. actionsPadding → EdgeInsetsGeometry?
    - Actions area padding।

18. data → AppBarThemeData?
    - Inherited theme-এর configuration object।

19. child → Widget?
    - AppBarTheme-এর descendant subtree।

================================================================================
🇧🇩 4.1 APPBARTHEME – INHERITED METHODS
================================================================================

1. AppBarTheme.of(BuildContext context) → AppBarThemeData
   - Nearest AppBarTheme ancestor-এর data ফেরত দেয়।

2. AppBarTheme.lerp(
     AppBarTheme? a,
     AppBarTheme? b,
     double t,
   ) → AppBarTheme
   - দুইটি AppBarTheme-এর মধ্যে interpolation করে।

3. AppBarTheme.copyWith({...}) → AppBarTheme
   - AppBarTheme widget-এর selected properties replace করে নতুন widget তৈরি করে।

4. updateShouldNotify(covariant AppBarTheme oldWidget) → bool
   - Descendant dependents notify হবে কি না নির্ধারণ করে।

================================================================================
🇧🇩 4.2 APPBARTHEMEDATA – IMPORTANT PROPERTIES AND METHODS
================================================================================

📌 AppBarThemeData:
   - AppBar visual configuration object।
   - ThemeData.appBarTheme-এর type।

Important properties:
   - backgroundColor
   - foregroundColor
   - elevation
   - scrolledUnderElevation
   - shadowColor
   - surfaceTintColor
   - shape
   - iconTheme
   - actionsIconTheme
   - centerTitle
   - titleSpacing
   - leadingWidth
   - toolbarHeight
   - toolbarTextStyle
   - titleTextStyle
   - systemOverlayStyle
   - actionsPadding

Important methods:
   - copyWith({...}) → AppBarThemeData
   - AppBarThemeData.lerp(a, b, t) → AppBarThemeData

📌 AppBarThemeData constructor-এর default values সাধারণত null; AppBar/ThemeData fallback
   values ব্যবহার করে।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. AppBar
   - Actual top app bar widget।

2. AppBarThemeData
   - AppBar configuration data।

3. ThemeData
   - AppBarThemeData app-wide provide করে।

4. Theme
   - App-level inherited theme।

5. SystemUiOverlayStyle
   - Status/navigation system UI configuration।

6. IconThemeData
   - Leading/actions icon styling।

7. TextStyle
   - Title/toolbar typography।

8. ShapeBorder
   - AppBar surface shape।

9. Scaffold
   - AppBar-এর common parent scaffold।

10. SliverAppBar
    - Scrollable/collapsible app bar; AppBarTheme defaults inherit করতে পারে।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Global AppBar theme

ThemeData(
  appBarTheme: const AppBarThemeData(
    backgroundColor: Colors.teal,
    foregroundColor: Colors.white,
    centerTitle: true,
  ),
);

📌 B. Local AppBarTheme

AppBarTheme(
  data: const AppBarThemeData(
    backgroundColor: Colors.deepPurple,
    foregroundColor: Colors.white,
  ),
  child: Scaffold(
    appBar: AppBar(title: const Text('Local theme')),
  ),
);

📌 C. Scroll-under elevation
   - ListView scroll করে scrolledUnderElevation observe করো।

📌 D. System UI style
   - SystemUiOverlayStyle.light ও dark compare করো।
   - Android/iOS system bar behavior platform অনুযায়ী verify করো।

📌 E. Title and action styles
   - titleTextStyle, iconTheme ও actionsIconTheme আলাদাভাবে configure করো।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- AppBarTheme
- AppBarThemeData
- AppBar
- SliverAppBar
- ThemeData
- Theme
- SystemUiOverlayStyle
- IconThemeData
- TextStyle
- ShapeBorder
- Scaffold

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Run the example and inspect AppBar theme.
2. Change backgroundColor and foregroundColor.
3. Change centerTitle and titleSpacing.
4. Configure titleTextStyle.
5. Configure iconTheme and actionsIconTheme.
6. Change elevation and scrolledUnderElevation.
7. Change shadowColor and surfaceTintColor.
8. Use SystemUiOverlayStyle.light/dark.
9. Create a local AppBarTheme widget.
10. Apply the same theme to AppBar and SliverAppBar.

================================================================================
*/
