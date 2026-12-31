import 'package:flutter/material.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const DarkLightSwitchApp());

class DarkLightSwitchApp extends StatefulWidget {
  const DarkLightSwitchApp({super.key});

  @override
  State<DarkLightSwitchApp> createState() => _DarkLightSwitchAppState();
}

class _DarkLightSwitchAppState extends State<DarkLightSwitchApp> {
  ThemeMode _themeMode = ThemeMode.system;

  @override
  Widget build(BuildContext context) {
    final lightScheme = ColorScheme.fromSeed(
      seedColor: Colors.teal,
      brightness: Brightness.light,
    );

    final darkScheme = ColorScheme.fromSeed(
      seedColor: Colors.teal,
      brightness: Brightness.dark,
    );

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Dark Light Switch',
      themeMode: _themeMode,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: lightScheme,
      ),
      darkTheme: ThemeData(
        useMaterial3: true,
        colorScheme: darkScheme,
      ),
      home: Scaffold(
        appBar: AppBar(title: const Text('Dark / Light Switch')),
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text('Select theme mode'),
              const SizedBox(height: 16),
              SegmentedButton<ThemeMode>(
                segments: const [
                  ButtonSegment(
                    value: ThemeMode.light,
                    label: Text('Light'),
                    icon: Icon(Icons.light_mode),
                  ),
                  ButtonSegment(
                    value: ThemeMode.dark,
                    label: Text('Dark'),
                    icon: Icon(Icons.dark_mode),
                  ),
                  ButtonSegment(
                    value: ThemeMode.system,
                    label: Text('System'),
                    icon: Icon(Icons.settings_brightness),
                  ),
                ],
                selected: {_themeMode},
                onSelectionChanged: (selection) {
                  setState(() => _themeMode = selection.first);
                },
              ),
              const SizedBox(height: 24),
              Text('Selected: $_themeMode'),
              Text('Brightness: ${Theme.of(context).brightness}'),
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

1. _themeMode হলো StatefulWidget-এর selected ThemeMode state।
2. theme property light ThemeData provide করে।
3. darkTheme property dark ThemeData provide করে।
4. themeMode কোন ThemeData apply হবে তা নির্ধারণ করে।
5. SegmentedButton<ThemeMode> তিনটি enum value select করতে দেয়।
6. onSelectionChanged setState() call করে MaterialApp rebuild করে।
7. Theme.of(context).brightness current effective brightness দেখায়।

================================================================================
🇧🇩 3. LEARNING TOPIC – THEMEMODE AND RUNTIME THEME SWITCHING
================================================================================

📌 ThemeMode কী?
   - MaterialApp-এর lightTheme/darkTheme থেকে কোন theme active হবে তা নির্ধারণকারী enum।
   - এটি Widget নয়; MaterialApp.themeMode property-তে ব্যবহার হয়।

📌 ThemeMode values:
   1. ThemeMode.system: device brightness অনুসরণ করে।
   2. ThemeMode.light: light theme force করে।
   3. ThemeMode.dark: dark theme force করে।

📌 Theme selection:
   - theme: light/default ThemeData।
   - darkTheme: dark ThemeData।
   - themeMode: কোন theme active হবে।
   - highContrastTheme/highContrastDarkTheme: supported high-contrast variants।

📌 Important:
   1. themeMode default ThemeMode.system।
   2. darkTheme null হলে theme ব্যবহার হয়; আলাদা dark palette তৈরি হয় না।
   3. theme null হলে MaterialApp framework fallback light theme ব্যবহার করে।
   4. ThemeData.colorScheme.brightness ও ThemeData.brightness consistent রাখো।
   5. Runtime switch করতে StatefulWidget/setState অথবা app state management ব্যবহার করা যায়।
   6. User selection persist করতে shared_preferences/Hive/database ব্যবহার করা যেতে পারে।
   7. MaterialApp theme transition themeAnimationDuration/themeAnimationCurve দিয়ে configure হয়।

📌 শেখার লক্ষ্য:
   - ThemeMode enum values বোঝা।
   - MaterialApp theme/darkTheme/themeMode configure করা।
   - Runtime theme switching করা।
   - Theme preference persist করার ধারণা বোঝা।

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
   - Default।
   - Operating system brightness অনুসরণ করে।

2. ThemeMode.light
   - Light theme force করে।

3. ThemeMode.dark
   - Dark theme force করে।

================================================================================
🇧🇩 4.1 MATERIALAPP – THEME PROPERTIES
================================================================================

1. theme → ThemeData?
   - Default null।
   - App-এর light/default theme।

2. darkTheme → ThemeData?
   - Default null।
   - App-এর dark theme।

3. themeMode → ThemeMode
   - Default ThemeMode.system।
   - Light/dark/system selection।

4. highContrastTheme → ThemeData?
   - Default null।
   - High-contrast light theme।

5. highContrastDarkTheme → ThemeData?
   - Default null।
   - High-contrast dark theme।

6. themeAnimationDuration → Duration
   - Theme transition duration।

7. themeAnimationCurve → Curve
   - Theme transition animation curve।

8. themeAnimationStyle → AnimationStyle?
   - Theme transition animation configuration; available SDK অনুযায়ী।

================================================================================
🇧🇩 4.2 THEDATA – BRIGHTNESS AND COLORSCHEME
================================================================================

1. brightness → Brightness
   - Theme-এর light/dark brightness।

2. colorScheme → ColorScheme
   - Semantic Material color roles।

3. useMaterial3 → bool
   - Material 3 component defaults enable করে।

📌 Light theme:

ThemeData(
  brightness: Brightness.light,
  colorScheme: ColorScheme.fromSeed(
    seedColor: Colors.teal,
    brightness: Brightness.light,
  ),
);

📌 Dark theme:

ThemeData(
  brightness: Brightness.dark,
  colorScheme: ColorScheme.fromSeed(
    seedColor: Colors.teal,
    brightness: Brightness.dark,
  ),
);

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. MaterialApp
   - App-level theme configuration।

2. ThemeData
   - Visual theme configuration object।

3. Theme
   - Inherited theme provider।

4. ColorScheme
   - Semantic color palette।

5. Brightness
   - Light/dark brightness enum।

6. ThemeMode
   - System/light/dark selection enum।

7. SegmentedButton
   - Single/multiple option selection UI।

8. Switch
   - Boolean theme toggle UI।

9. WidgetsBindingObserver
   - Platform brightness changes observe করতে পারে।

10. SharedPreferences/Hive
    - User theme preference persist করতে পারে।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Simple light/dark toggle

setState(() {
  _themeMode = _themeMode == ThemeMode.light
      ? ThemeMode.dark
      : ThemeMode.light;
});

📌 B. System mode

setState(() {
  _themeMode = ThemeMode.system;
});

📌 C. Persist preference
   - ThemeMode.name save করো।
   - App startup-এ stored value read করে ThemeMode restore করো।
   - Unknown stored value হলে safe fallback রাখো।

📌 D. Theme animation
   - themeAnimationDuration ও themeAnimationCurve change করে transition compare করো।

📌 E. High contrast
   - highContrastTheme ও highContrastDarkTheme configure করে accessibility test করো।

📌 F. Current brightness
   - Theme.of(context).brightness read করে effective theme brightness দেখো।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- ThemeMode
- MaterialApp
- ThemeData
- Theme
- ColorScheme
- Brightness
- SegmentedButton
- ButtonSegment
- Switch
- WidgetsBindingObserver
- SharedPreferences
- Hive

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Run the example and switch Light/Dark/System.
2. Change light and dark seed colors.
3. Display Theme.of(context).brightness.
4. Replace SegmentedButton with Switch.
5. Persist selected ThemeMode.
6. Restore saved theme on app startup.
7. Compare system mode with forced light/dark mode.
8. Configure themeAnimationDuration and themeAnimationCurve.
9. Add high-contrast themes.
10. Build a reusable theme controller for a MaterialApp.

================================================================================
*/
