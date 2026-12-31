import 'package:flutter/material.dart';

void main() => runApp(const ThemeModePracticeApp());

class ThemeModePracticeApp extends StatefulWidget {
  const ThemeModePracticeApp({super.key});

  @override
  State<ThemeModePracticeApp> createState() => _ThemeModePracticeAppState();
}

class _ThemeModePracticeAppState extends State<ThemeModePracticeApp> {
  ThemeMode _themeMode = ThemeMode.light;

  void _toggleTheme() {
    setState(() {
      _themeMode =
          _themeMode == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.teal,
          brightness: Brightness.light,
        ),
      ),
      darkTheme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.teal,
          brightness: Brightness.dark,
        ),
      ),
      themeMode: _themeMode,
      home: Scaffold(
        appBar: AppBar(
          title: const Text('ThemeMode Practice'),
          actions: [
            IconButton(
              tooltip: 'Toggle light/dark theme',
              onPressed: _toggleTheme,
              icon: Icon(
                _themeMode == ThemeMode.dark
                    ? Icons.light_mode
                    : Icons.dark_mode,
              ),
            ),
          ],
        ),
        body: Center(
          child: Builder(
            builder: (context) {
              final brightness = Theme.of(context).brightness;

              return Text(
                brightness == Brightness.dark ? 'Dark Theme' : 'Light Theme',
                style: Theme.of(context).textTheme.headlineMedium,
              );
            },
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

1. StatefulWidget root-এ current ThemeMode রাখা হয়েছে।
2. MaterialApp.theme light ThemeData provide করে।
3. MaterialApp.darkTheme dark ThemeData provide করে।
4. MaterialApp.themeMode current theme selection নির্ধারণ করে।
5. IconButton press করলে setState() ThemeMode.light/dark toggle করে।
6. Theme.of(context).brightness current resolved theme brightness জানায়।
7. MaterialApp descendants theme change হলে rebuild হয়।

================================================================================
🇧🇩 3. LEARNING TOPIC – THEMEMODE
================================================================================

📌 ThemeMode কী?
   - MaterialApp/CupertinoApp-এর theme selection enum।
   - Light, dark বা platform system brightness অনুযায়ী theme choose করে।

📌 ThemeMode values:
   1. ThemeMode.system
      - Platform brightness অনুযায়ী theme select করে।
   2. ThemeMode.light
      - MaterialApp.theme ব্যবহার করে।
   3. ThemeMode.dark
      - MaterialApp.darkTheme ব্যবহার করে; null হলে theme fallback হতে পারে।

📌 Important:
   1. ThemeMode Widget নয়; enum value।
   2. MaterialApp.theme light/default theme।
   3. MaterialApp.darkTheme dark theme।
   4. MaterialApp.themeMode selected theme determine করে।
   5. themeMode default ThemeMode.system।
   6. System mode-এ MediaQuery.platformBrightnessOf(context) platform brightness দেয়।
   7. Theme.of(context).brightness resolved ThemeData brightness দেয়।
   8. ThemeMode change করতে app root state update করতে হয়।
   9. ThemeData.copyWith() দিয়ে existing theme customize করা যায়।
   10. User preference persistence চাইলে app নিজে storage manage করে।

📌 শেখার লক্ষ্য:
   - ThemeMode enum বোঝা।
   - Light/dark ThemeData তৈরি করা।
   - MaterialApp.themeMode control করা।
   - State change দিয়ে runtime theme switch করা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – THEMEMODE
================================================================================

📌 Enum:

enum ThemeMode {
  system,
  light,
  dark,
}

1. ThemeMode.system
   - Platform brightness অনুযায়ী theme select করে।

2. ThemeMode.light
   - MaterialApp.theme ব্যবহার করে।

3. ThemeMode.dark
   - MaterialApp.darkTheme ব্যবহার করে।

📌 ThemeMode-এর instance properties/methods নেই; এটি enum।

================================================================================
🇧🇩 4.1 MATERIALAPP – THEME PARAMETERS
================================================================================

1. theme → ThemeData?
   - Light/default theme configuration।

2. darkTheme → ThemeData?
   - Dark theme configuration।

3. themeMode → ThemeMode
   - Default ThemeMode.system।
   - কোন ThemeData active হবে তা নির্ধারণ করে।

4. highContrastTheme → ThemeData?
   - High-contrast light theme configuration।

5. highContrastDarkTheme → ThemeData?
   - High-contrast dark theme configuration।

📌 Resolution:
   - ThemeMode.light → theme
   - ThemeMode.dark → darkTheme; null হলে theme fallback
   - ThemeMode.system → platform brightness অনুযায়ী theme/darkTheme

================================================================================
🇧🇩 4.2 BRIGHTNESS – RELATED ENUM
================================================================================

enum Brightness {
  dark,
  light,
}

1. Brightness.light
   - Light color/contrast assumptions।

2. Brightness.dark
   - Dark color/contrast assumptions।

📌 ThemeMode.system platform brightness দেখে; Theme.of(context).brightness current theme-এর
   resolved brightness জানায়।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. MaterialApp
   - App-level theme configuration।

2. ThemeData
   - Theme visual configuration object।

3. Theme
   - Descendant theme data access।

4. ColorScheme
   - Light/dark semantic color roles।

5. Brightness
   - Light/dark brightness enum।

6. MediaQuery.platformBrightnessOf
   - Platform brightness access।

7. Theme.of(context).brightness
   - Current resolved theme brightness।

8. StatefulWidget
   - Runtime theme selection state রাখে।

9. setState()
   - ThemeMode update হলে rebuild করে।

10. SharedPreferences
    - Optional external/local persistence package; Flutter core নয়।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Light mode

MaterialApp(
  theme: ThemeData.light(),
  darkTheme: ThemeData.dark(),
  themeMode: ThemeMode.light,
);

📌 B. Dark mode

MaterialApp(
  theme: ThemeData.light(),
  darkTheme: ThemeData.dark(),
  themeMode: ThemeMode.dark,
);

📌 C. System mode

MaterialApp(
  theme: ThemeData.light(),
  darkTheme: ThemeData.dark(),
  themeMode: ThemeMode.system,
);

📌 D. Read current brightness

final brightness = Theme.of(context).brightness;

📌 E. Read platform brightness

final platformBrightness = MediaQuery.platformBrightnessOf(context);

📌 F. Persistence
   - User preference save করতে app storage package ব্যবহার করতে পারে।
   - App start-এর আগে saved ThemeMode load করে MaterialApp-এ provide করো।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- ThemeMode
- MaterialApp
- ThemeData
- Theme
- ColorScheme
- Brightness
- MediaQuery
- StatefulWidget
- setState
- SharedPreferences (external package)

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Run the example and toggle light/dark.
2. Change light/dark ColorScheme seed.
3. Add a third System option and compare behavior.
4. Read Theme.of(context).brightness.
5. Read MediaQuery.platformBrightnessOf(context).
6. Remove darkTheme and test ThemeMode.dark fallback.
7. Add a local Theme widget and compare.
8. Save a ThemeMode preference using storage.
9. Restore saved preference during app startup.
10. Explain ThemeMode versus Brightness.

================================================================================
*/
