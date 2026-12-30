// File: 09.DividerThemeData.dart
import 'package:flutter/material.dart';

void main() => runApp(const DividerThemePracticeApp());

class DividerThemePracticeApp extends StatelessWidget {
  const DividerThemePracticeApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          useMaterial3: true,
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
          dividerTheme: const DividerThemeData(
            color: Colors.deepPurple,
            thickness: 2,
            space: 24,
            indent: 16,
            endIndent: 16,
          ),
        ),
        home: const DividerThemePracticeHome(),
      );
}

class DividerThemePracticeHome extends StatelessWidget {
  const DividerThemePracticeHome({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('09.DividerThemeData Practice')),
        body: const Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Divider(),
            Text('Divider themed'),
            Divider(),
          ],
        ),
      );
}

/*
================================================================================
🇧🇩 2. লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: DividerThemeData)
================================================================================

📌 উইজেটটির অবস্থান: MaterialApp ➔ Scaffold ➔ Column ➔ Divider ➔ [ 🎯 DividerThemeData ]
1. উদ্দেশ্য: Divider-এর color, thickness, spacing theme করা।
2. প্যারামিটার ম্যাপিং: color, thickness, space, indent, endIndent।
3. প্রধান বৈশিষ্ট্য: ThemeData.dividerTheme।
4. Child Relationship: Divider widget-এ apply হয়।
5. State Management: StatelessWidget।
6. গুরুত্বপূর্ণ বিষয়: vertical divider-ও একই theme inherit করে।

📌 শেখার লক্ষ্য: DividerThemeData আয়ত্ত করা।
================================================================================
*/

/*
================================================================================
🇧🇩 3. DIVIDERTHEMEDATA – ALL PROPERTIES WITH DEFAULT VALUES
================================================================================

DividerThemeData(
  // 1. color
  // Type: Color?
  // Default: null (colorScheme.outline)
  color: Colors.deepPurple,

  // 2. thickness
  // Type: double?
  // Default: null (1)
  thickness: 2,

  // 3. space
  // Type: double?
  // Default: null (16)
  space: 24,

  // 4. indent
  // Type: double?
  // Default: null
  indent: 16,

  // 5. endIndent
  // Type: double?
  // Default: null
  endIndent: 16,
);
*/
/*
================================================================================
🇧🇩 4. DIVIDER – ALL MAIN PROPERTIES WITH DEFAULT VALUES
================================================================================

Divider(
  // 1. color
  // Type: Color?
  // Default: null (theme dividerTheme.color)
  color: Colors.deepPurple,

  // 2. thickness
  // Type: double?
  // Default: null (theme dividerTheme.thickness)
  thickness: 2,

  // 3. height
  // Type: double?
  // Default: null (theme dividerTheme.space)
  height: 24,

  // 4. indent
  // Type: double?
  // Default: null (theme dividerTheme.indent)
  indent: 16,

  // 5. endIndent
  // Type: double?
  // Default: null (theme dividerTheme.endIndent)
  endIndent: 16,
);
*/
/*
================================================================================
🇧🇩 5. EXTRA LEARNING (ADDITIONAL PRACTICE)
================================================================================

📌 A. VerticalDivider
   - VerticalDivider(thickness: 2)

📌 B. Divider in ListView
   - ListView.separated(itemBuilder: ..., separatorBuilder: (_, __) => Divider())

📌 G. Important Related Widgets:
   - Divider, VerticalDivider, ListView, ThemeData

📌 H. Practice Tasks:
   1. Change thickness to 1.
   2. Set color to transparent.
   3. Use VerticalDivider.
   4. Add in ListView.
   5. Test indent/endIndent.
   6. Combine with ColorScheme.
   7. Use in Card layout.

================================================================================
*/
