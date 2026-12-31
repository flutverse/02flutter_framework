import 'package:material_ui/material_ui.dart';

void main() => runApp(const TextThemePracticeApp());

class TextThemePracticeApp extends StatelessWidget {
  const TextThemePracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.teal,
        textTheme: const TextTheme(
          displaySmall: TextStyle(fontWeight: FontWeight.bold),
          headlineMedium: TextStyle(fontWeight: FontWeight.w600),
          titleLarge: TextStyle(color: Colors.teal),
          bodyLarge: TextStyle(fontSize: 18),
          labelLarge: TextStyle(letterSpacing: 0.5),
        ),
      ),
      home: Scaffold(
        appBar: AppBar(title: const Text('TextTheme Practice')),
        body: Builder(
          builder: (context) {
            final textTheme = Theme.of(context).textTheme;

            return ListView(
              padding: const EdgeInsets.all(20),
              children: [
                Text('Display Small', style: textTheme.displaySmall),
                Text('Headline Medium', style: textTheme.headlineMedium),
                Text('Title Large', style: textTheme.titleLarge),
                Text('Body Large', style: textTheme.bodyLarge),
                Text('Label Large', style: textTheme.labelLarge),
              ],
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

1. ThemeData.textTheme-এ TextTheme object assign করা হয়েছে।
2. TextTheme-এর প্রতিটি named parameter একটি TextStyle? গ্রহণ করে।
3. displaySmall/headlineMedium/titleLarge/bodyLarge/labelLarge হলো typography roles।
4. Theme.of(context).textTheme দিয়ে nearest theme-এর typography access করা হয়।
5. Text widget-এর style parameter-এ selected TextStyle দেওয়া হয়।
6. ThemeData-এর default typography বাকি unspecified roles-এর fallback দেয়।

================================================================================
🇧🇩 3. LEARNING TOPIC – TEXTTHEME
================================================================================

📌 TextTheme কী?
   - Material typography roles-এর collection।
   - প্রতিটি role একটি TextStyle? ধারণ করে।
   - ThemeData.textTheme-এর মাধ্যমে app/subtree-তে shared typography provide করে।

📌 Material 3 typography groups:

1. Display:
   - displayLarge
   - displayMedium
   - displaySmall

2. Headline:
   - headlineLarge
   - headlineMedium
   - headlineSmall

3. Title:
   - titleLarge
   - titleMedium
   - titleSmall

4. Body:
   - bodyLarge
   - bodyMedium
   - bodySmall

5. Label:
   - labelLarge
   - labelMedium
   - labelSmall

📌 Important:
   1. TextTheme Widget নয়; এটি immutable configuration object।
   2. TextTheme constructor-এর সব styles optional এবং default null।
   3. ThemeData/Typography থেকে default styles পাওয়া যায়।
   4. TextTheme role names semantic; font size hardcode করে role name infer করো না।
   5. Custom TextStyle দিয়ে selected role override করা যায়।
   6. TextTheme.copyWith() নতুন object তৈরি করে।
   7. TextTheme.merge() non-null fields merge করে।
   8. TextTheme.apply() একাধিক style-এ common font/color adjustments করে।
   9. TextTheme.lerp() animated theme transition-এর জন্য interpolation করে।
   10. Legacy headline1/bodyText1/subtitle1 style names ব্যবহার না করে Material 3 names ব্যবহার করো।

📌 শেখার লক্ষ্য:
   - পাঁচ typography groups বোঝা।
   - TextTheme constructor ও properties ব্যবহার করা।
   - copyWith/merge/apply/lerp বোঝা।
   - ThemeData-এর সঙ্গে TextTheme integrate করা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – TEXTTHEME
================================================================================

📌 Constructor:

TextTheme({
  TextStyle? displayLarge,
  TextStyle? displayMedium,
  TextStyle? displaySmall,
  TextStyle? headlineLarge,
  TextStyle? headlineMedium,
  TextStyle? headlineSmall,
  TextStyle? titleLarge,
  TextStyle? titleMedium,
  TextStyle? titleSmall,
  TextStyle? bodyLarge,
  TextStyle? bodyMedium,
  TextStyle? bodySmall,
  TextStyle? labelLarge,
  TextStyle? labelMedium,
  TextStyle? labelSmall,
})

📌 Constructor behavior:
   - সব parameters optional।
   - Default প্রতিটি role null।
   - ThemeData-এর typography default style দিতে পারে।

================================================================================
🇧🇩 4.1 TEXTTHEME – ALL STYLE PROPERTIES
================================================================================

📌 Display:
1. displayLarge → TextStyle?
2. displayMedium → TextStyle?
3. displaySmall → TextStyle?

📌 Headline:
4. headlineLarge → TextStyle?
5. headlineMedium → TextStyle?
6. headlineSmall → TextStyle?

📌 Title:
7. titleLarge → TextStyle?
8. titleMedium → TextStyle?
9. titleSmall → TextStyle?

📌 Body:
10. bodyLarge → TextStyle?
11. bodyMedium → TextStyle?
12. bodySmall → TextStyle?

📌 Label:
13. labelLarge → TextStyle?
14. labelMedium → TextStyle?
15. labelSmall → TextStyle?

================================================================================
🇧🇩 4.2 TEXTTHEME – IMPORTANT METHODS
================================================================================

1. copyWith({...}) → TextTheme
   - Selected TextStyle roles replace করে নতুন TextTheme তৈরি করে।

2. merge(TextTheme? other) → TextTheme
   - অন্য TextTheme-এর non-null styles merge করে।

3. apply({
     String? fontFamily,
     List<String>? fontFamilyFallback,
     String? package,
     double fontSizeFactor = 1.0,
     double fontSizeDelta = 0.0,
     Color? displayColor,
     Color? bodyColor,
     ...
   }) → TextTheme
   - Multiple TextStyle roles-এ common style changes apply করে।

4. TextTheme.lerp(TextTheme? a, TextTheme? b, double t) → TextTheme?
   - দুই TextTheme-এর মধ্যে interpolation করে।

5. debugFillProperties(DiagnosticPropertiesBuilder properties) → void
   - Diagnostic information যোগ করে।

6. toString() → String
   - TextTheme description ফেরত দেয়।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. TextStyle
   - প্রতিটি TextTheme role-এর style object।

2. ThemeData
   - App-wide textTheme রাখে।

3. Theme
   - Theme.of(context).textTheme access দেয়।

4. Typography
   - Material typography defaults provide করে।

5. Text
   - TextTheme role render করে।

6. DefaultTextStyle
   - Descendant Text-এর inherited default style।

7. MediaQuery.textScalerOf
   - User text scaling factor access করে।

8. ThemeExtension
   - Custom typography token যোগ করতে পারে।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Read a role

final TextStyle? style = Theme.of(context).textTheme.titleLarge;

📌 B. Override one role

final customTextTheme = Theme.of(context).textTheme.copyWith(
  titleLarge: const TextStyle(
    fontSize: 22,
    fontWeight: FontWeight.bold,
  ),
);

📌 C. Apply common font family

final customTextTheme = Theme.of(context).textTheme.apply(
  fontFamily: 'Roboto',
);

📌 D. Merge themes

final merged = baseTextTheme.merge(
  const TextTheme(
    bodyLarge: TextStyle(fontSize: 18),
  ),
);

📌 E. Typography groups
   - Display: large promotional/hero text।
   - Headline: section heading।
   - Title: card/dialog/list title।
   - Body: paragraph content।
   - Label: buttons, chips and compact UI labels।

📌 F. Accessibility
   - TextTheme styles-এ fixed line height/size ব্যবহার করার আগে text scaling পরীক্ষা করো।
   - Readability ও contrast নিশ্চিত করো।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- TextTheme
- TextStyle
- ThemeData
- Theme
- Typography
- Text
- DefaultTextStyle
- MediaQuery
- TextScaler
- ThemeExtension

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Run the example and inspect each typography role.
2. Add styles for all 15 roles.
3. Change one role using copyWith().
4. Merge two TextTheme objects.
5. Apply a common font family.
6. Compare display, headline and title roles.
7. Use TextTheme inside a local Theme widget.
8. Compare ThemeData default styles with custom styles.
9. Test long text with text scaling enabled.
10. Explain why TextTheme is a configuration object, not a Widget.

================================================================================
*/
