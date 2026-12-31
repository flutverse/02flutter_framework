import 'package:flutter/material.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const TextThemePracticeApp());

class TextThemePracticeApp extends StatelessWidget {
  const TextThemePracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        textTheme: const TextTheme(
          headlineMedium: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: Colors.deepPurple,
          ),
          titleLarge: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w600,
          ),
          bodyLarge: TextStyle(fontSize: 18),
          labelLarge: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      home: Builder(
        builder: (context) {
          final textTheme = Theme.of(context).textTheme;

          return Scaffold(
            appBar: AppBar(title: const Text('TextTheme Practice')),
            body: Center(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text('Headline', style: textTheme.headlineMedium),
                    const SizedBox(height: 12),
                    Text('Title', style: textTheme.titleLarge),
                    const SizedBox(height: 12),
                    Text('Body text', style: textTheme.bodyLarge),
                    const SizedBox(height: 12),
                    Text('LABEL', style: textTheme.labelLarge),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

/*
================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================

1. TextTheme হলো typography styles-এর immutable collection।
2. ThemeData.textTheme-এ app-wide text styles configure করা হয়েছে।
3. Theme.of(context).textTheme nearest theme-এর TextTheme access করে।
4. headlineMedium, titleLarge, bodyLarge ও labelLarge আলাদা typography role।
5. Text(style: ...) সংশ্লিষ্ট TextStyle apply করে।
6. TextTheme নিজে Widget নয়; ThemeData/Theme-এর configuration।

================================================================================
🇧🇩 3. LEARNING TOPIC – TEXTTHEME
================================================================================

📌 TextTheme কী?
   - Material typography system-এর named TextStyle collection।
   - Display, headline, title, body ও label roles-এ text style group করে।
   - ThemeData.textTheme-এর মাধ্যমে Material widgets-এ ব্যবহৃত হয়।

📌 Typography categories:
   1. Display: বড় expressive text।
   2. Headline: page/section heading।
   3. Title: card/dialog/list title।
   4. Body: paragraph/content।
   5. Label: button/tab/chip ছোট label।

📌 Important:
   1. TextTheme Widget নয়; immutable configuration class।
   2. Constructor-এর প্রতিটি style optional এবং default null।
   3. ThemeData.textTheme default Material typography supply করে।
   4. TextTheme.copyWith() selected style update করে।
   5. TextTheme.apply() common font/color/size changes apply করে।
   6. TextTheme.merge() অন্য TextTheme-এর non-null styles merge করে।
   7. TextStyle-এর fontSize logical pixels-এ।
   8. Material 3 typography-তে 15টি named styles রয়েছে।

📌 শেখার লক্ষ্য:
   - পাঁচটি typography category বোঝা।
   - 15টি named TextStyle access করা।
   - ThemeData.textTheme configure করা।
   - copyWith/apply/merge ব্যবহার করা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – TEXTTHEME
================================================================================

📌 Constructor:

const TextTheme({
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

📌 সব parameter optional; default null।

1. displayLarge/displayMedium/displaySmall
   - Display typography styles।

2. headlineLarge/headlineMedium/headlineSmall
   - Heading typography styles।

3. titleLarge/titleMedium/titleSmall
   - Title typography styles।

4. bodyLarge/bodyMedium/bodySmall
   - Body content typography styles।

5. labelLarge/labelMedium/labelSmall
   - Compact label typography styles।

================================================================================
🇧🇩 4.1 TEXTTHEME – ALL 15 PROPERTIES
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

📌 Material 3 default font sizes (logical pixels):
   - display: 57 / 45 / 36
   - headline: 32 / 28 / 24
   - title: 22 / 16 / 14
   - body: 16 / 14 / 12
   - label: 14 / 12 / 11

📌 এগুলো default Material 3 typography sizes; ThemeData/SDK/theme overrides এগুলো পরিবর্তন করতে পারে।

================================================================================
🇧🇩 4.2 TEXTTHEME – IMPORTANT METHODS
================================================================================

1. copyWith({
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
   }) → TextTheme
   - Selected styles override করে নতুন TextTheme তৈরি করে।

2. apply({
     String? fontFamily,
     List<String>? fontFamilyFallback,
     String? package,
     double fontSizeFactor = 1.0,
     double fontSizeDelta = 0.0,
     Color? displayColor,
     Color? bodyColor,
     TextDecoration? decoration,
     Color? decorationColor,
     TextDecorationStyle? decorationStyle,
   }) → TextTheme
   - Multiple text styles-এ common formatting apply করে।

3. merge(TextTheme? other) → TextTheme
   - Other TextTheme-এর non-null styles merge করে।

4. TextTheme.lerp(TextTheme? a, TextTheme? b, double t) → TextTheme?
   - দুইটি TextTheme-এর মধ্যে interpolation করে।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. ThemeData
   - textTheme ও primaryTextTheme ধারণ করে।

2. Theme
   - Theme.of(context) দিয়ে TextTheme access করা যায়।

3. TextStyle
   - Individual text formatting configuration।

4. DefaultTextStyle
   - Descendant Text widgets-এর inherited default style।

5. Typography
   - Platform/Material typography defaults তৈরি করে।

6. Material 3 Typography
   - Display/headline/title/body/label roles define করে।

7. MediaQuery
   - TextScaler ও accessibility text scaling information দেয়।

8. Text
   - TextTheme-এর TextStyle apply করে।

9. RichText
   - InlineSpan tree দিয়ে rich text render করে।

10. TextScaler
    - Accessibility text scaling behavior।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Read a text style

final textTheme = Theme.of(context).textTheme;
final headingStyle = textTheme.headlineMedium;

📌 B. Copy one style

final updated = Theme.of(context).textTheme.copyWith(
  headlineMedium: const TextStyle(
    fontSize: 30,
    fontWeight: FontWeight.bold,
  ),
);

📌 C. Apply common font family

final updated = Theme.of(context).textTheme.apply(
  fontFamily: 'Roboto',
);

📌 D. Merge two TextThemes

final merged = baseTextTheme.merge(
  const TextTheme(
    titleLarge: TextStyle(fontWeight: FontWeight.bold),
  ),
);

📌 E. DefaultTextStyle
   - TextTheme app-wide semantic styles দেয়।
   - DefaultTextStyle nearest subtree-এর generic default text style দেয়।

📌 F. Text scaling
   - MediaQuery.textScaler ও TextScaler ব্যবহার করে accessibility scaling পরীক্ষা করো।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- TextTheme
- TextStyle
- ThemeData
- Theme
- Typography
- DefaultTextStyle
- Text
- RichText
- TextScaler
- MediaQuery
- BuildContext

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Run the example and inspect each typography role.
2. Configure all 15 TextTheme properties.
3. Change headline/title/body/label styles independently.
4. Use TextTheme.copyWith().
5. Use TextTheme.apply() to change fontFamily.
6. Merge two TextTheme objects.
7. Compare TextTheme with DefaultTextStyle.
8. Test accessibility text scaling.
9. Build a page with consistent headings/body/labels.
10. Create a reusable typography theme for an application.

================================================================================
*/
