import 'package:dynamic_color/dynamic_color.dart';
import 'package:flutter/material.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const DynamicColorPracticeApp());

class DynamicColorPracticeApp extends StatelessWidget {
  const DynamicColorPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return DynamicColorBuilder(
      builder: (lightDynamic, darkDynamic) {
        final lightScheme = lightDynamic ??
            ColorScheme.fromSeed(
              seedColor: Colors.teal,
              brightness: Brightness.light,
            );

        final darkScheme = darkDynamic ??
            ColorScheme.fromSeed(
              seedColor: Colors.teal,
              brightness: Brightness.dark,
            );

        return MaterialApp(
          debugShowCheckedModeBanner: false,
          theme: ThemeData(
            useMaterial3: true,
            colorScheme: lightScheme,
          ),
          darkTheme: ThemeData(
            useMaterial3: true,
            colorScheme: darkScheme,
          ),
          home: Builder(
            builder: (context) {
              final scheme = Theme.of(context).colorScheme;
              final brandColor = Colors.orange.harmonizeWith(scheme.primary);

              return Scaffold(
                appBar: AppBar(title: const Text('M3 Dynamic Color')),
                body: Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(24),
                        color: scheme.primaryContainer,
                        child: Text(
                          'Device dynamic color',
                          style: TextStyle(
                            color: scheme.onPrimaryContainer,
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      Container(
                        padding: const EdgeInsets.all(24),
                        color: brandColor,
                        child: const Text(
                          'Harmonized brand color',
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }
}

/*
================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================

1. dynamic_color package-এর DynamicColorBuilder device/system color schemes retrieve করে।
2. builder lightDynamic ও darkDynamic ColorScheme দিতে পারে; platform support না থাকলে null।
3. lightDynamic null হলে ColorScheme.fromSeed() light fallback তৈরি করে।
4. darkDynamic null হলে ColorScheme.fromSeed() dark fallback তৈরি করে।
5. MaterialApp.theme ও darkTheme দুইটি scheme ব্যবহার করে।
6. Colors.orange.harmonizeWith(scheme.primary) brand color-কে dynamic primary-এর সঙ্গে
   visually harmonize করে।
7. Theme.of(context).colorScheme দিয়ে current light/dark scheme access করা হয়।

================================================================================
🇧🇩 3. LEARNING TOPIC – MATERIAL 3 DYNAMIC COLOR
================================================================================

📌 Dynamic Color কী?
   - Supported operating system থেকে user/system accent বা wallpaper-derived color scheme নেয়।
   - Material 3 semantic ColorScheme তৈরি করে।
   - App-এর palette user device theme-এর সঙ্গে adapt করতে পারে।

📌 Flutter core বনাম package:
   - ColorScheme.fromSeed(): developer-provided seed color থেকে palette তৈরি করে।
   - DynamicColorBuilder: supported OS থেকে system dynamic colors সংগ্রহ করে।
   - দুটো একই জিনিস নয়; DynamicColorBuilder unavailable হলে seed-based fallback ব্যবহার করা যায়।

📌 Platform support (dynamic_color package):
   - Android 12 / API 31 (S)+: wallpaper-derived dynamic color।
   - Windows: system accent/window color।
   - macOS: system accent color।
   - Linux: supported desktop portal/GTK accent color।
   - iOS ও Web-এর জন্য এই package বর্তমানে dynamic system color provide করে না; fallback scheme
     ব্যবহার হবে।

📌 Important:
   1. DynamicColorBuilder external package-এর StatefulWidget।
   2. builder callback-এ lightDynamic ও darkDynamic nullable ColorScheme পাওয়া যায়।
   3. Dynamic colors unavailable হলে null; fallback অবশ্যই provide করো।
   4. MaterialApp-এর theme ও darkTheme-এ respective schemes দিতে হবে।
   5. ThemeMode app কোন scheme ব্যবহার করবে তা নির্ধারণ করে।
   6. harmonizeWith() custom brand color-কে dynamic primary-এর সঙ্গে harmonize করে।
   7. Dynamic color availability platform/device/OS version অনুযায়ী নির্ভরশীল।

📌 শেখার লক্ষ্য:
   - DynamicColorBuilder ব্যবহার করা।
   - Dynamic ও fallback ColorScheme তৈরি করা।
   - Light/dark dynamic colors configure করা।
   - Custom brand color harmonize করা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – DYNAMICCOLORBUILDER
================================================================================

📌 Package import:

import 'package:dynamic_color/dynamic_color.dart';

📌 Constructor:

DynamicColorBuilder({
  Key? key,
  required Widget Function(
    ColorScheme? lightDynamic,
    ColorScheme? darkDynamic,
  ) builder,
})

1. key → Key?
   - Widget identity নির্ধারণ করে।

2. builder → Widget Function(ColorScheme?, ColorScheme?)
   - Required।
   - Device dynamic light/dark schemes দিয়ে child Widget তৈরি করে।

📌 Callback parameters:

1. lightDynamic → ColorScheme?
   - Device/system dynamic light color scheme।
   - Unsupported/unavailable হলে null।

2. darkDynamic → ColorScheme?
   - Device/system dynamic dark color scheme।
   - Unsupported/unavailable হলে null।

================================================================================
🇧🇩 4.1 DYNAMICCOLORBUILDER – STATE/LIFECYCLE
================================================================================

1. DynamicColorBuilder একটি StatefulWidget।
2. createState() → DynamicColorBuilderState
   - Dynamic color platform listener/plugin state manage করে।
3. OS dynamic colors পাওয়া/পরিবর্তন হলে builder আবার execute হতে পারে।
4. App-level fallback builder-এর মধ্যে provide করো।
5. DynamicColorBuilder নিজে ThemeData তৈরি করে না; callback-এর ভিতরে app theme তৈরি করতে হয়।

================================================================================
🇧🇩 4.2 DYNAMICCOLORPLUGIN – RELATED PLATFORM API
================================================================================

📌 DynamicColorPlugin:
   - Package-এর platform interface/plugin access।
   - Supported platform থেকে system color information retrieve করে।

Common APIs:
1. DynamicColorPlugin.getAccentColor()
   - Supported desktop platform-এর system accent color retrieve করে।

2. DynamicColorPlugin.getCorePalette()
   - Android system CorePalette retrieve করতে পারে।

📌 Direct plugin calls advanced use case; সাধারণ app integration-এর জন্য DynamicColorBuilder
   যথেষ্ট।

================================================================================
🇧🇩 4.3 COLOR HARMONIZATION – EXTENSION API
================================================================================

📌 Color.harmonizeWith(Color designColor) → Color
   - Custom color-এর hue/chroma dynamic design color-এর সঙ্গে visually harmonize করে।
   - Original color-এর identity যতটা সম্ভব বজায় রাখে।

📌 ColorScheme.harmonized() → ColorScheme
   - ColorScheme-এর semantic colors harmonize করে।

📌 Example:

final brandColor = Colors.orange.harmonizeWith(colorScheme.primary);

📌 Harmonization color generation-এর বিকল্প নয়; generated palette-এর সঙ্গে custom brand colors
   visually integrate করতে সাহায্য করে।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. ColorScheme
   - Material 3 semantic color roles।

2. ColorScheme.fromSeed()
   - Dynamic colors unavailable হলে fallback palette তৈরি করে।

3. ThemeData
   - Light/dark ColorScheme app theme-এ configure করে।

4. MaterialApp
   - theme, darkTheme ও themeMode provide করে।

5. ThemeMode
   - Light/dark/system theme selection।

6. DynamicColorBuilder
   - System dynamic schemes provide করে।

7. DynamicColorPlugin
   - Platform dynamic color access।

8. Color.harmonizeWith()
   - Custom brand color harmonize করে।

9. ColorScheme.harmonized()
   - Scheme colors harmonize করে।

10. Brightness
    - Light/dark scheme selection।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Dynamic color with fallback

DynamicColorBuilder(
  builder: (lightDynamic, darkDynamic) {
    final light = lightDynamic ??
        ColorScheme.fromSeed(seedColor: Colors.teal);

    final dark = darkDynamic ??
        ColorScheme.fromSeed(
          seedColor: Colors.teal,
          brightness: Brightness.dark,
        );

    return MaterialApp(
      theme: ThemeData(colorScheme: light, useMaterial3: true),
      darkTheme: ThemeData(colorScheme: dark, useMaterial3: true),
      home: const MyHomePage(),
    );
  },
);

📌 B. Harmonize a brand color

final brandColor = Colors.orange.harmonizeWith(
  Theme.of(context).colorScheme.primary,
);

📌 C. Harmonize a complete scheme

final harmonizedScheme = colorScheme.harmonized();

📌 D. Test fallback
   - Dynamic scheme null ধরে seed-based fallback verify করো।
   - Unsupported platform-এ app theme ঠিক আছে কি না পরীক্ষা করো।

📌 E. Android dynamic color
   - Android 12+ device wallpaper পরিবর্তন করে app palette observe করো।

📌 F. Desktop dynamic color
   - Supported Windows/macOS/Linux environment-এ system accent change করে পরীক্ষা করো।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- DynamicColorBuilder
- DynamicColorBuilderState
- DynamicColorPlugin
- ColorScheme
- ColorScheme.fromSeed
- ColorScheme.harmonized
- Color.harmonizeWith
- ThemeData
- MaterialApp
- ThemeMode
- Brightness

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Run the app on Android 12+ and inspect dynamic colors.
2. Change device wallpaper and observe palette updates.
3. Test lightDynamic and darkDynamic independently.
4. Test fallback when dynamic schemes are null.
5. Compare DynamicColorBuilder with ColorScheme.fromSeed.
6. Configure MaterialApp theme and darkTheme.
7. Change ThemeMode and inspect both schemes.
8. Harmonize a custom brand color.
9. Harmonize a complete ColorScheme.
10. Test the app on Android, Windows, macOS, Linux and Web; document platform fallback behavior.

================================================================================
*/
