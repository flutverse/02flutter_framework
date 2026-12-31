import 'package:material_ui/material_ui.dart';

void main() => runApp(const ThemeDataPracticeApp());

class ThemeDataPracticeApp extends StatelessWidget {
  const ThemeDataPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = ColorScheme.fromSeed(
      seedColor: Colors.teal,
      brightness: Brightness.light,
    );

    final ThemeData lightTheme = ThemeData.from(
      colorScheme: scheme,
      useMaterial3: true,
    ).copyWith(
      textTheme: const TextTheme(
        headlineSmall: TextStyle(fontWeight: FontWeight.bold),
      ),
      appBarTheme: const AppBarTheme(
        centerTitle: true,
      ),
    );

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: lightTheme,
      home: Scaffold(
        appBar: AppBar(title: const Text('ThemeData Practice')),
        body: Builder(
          builder: (context) {
            final theme = Theme.of(context);

            return Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'ThemeData',
                    style: theme.textTheme.headlineSmall,
                  ),
                  const SizedBox(height: 16),
                  FilledButton(
                    onPressed: () {},
                    child: const Text('Themed Button'),
                  ),
                ],
              ),
            );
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

1. ColorScheme.fromSeed() Material 3 color roles তৈরি করে।
2. ThemeData.from() ColorScheme থেকে ThemeData তৈরি করে।
3. useMaterial3 true হলে Material 3 component defaults ব্যবহার হয়।
4. copyWith() দিয়ে selected theme properties override করা হয়।
5. MaterialApp.theme app-wide ThemeData provide করে।
6. Theme.of(context) nearest ThemeData access করে।
7. TextTheme ও AppBarTheme component-specific appearance control করে।

================================================================================
🇧🇩 3. LEARNING TOPIC – THEMEDATA
================================================================================

📌 ThemeData কী?
   - Material widgets-এর visual configuration object।
   - ColorScheme, typography, icon defaults, component themes, platform behavior ও density
     settings এক জায়গায় রাখে।
   - Theme widget/MaterialApp-এর মাধ্যমে descendant widgets-এ পৌঁছে যায়।
   - ThemeData immutable; পরিবর্তনের জন্য copyWith() ব্যবহার করা হয়।

📌 ThemeData ব্যবহারের জায়গা:
   1. MaterialApp.theme
   2. MaterialApp.darkTheme
   3. Theme(data: ..., child: ...)
   4. Theme.merge(data: ..., child: ...)

📌 Important:
   1. ThemeData Widget নয়; এটি configuration object।
   2. Theme হলো inherited provider; ThemeData হলো provided data।
   3. ThemeData.from() ColorScheme থেকে theme তৈরি করে।
   4. ThemeData.light()/dark() standard brightness-based themes তৈরি করে।
   5. ThemeData.copyWith() existing theme-এর selected fields override করে।
   6. ThemeData.lerp() দুই theme-এর মধ্যে interpolation করে।
   7. useMaterial3 default true in current Flutter.
   8. ColorScheme roles preferred; legacy standalone color fields avoid করো।
   9. Component-specific themes যেমন AppBarTheme, CardTheme, ButtonStyle theme data
      আলাদা component appearance control করে।
   10. ThemeData values SDK version অনুযায়ী বাড়তে পারে।

📌 শেখার লক্ষ্য:
   - ThemeData constructors বোঝা।
   - ColorScheme ও component themes ব্যবহার করা।
   - copyWith() ও lerp() বোঝা।
   - Light/Dark themes তৈরি করা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – THEMEDATA
================================================================================

📌 Common constructor:

ThemeData({
  bool? useMaterial3,
  ColorScheme? colorScheme,
  Brightness? brightness,
  TextTheme? textTheme,
  TextTheme? primaryTextTheme,
  IconThemeData? iconTheme,
  IconThemeData? primaryIconTheme,
  Typography? typography,
  VisualDensity? visualDensity,
  TargetPlatform? platform,
  Color? scaffoldBackgroundColor,
  Object? appBarTheme,
  CardThemeData? cardTheme,
  Object? inputDecorationTheme,
  ElevatedButtonThemeData? elevatedButtonTheme,
  TextButtonThemeData? textButtonTheme,
  OutlinedButtonThemeData? outlinedButtonTheme,
  FloatingActionButtonThemeData? floatingActionButtonTheme,
  extensions,
  ...
})

📌 Note:
   - appBarTheme parameter Object?; AppBarThemeData অথবা legacy AppBarTheme গ্রহণ করে।
   - inputDecorationTheme parameter Object?; InputDecorationThemeData অথবা legacy InputDecorationTheme গ্রহণ করে।
   - ThemeData constructor-এ আরও অনেক color, typography, component theme ও platform parameters আছে।
   - এখানে frequently used parameters দেখানো হয়েছে; এটি complete constructor signature নয়।

📌 Important named constructors:

1. ThemeData()
   - Default theme configuration তৈরি করে।

2. ThemeData.light({bool? useMaterial3})
   - Light brightness theme তৈরি করে।

3. ThemeData.dark({bool? useMaterial3})
   - Dark brightness theme তৈরি করে।

4. ThemeData.from({
     required ColorScheme colorScheme,
     bool? useMaterial3,
   })
   - Supplied ColorScheme থেকে ThemeData তৈরি করে।

5. ThemeData.fallback()
   - Framework fallback theme তৈরি করে।

6. ThemeData.raw(...)
   - Full low-level field configuration দিয়ে ThemeData তৈরি করে।

================================================================================
🇧🇩 4.1 THEMEDATA – IMPORTANT PROPERTIES
================================================================================

📌 Color properties:
1. colorScheme → ColorScheme
2. brightness → Brightness
3. primaryColor → Color
4. scaffoldBackgroundColor → Color
5. canvasColor → Color
6. cardColor → Color
7. dividerColor → Color
8. focusColor → Color
9. hoverColor → Color
10. highlightColor → Color
11. splashColor → Color
12. shadowColor → Color

📌 Typography and icon properties:
13. textTheme → TextTheme
14. primaryTextTheme → TextTheme
15. iconTheme → IconThemeData
16. primaryIconTheme → IconThemeData
17. typography → Typography
18. fontFamily → String?
19. fontFamilyFallback → List<String>?

📌 Layout/platform properties:
20. visualDensity → VisualDensity
21. materialTapTargetSize → MaterialTapTargetSize
22. platform → TargetPlatform
23. pageTransitionsTheme → PageTransitionsTheme
24. scrollbarTheme → ScrollbarThemeData

📌 Component themes:
25. appBarTheme → AppBarTheme
26. cardTheme → CardThemeData
27. inputDecorationTheme → InputDecorationTheme
28. elevatedButtonTheme → ElevatedButtonThemeData
29. textButtonTheme → TextButtonThemeData
30. outlinedButtonTheme → OutlinedButtonThemeData
31. floatingActionButtonTheme → FloatingActionButtonThemeData
32. iconButtonTheme → IconButtonThemeData
33. dialogTheme → DialogThemeData
34. bottomSheetTheme → BottomSheetThemeData
35. snackBarTheme → SnackBarThemeData
36. navigationBarTheme → NavigationBarThemeData
37. navigationRailTheme → NavigationRailThemeData
38. drawerTheme → DrawerThemeData
39. chipTheme → ChipThemeData
40. dividerTheme → DividerThemeData

📌 Other important properties:
41. useMaterial3 → bool
42. extensions → Iterable<ThemeExtension<dynamic>>
43. applyElevationOverlayColor → bool
44. cupertinoOverrideTheme → NoDefaultCupertinoThemeData?

================================================================================
🇧🇩 4.2 THEMEDATA – IMPORTANT METHODS
================================================================================

1. copyWith({...}) → ThemeData
   - Selected properties override করে নতুন ThemeData তৈরি করে।

2. ThemeData.lerp(ThemeData a, ThemeData b, double t) → ThemeData
   - দুই ThemeData-এর মধ্যে interpolation করে।
   - t সাধারণত 0.0–1.0 range।

3. ThemeData.localize(ThemeData baseTheme, TextTheme localTextGeometry) → ThemeData
   - baseTheme-এর সঙ্গে localTextGeometry merge করে localized ThemeData তৈরি করে।

4. ThemeData.estimateBrightnessForColor(Color color) → Brightness
   - Color-এর luminance অনুযায়ী light/dark brightness estimate করে।

5. debugFillProperties(DiagnosticPropertiesBuilder properties) → void
   - Diagnostic properties যোগ করে।

6. toString() → String
   - ThemeData description ফেরত দেয়।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. Theme
   - ThemeData inherited provider।

2. ColorScheme
   - Material color roles।

3. TextTheme
   - Typography styles।

4. IconThemeData
   - Icon default configuration।

5. Typography
   - Material typography configuration।

6. ThemeExtension<T>
   - Custom application theme data যোগ করে।

7. AppBarThemeData
   - AppBar component theme configuration।

8. CardThemeData
   - Card component theme।

9. InputDecorationThemeData
   - Input decoration component theme configuration।

10. ThemeMode
    - MaterialApp light/dark/system selection।

11. VisualDensity
    - Component visual density।

12. PageTransitionsTheme
    - Route transition theme।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Create light theme

final lightTheme = ThemeData.light(useMaterial3: true);

📌 B. Create dark theme

final darkTheme = ThemeData.dark(useMaterial3: true);

📌 C. Create from ColorScheme

final theme = ThemeData.from(
  colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
  useMaterial3: true,
);

📌 D. Copy and override

final customTheme = Theme.of(context).copyWith(
  visualDensity: VisualDensity.compact,
);

📌 E. Add ThemeExtension
   - App-specific spacing, custom colors বা design tokens ThemeExtension-এ রাখো।
   - ThemeData.extensions-এ register করো।

📌 F. Interpolate themes

final interpolated = ThemeData.lerp(lightTheme, darkTheme, 0.5);

📌 G. ColorScheme-first design
   - Primary/secondary/surface roles ColorScheme-এ রাখো।
   - Component-specific style সংশ্লিষ্ট component theme-এ রাখো।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- ThemeData
- Theme
- ThemeMode
- ColorScheme
- TextTheme
- IconThemeData
- Typography
- ThemeExtension
- AppBarTheme
- CardThemeData
- InputDecorationTheme
- VisualDensity
- PageTransitionsTheme

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Run the example and inspect ThemeData.
2. Create ThemeData.light() and ThemeData.dark().
3. Create ThemeData.from() using a seed color.
4. Change useMaterial3.
5. Override TextTheme using copyWith().
6. Add AppBarTheme and CardThemeData.
7. Change VisualDensity.
8. Create a custom ThemeExtension.
9. Interpolate light and dark themes with ThemeData.lerp().
10. Explain why ThemeData is a configuration object, not a Widget.

================================================================================
*/
