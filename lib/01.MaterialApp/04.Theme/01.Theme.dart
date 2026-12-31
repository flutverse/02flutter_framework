import 'package:material_ui/material_ui.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const ThemePracticeApp());

class ThemePracticeApp extends StatelessWidget {
  const ThemePracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    final localTheme = ThemeData(
      colorScheme: ColorScheme.fromSeed(
        seedColor: Colors.teal,
        brightness: Brightness.light,
      ),
      useMaterial3: true,
    );

    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('Theme Practice')),
        body: Theme(
          data: localTheme,
          child: Builder(
            builder: (context) {
              final theme = Theme.of(context);

              return Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'Local Theme',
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
      ),
    );
  }
}

/*
================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================

1. ThemeData একটি local visual configuration তৈরি করে।
2. Theme widget ওই ThemeData descendant subtree-তে provide করে।
3. Builder নতুন BuildContext দেয়, যা local Theme-এর descendant।
4. Theme.of(context) nearest Theme ancestor-এর ThemeData ফেরত দেয়।
5. theme.textTheme ও FilledButton theme configuration ব্যবহার করে।
6. Local Theme শুধু Theme widget-এর child subtree-তে প্রযোজ্য।

================================================================================
🇧🇩 3. LEARNING TOPIC – THEME
================================================================================

📌 Theme কী?
   - Material widget subtree-এর visual configuration সরবরাহকারী InheritedTheme।
   - ThemeData-এর মাধ্যমে colors, typography, icons, component themes ও অন্যান্য visual defaults
     descendant widgets-এ পৌঁছে দেয়।
   - MaterialApp নিজেও app-wide ThemeData provide করে।

📌 Theme-এর কাজ:
   1. Centralized visual styling।
   2. Descendant widgets-এ theme data inherit করা।
   3. Local subtree-তে theme override করা।
   4. Parent ThemeData merge/extend করা।
   5. Theme.of(context) দিয়ে current theme access করা।

📌 Important:
   1. Theme হলো InheritedTheme; এটি সাধারণ StatefulWidget/StatelessWidget নয়।
   2. ThemeData হলো configuration object; Theme হলো inherited provider।
   3. Theme.of(context) nearest Theme ancestor খুঁজে।
   4. Theme.merge() parent ThemeData-এর সঙ্গে supplied data merge করে।
   5. ThemeData.copyWith() দিয়ে existing theme-এর কিছু property পরিবর্তন করা যায়।
   6. Theme পরিবর্তন হলে dependent descendant widgets rebuild হতে পারে।

📌 শেখার লক্ষ্য:
   - Theme ও ThemeData-এর পার্থক্য বোঝা।
   - Local Theme তৈরি করা।
   - Theme.of()/maybeOf() ব্যবহার করা।
   - Theme.merge() ও copyWith() বোঝা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – THEME
================================================================================

📌 Constructor:

Theme({
  Key? key,
  required ThemeData data,
  bool? isMaterialAppTheme,
  required Widget child,
})

1. key → Key?
   - Widget identity নির্ধারণ করে।

2. data → ThemeData
   - Required।
   - Descendant subtree-এর theme configuration।

3. isMaterialAppTheme → bool?
   - Default null।
   - MaterialApp-provided theme কিনা framework-কে জানায়।
   - সাধারণ local Theme তৈরি করলে manually set করার প্রয়োজন নেই।

4. child → Widget
   - Required।
   - যে subtree ThemeData inherit করবে।

📌 Static methods:

5. Theme.of(BuildContext context) → ThemeData
   - Nearest Theme ancestor-এর ThemeData ফেরত দেয়।
   - Ancestor না থাকলে fallback theme ব্যবহার করে।

6. Theme.maybeOf(BuildContext context) → ThemeData?
   - Nearest Theme ancestor থাকলে ThemeData ফেরত দেয়; না থাকলে null।

7. Theme.merge({
     Key? key,
     ThemeData? data,
     required Widget child,
   }) → Widget
   - Parent ThemeData-এর সঙ্গে supplied data merge করে local Theme তৈরি করে।

================================================================================
🇧🇩 4.1 THEME – IMPORTANT PROPERTIES
================================================================================

1. data → ThemeData
   - Current inherited theme configuration।

2. isMaterialAppTheme → bool?
   - Theme MaterialApp-এর app-level theme কি না।

3. child → Widget
   - Descendant subtree।

================================================================================
🇧🇩 4.2 THEME – RELATED LOOKUP METHODS
================================================================================

1. Theme.of(context)
   - ThemeData access করে।
   - Theme change হলে calling context dependency register করে।

2. Theme.maybeOf(context)
   - Optional Theme ancestor lookup।

3. Theme.merge(data: ..., child: ...)
   - Parent theme-এর সঙ্গে selected values merge করে।

4. ThemeData.copyWith(...)
   - Existing ThemeData-এর selected properties override করে নতুন ThemeData তৈরি করে।

📌 Theme.of(context) call করার context অবশ্যই যে local Theme পড়তে চাও তার descendant হতে হবে।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. ThemeData
   - Colors, typography ও component theme configuration।

2. MaterialApp
   - App-wide theme/lightTheme/darkTheme সরবরাহ করে।

3. ColorScheme
   - Material color roles define করে।

4. TextTheme
   - Typography styles define করে।

5. IconThemeData
   - Icon default style define করে।

6. ThemeExtension
   - Custom app-specific theme properties যোগ করে।

7. InheritedTheme
   - Theme-এর base inherited widget abstraction।

8. BuildContext
   - Nearest inherited Theme lookup করে।

9. ThemeMode
   - MaterialApp-এর light/dark/system theme selection।

10. ThemeData.copyWith()
    - Existing theme configuration update করে।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Read current theme

final theme = Theme.of(context);
final colorScheme = theme.colorScheme;

📌 B. Local theme

Theme(
  data: ThemeData(
    colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
  ),
  child: const MyPage(),
);

📌 C. Merge with parent

Theme.merge(
  data: ThemeData(
    textTheme: const TextTheme(
      titleLarge: TextStyle(fontWeight: FontWeight.bold),
    ),
  ),
  child: const MyPage(),
);

📌 D. Copy existing theme

final localTheme = Theme.of(context).copyWith(
  colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
);

📌 E. Optional lookup

final theme = Theme.maybeOf(context);

if (theme != null) {
  debugPrint('Theme available');
}

📌 F. Local scope
   - Theme widget-এর child subtree-তে শুধু local theme apply হয়।
   - Sibling widgets parent ThemeData ব্যবহার করে।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- Theme
- ThemeData
- InheritedTheme
- MaterialApp
- ThemeMode
- ColorScheme
- TextTheme
- IconThemeData
- ThemeExtension
- BuildContext

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Run the example and inspect the local theme.
2. Change ColorScheme seedColor.
3. Change local TextTheme.
4. Read theme using Theme.of(context).
5. Check optional theme using Theme.maybeOf(context).
6. Create a nested Theme widget.
7. Compare Theme() with Theme.merge().
8. Use ThemeData.copyWith() to change one property.
9. Compare local Theme and MaterialApp.theme.
10. Build a small page with its own local theme.

================================================================================
*/
