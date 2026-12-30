// File: 07.CardTheme.dart
import 'package:flutter/material.dart';

void main() => runApp(const CardThemePracticeApp());

class CardThemePracticeApp extends StatelessWidget {
  const CardThemePracticeApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          useMaterial3: true,
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
          cardTheme: CardThemeData(
            color: Colors.white,
            elevation: 6,
            margin: const EdgeInsets.all(12),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          ),
        ),
        home: const CardThemePracticeHome(),
      );
}

class CardThemePracticeHome extends StatelessWidget {
  const CardThemePracticeHome({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('07.CardTheme Practice')),
        body: Center(
          child: Card(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: const [
                  Text('Card theme'),
                  SizedBox(height: 8),
                  Text('Elevation & margin themed'),
                ],
              ),
            ),
          ),
        ),
      );
}

/*
================================================================================
🇧🇩 2. লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: CardThemeData)
================================================================================

📌 উইজেটটির অবস্থান:
   MaterialApp ➔ Scaffold ➔ Center ➔ Card ➔ [ 🎯 CardThemeData ]

1. উদ্দেশ্য: Card-এর surface, elevation, margin, shape globally configure করা।
2. প্যারামিটার ম্যাপিং: color, elevation, margin, shape।
3. প্রধান বৈশিষ্ট্য: ThemeData.cardTheme এর মাধ্যমে সব Card consistent।
4. Child Relationship: Card widget-এ apply হয়।
5. State Management: StatelessWidget।
6. গুরুত্বপূর্ণ বিষয়: Material 3-এ cardTheme CardThemeData ব্যবহার হয়।

📌 শেখার লক্ষ্য: CardThemeData আয়ত্ত করা।
================================================================================
*/

/*
================================================================================
🇧🇩 3. CARDTHEMEDATA – ALL PROPERTIES WITH DEFAULT VALUES
================================================================================

CardThemeData(
  // 1. color
  // Type: Color?
  // Default: null (colorScheme.surface)
  color: Colors.white,

  // 2. elevation
  // Type: double?
  // Default: null (1 in M3)
  elevation: 6,

  // 3. margin
  // Type: EdgeInsetsGeometry?
  // Default: null (EdgeInsets.all(4))
  margin: const EdgeInsets.all(12),

  // 4. shape
  // Type: ShapeBorder?
  // Default: null (RoundedRectangleBorder radius 12)
  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),

  // 5. clipBehavior
  // Type: Clip?
  // Default: null
  clipBehavior: Clip.antiAlias,
);
*/
/*
================================================================================
🇧🇩 4. CARD – ALL MAIN PROPERTIES WITH DEFAULT VALUES
================================================================================

Card(
  // 1. color
  // Type: Color?
  // Default: null (theme cardTheme.color)
  color: Colors.white,

  // 2. elevation
  // Type: double?
  // Default: null (theme value)
  elevation: 6,

  // 3. margin
  // Type: EdgeInsetsGeometry?
  // Default: null (theme value)
  margin: const EdgeInsets.all(12),

  // 4. shape
  // Type: ShapeBorder?
  // Default: null (theme value)
  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),

  // 5. child
  // Type: Widget?
  // Default: null
  child: const Padding(padding: EdgeInsets.all(24), child: Text('Card')),
);
*/
/*
================================================================================
🇧🇩 5. EXTRA LEARNING (ADDITIONAL PRACTICE)
================================================================================

📌 A. Apply via ThemeData
   - ThemeData(cardTheme: CardThemeData(...))

📌 B. Use Card with ListTile
   - Card(child: ListTile(...))

📌 G. Important Related Widgets:
   - Card, ListTile, Theme, ThemeData

📌 H. Practice Tasks:
   1. Change elevation to 0.
   2. Set margin to zero.
   3. Use custom shape.
   4. Combine with ColorScheme.
   5. Wrap in ListView.
   6. Test dark theme.
   7. Add clipBehavior.

================================================================================
*/
