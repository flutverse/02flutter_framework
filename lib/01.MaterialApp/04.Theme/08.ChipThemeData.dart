// File: 08.ChipThemeData.dart
import 'package:flutter/material.dart';

void main() => runApp(const ChipThemePracticeApp());

class ChipThemePracticeApp extends StatelessWidget {
  const ChipThemePracticeApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          useMaterial3: true,
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
          chipTheme: ChipThemeData(
            backgroundColor: Colors.deepPurple.shade50,
            labelStyle: const TextStyle(color: Colors.deepPurple),
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            shape: const StadiumBorder(),
          ),
        ),
        home: const ChipThemePracticeHome(),
      );
}

class ChipThemePracticeHome extends StatelessWidget {
  const ChipThemePracticeHome({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('08.ChipThemeData Practice')),
        body: Center(
          child: Wrap(
            spacing: 8,
            children: const [
              Chip(label: Text('Themed chip')),
              Chip(label: Text('Filter chip')),
            ],
          ),
        ),
      );
}

/*
================================================================================
🇧🇩 2. লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: ChipThemeData)
================================================================================

📌 উইজেটটির অবস্থান: MaterialApp ➔ Scaffold ➔ Center ➔ Chip ➔ [ 🎯 ChipThemeData ]
1. উদ্দেশ্য: সব Chip-এর background, label style, padding, shape theme করা।
2. প্যারামিটার ম্যাপিং: backgroundColor, labelStyle, padding, shape।
3. প্রধান বৈশিষ্ট্য: ThemeData.chipTheme।
4. Child Relationship: Chip widget-এ apply হয়।
5. State Management: StatelessWidget।
6. গুরুত্বপূর্ণ বিষয়: Chip variants (FilterChip, ActionChip) একই theme inherit করে।

📌 শেখার লক্ষ্য: ChipThemeData আয়ত্ত করা।
================================================================================
*/

/*
================================================================================
🇧🇩 3. CHIPTHEMEDATA – ALL PROPERTIES WITH DEFAULT VALUES
================================================================================

ChipThemeData(
  // 1. backgroundColor
  // Type: Color?
  // Default: null (colorScheme.surfaceContainerHighest)
  backgroundColor: Colors.deepPurple.shade50,

  // 2. labelStyle
  // Type: TextStyle?
  // Default: null
  labelStyle: const TextStyle(color: Colors.deepPurple),

  // 3. padding
  // Type: EdgeInsetsGeometry?
  // Default: null
  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),

  // 4. shape
  // Type: ShapeBorder?
  // Default: null (StadiumBorder)
  shape: const StadiumBorder(),

  // 5. side
  // Type: BorderSide?
  // Default: null
  side: const BorderSide(color: Colors.deepPurple),

  // 6. elevation
  // Type: double?
  // Default: null
  elevation: 2,
);
*/
/*
================================================================================
🇧🇩 4. CHIP – ALL MAIN PROPERTIES WITH DEFAULT VALUES
================================================================================

Chip(
  // 1. label
  // Type: Widget (required)
  // Default: required
  label: const Text('Themed chip'),

  // 2. avatar
  // Type: Widget?
  // Default: null
  avatar: const CircleAvatar(child: Text('A')),

  // 3. onDeleted
  // Type: VoidCallback?
  // Default: null
  onDeleted: () {},

  // 4. deleteIcon
  // Type: Widget?
  // Default: null
  deleteIcon: const Icon(Icons.close),
);
*/
/*
================================================================================
🇧🇩 5. EXTRA LEARNING (ADDITIONAL PRACTICE)
================================================================================

📌 A. FilterChip / ActionChip
   - FilterChip(label: Text('Filter'), selected: true)

📌 B. InputChip
   - InputChip(label: Text('Input'), onDeleted: () {})

📌 G. Important Related Widgets:
   - Chip, FilterChip, ActionChip, InputChip, ChoiceChip

📌 H. Practice Tasks:
   1. Change backgroundColor.
   2. Set labelStyle bold.
   3. Add delete icon.
   4. Use FilterChip selected state.
   5. Add avatar.
   6. Wrap in Wrap.
   7. Test dark theme.

================================================================================
*/
