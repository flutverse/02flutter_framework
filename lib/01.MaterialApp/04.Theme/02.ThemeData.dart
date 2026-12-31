import 'package:flutter/material.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const ThemeDataPracticeApp());

class ThemeDataPracticeApp extends StatelessWidget {
  const ThemeDataPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: Colors.teal,
        brightness: Brightness.light,
      ),
      textTheme: const TextTheme(
        headlineSmall: TextStyle(fontWeight: FontWeight.bold),
        bodyLarge: TextStyle(fontSize: 18),
      ),
      appBarTheme: const AppBarTheme(
        centerTitle: true,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.teal,
          foregroundColor: Colors.white,
        ),
      ),
    );

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: theme,
      home: Scaffold(
        appBar: AppBar(title: const Text('ThemeData Practice')),
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Themed heading',
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const SizedBox(height: 16),
              const Text('ThemeData configures the app appearance.'),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () {},
                child: const Text('Themed Button'),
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

1. ThemeData immutable configuration object তৈরি করে।
2. colorScheme Material color roles define করে।
3. useMaterial3 true হলে Material 3 component defaults ব্যবহার হয়।
4. textTheme typography styles define করে।
5. appBarTheme AppBar-এর shared default appearance নির্ধারণ করে।
6. elevatedButtonTheme ElevatedButton-এর default ButtonStyle সরবরাহ করে।
7. MaterialApp.theme পুরো app-এর descendant widgets-এ ThemeData provide করে।

================================================================================
🇧🇩 3. LEARNING TOPIC – THEMEDATA
================================================================================

📌 ThemeData কী?
   - Material app-এর visual design configuration object।
   - ColorScheme, typography, icon styles এবং component-specific theme data ধারণ করে।
   - Theme widget/MaterialApp-এর মাধ্যমে descendant widgets-এ সরবরাহ হয়।

📌 ThemeData-এর প্রধান অংশ:
   1. Color: colorScheme, scaffoldBackgroundColor, canvasColor, shadowColor ইত্যাদি।
   2. Typography: textTheme, primaryTextTheme।
   3. Icons: iconTheme, primaryIconTheme।
   4. Components: appBarTheme, cardTheme, inputDecorationTheme, button themes ইত্যাদি।
   5. Interaction colors: focusColor, hoverColor, splashColor, highlightColor।
   6. Material version: useMaterial3।

📌 Important:
   1. ThemeData immutable; copyWith() দিয়ে নতুন instance তৈরি করো।
   2. MaterialApp.theme হলো light/default theme।
   3. MaterialApp.darkTheme dark mode-এর theme।
   4. MaterialApp.themeMode theme selection নির্ধারণ করে।
   5. ColorScheme.fromSeed() seed color থেকে coordinated palette তৈরি করে।
   6. useMaterial3 default true in current Flutter SDK।
   7. Component theme fields-এর type/data class Flutter version অনুযায়ী evolve করতে পারে।

📌 শেখার লক্ষ্য:
   - ThemeData constructor ও factories বোঝা।
   - ColorScheme ও component themes configure করা।
   - copyWith()/lerp() ব্যবহার করা।
   - MaterialApp-এর theme/lightTheme/darkTheme relationship বোঝা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – THEMEDATA
================================================================================

📌 A. ThemeData constructor

ThemeData({
  Brightness? brightness,
  ColorScheme? colorScheme,
  Color? colorSchemeSeed,
  bool? useMaterial3,
  TextTheme? textTheme,
  TextTheme? primaryTextTheme,
  IconThemeData? iconTheme,
  IconThemeData? primaryIconTheme,
  AppBarThemeData? appBarTheme,
  CardThemeData? cardTheme,
  ChipThemeData? chipTheme,
  DividerThemeData? dividerTheme,
  InputDecorationThemeData? inputDecorationTheme,
  ElevatedButtonThemeData? elevatedButtonTheme,
  TextButtonThemeData? textButtonTheme,
  OutlinedButtonThemeData? outlinedButtonTheme,
  FloatingActionButtonThemeData? floatingActionButtonTheme,
  DialogThemeData? dialogTheme,
  SnackBarThemeData? snackBarTheme,
  PopupMenuThemeData? popupMenuTheme,
  NavigationBarThemeData? navigationBarTheme,
  NavigationRailThemeData? navigationRailTheme,
  TabBarThemeData? tabBarTheme,
  BottomSheetThemeData? bottomSheetTheme,
  ListTileThemeData? listTileTheme,
  Color? scaffoldBackgroundColor,
  Color? canvasColor,
  Color? cardColor,
  Color? dividerColor,
  Color? shadowColor,
  Color? splashColor,
  Color? focusColor,
  Color? hoverColor,
  Color? highlightColor,
  Color? disabledColor,
  // আরও component-specific theme parameters আছে।
})

📌 Note:
   - ThemeData constructor-এর full parameter list অনেক বড় এবং Flutter SDK version অনুযায়ী পরিবর্তিত হয়।
   - উপরের signature-টি প্রধান configuration categories দেখায়; এটি সম্পূর্ণ signature নয়।
   - একই constructor-এ colorScheme ও colorSchemeSeed একসঙ্গে দেওয়া যাবে না।
   - বর্তমান SDK-তে component theme-গুলোর জন্য ThemeData suffix Data types ব্যবহার করা হয়।

📌 B. Named constructors/factories:

1. ThemeData()
   - Default theme configuration তৈরি করে।

2. ThemeData.light()
   - Light Material theme তৈরি করে।

3. ThemeData.dark()
   - Dark Material theme তৈরি করে।

4. ThemeData.fallback()
   - Fallback theme configuration তৈরি করে।

5. ThemeData.from({
     required ColorScheme colorScheme,
     TextTheme? textTheme,
   })
   - Existing ColorScheme থেকে theme তৈরি করে।

================================================================================
🇧🇩 4.1 THEDATA – IMPORTANT PROPERTIES
================================================================================

1. brightness → Brightness
   - Light/dark brightness।

2. colorScheme → ColorScheme
   - Material color roles।

3. useMaterial3 → bool
   - Material 3 design defaults ব্যবহার করবে কি না।

4. textTheme → TextTheme
   - General typography styles।

5. primaryTextTheme → TextTheme
   - Primary surface-এর উপর text styles।

6. iconTheme → IconThemeData
   - Default icon style।

7. primaryIconTheme → IconThemeData
   - Primary surface-এর icon style।

8. appBarTheme → AppBarThemeData
   - AppBar defaults।

9. cardTheme → CardThemeData
   - Card defaults।

10. chipTheme → ChipThemeData
    - Chip defaults।

11. dividerTheme → DividerThemeData
    - Divider defaults।

12. inputDecorationTheme → InputDecorationThemeData
    - InputDecoration defaults।

13. elevatedButtonTheme → ElevatedButtonThemeData
    - ElevatedButton default style।

14. textButtonTheme → TextButtonThemeData
    - TextButton default style।

15. outlinedButtonTheme → OutlinedButtonThemeData
    - OutlinedButton default style।

16. floatingActionButtonTheme → FloatingActionButtonThemeData
    - FAB defaults।

17. scaffoldBackgroundColor → Color
    - Scaffold background color।

18. canvasColor → Color
    - Material canvas default color।

19. shadowColor → Color
    - Default shadow color।

📌 ThemeData-তে আরও বহু component theme ও color properties আছে; সংশ্লিষ্ট dedicated lesson-এ
   সেগুলো বিস্তারিত আলোচনা করা হয়েছে।

================================================================================
🇧🇩 4.2 THEDATA – IMPORTANT METHODS
================================================================================

1. copyWith({...}) → ThemeData
   - Existing ThemeData-এর selected properties পরিবর্তন করে নতুন instance তৈরি করে।

2. ThemeData.lerp(
     ThemeData a,
     ThemeData b,
     double t,
   ) → ThemeData
   - দুইটি ThemeData-এর মধ্যে interpolation করে।

3. ThemeData.estimateBrightnessForColor(Color color) → Brightness
   - Color-এর perceived brightness estimate করে।

4. ThemeData.localize(
     MaterialLocalizations localizations,
     ScriptCategory category,
   ) → ThemeData
   - Localizations/script category অনুযায়ী localized theme data তৈরি করে।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. Theme
   - ThemeData descendant widgets-এ provide করে।

2. ColorScheme
   - Material color roles।

3. TextTheme
   - Typography styles।

4. IconThemeData
   - Icon styles।

5. ThemeExtension
   - Custom app-specific theme data।

6. ThemeMode
   - Light/dark/system theme selection।

7. MaterialApp
   - theme/lightTheme/darkTheme properties।

8. AppBarThemeData
   - AppBar component theme।

9. InputDecorationThemeData
   - TextField decoration defaults।

10. ButtonStyle
    - Button component style configuration।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Seed-based color scheme

ThemeData(
  colorScheme: ColorScheme.fromSeed(
    seedColor: Colors.teal,
    brightness: Brightness.light,
  ),
  useMaterial3: true,
);

📌 B. Copy existing theme

final updatedTheme = Theme.of(context).copyWith(
  scaffoldBackgroundColor: Colors.teal.shade50,
);

📌 C. Light and dark themes

MaterialApp(
  theme: ThemeData.light(),
  darkTheme: ThemeData.dark(),
  themeMode: ThemeMode.system,
  home: const MyHomePage(),
);

📌 D. Component theme

ThemeData(
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: Colors.teal,
      foregroundColor: Colors.white,
    ),
  ),
);

📌 E. ThemeExtension
   - Custom spacing/radius/color tokens তৈরি করতে ThemeExtension implement করো।

📌 F. Theme interpolation
   - ThemeData.lerp() দিয়ে animated theme transition-এর interpolation বোঝো।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- ThemeData
- Theme
- ColorScheme
- TextTheme
- IconThemeData
- ThemeExtension
- ThemeMode
- MaterialApp
- AppBarThemeData
- CardThemeData
- ChipThemeData
- DividerThemeData
- InputDecorationThemeData
- ElevatedButtonThemeData
- TextButtonThemeData
- OutlinedButtonThemeData
- FloatingActionButtonThemeData

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Run the example and inspect MaterialApp.theme.
2. Change ColorScheme seedColor.
3. Change brightness.
4. Configure textTheme.
5. Configure appBarTheme.
6. Configure elevatedButtonTheme.
7. Create light and dark ThemeData.
8. Use ThemeData.copyWith().
9. Compare ThemeData() and ThemeData.from().
10. Build a complete Material 3 theme using component theme data.

================================================================================
*/
