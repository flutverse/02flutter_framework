// File: 10.InputDecorTheme.dart
import 'package:flutter/material.dart';

void main() => runApp(const InputDecorThemePracticeApp());

class InputDecorThemePracticeApp extends StatelessWidget {
  const InputDecorThemePracticeApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          useMaterial3: true,
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
          inputDecorationTheme: const InputDecorationThemeData(
            border: OutlineInputBorder(),
            filled: true,
            fillColor: Color(0xFFF3EEFF),
            labelStyle: TextStyle(color: Colors.deepPurple),
            hintStyle: TextStyle(color: Colors.grey),
          ),
        ),
        home: const InputDecorThemePracticeHome(),
      );
}

class InputDecorThemePracticeHome extends StatelessWidget {
  const InputDecorThemePracticeHome({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('10.InputDecorTheme Practice')),
        body: Center(
          child: SizedBox(
            width: 260,
            child: TextField(
              decoration: InputDecoration(labelText: 'Name'),
            ),
          ),
        ),
      );
}

/*
================================================================================
🇧🇩 2. লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: InputDecorationThemeData)
================================================================================

📌 উইজেটটির অবস্থান: MaterialApp ➔ Scaffold ➔ Center ➔ TextField ➔ [ 🎯 InputDecorationThemeData ]
1. উদ্দেশ্য: TextField-এর border, fill, label, hint decoration theme করা।
2. প্যারামিটার ম্যাপিং: border, filled, fillColor, labelStyle, hintStyle।
3. প্রধান বৈশিষ্ট্য: ThemeData.inputDecorationTheme।
4. Child Relationship: TextField/InputDecoration-এ apply হয়।
5. State Management: StatelessWidget।
6. গুরুত্বপূর্ণ বিষয়: InputDecorationThemeData (M3) নাম ব্যবহার হয়।

📌 শেখার লক্ষ্য: InputDecorationThemeData আয়ত্ত করা।
================================================================================
*/

/*
================================================================================
🇧🇩 3. INPUTDECORATIONTHEMEDATA – ALL PROPERTIES WITH DEFAULT VALUES
================================================================================

InputDecorationThemeData(
  // 1. border
  // Type: InputBorder?
  // Default: null (OutlineInputBorder none)
  border: const OutlineInputBorder(),

  // 2. filled
  // Type: bool?
  // Default: null (false)
  filled: true,

  // 3. fillColor
  // Type: Color?
  // Default: null
  fillColor: const Color(0xFFF3EEFF),

  // 4. labelStyle
  // Type: TextStyle?
  // Default: null
  labelStyle: const TextStyle(color: Colors.deepPurple),

  // 5. hintStyle
  // Type: TextStyle?
  // Default: null
  hintStyle: const TextStyle(color: Colors.grey),

  // 6. errorBorder
  // Type: InputBorder?
  // Default: null
  errorBorder: const OutlineInputBorder(borderSide: BorderSide(color: Colors.red)),

  // 7. focusedBorder
  // Type: InputBorder?
  // Default: null
  focusedBorder: const OutlineInputBorder(borderSide: BorderSide(color: Colors.deepPurple)),
);
*/
/*
================================================================================
🇧🇩 4. INPUTDECORATION – ALL MAIN PROPERTIES WITH DEFAULT VALUES
================================================================================

InputDecoration(
  // 1. labelText
  // Type: String?
  // Default: null
  labelText: 'Name',

  // 2. hintText
  // Type: String?
  // Default: null
  hintText: 'Enter your name',

  // 3. border
  // Type: InputBorder?
  // Default: null (theme inputDecorationTheme.border)
  border: const OutlineInputBorder(),

  // 4. filled
  // Type: bool?
  // Default: null (theme value)
  filled: true,

  // 5. fillColor
  // Type: Color?
  // Default: null (theme value)
  fillColor: const Color(0xFFF3EEFF),

  // 6. prefixIcon
  // Type: Widget?
  // Default: null
  prefixIcon: const Icon(Icons.person),

  // 7. suffixIcon
  // Type: Widget?
  // Default: null
  suffixIcon: const Icon(Icons.clear),
);
*/
/*
================================================================================
🇧🇩 5. EXTRA LEARNING (ADDITIONAL PRACTICE)
================================================================================

📌 A. InputDecoration with helper/error
   - InputDecoration(helperText: 'Helper', errorText: 'Error')

📌 B. InputDecorationTheme via ThemeData
   - ThemeData(inputDecorationTheme: const InputDecorationThemeData(...))

📌 G. Important Related Widgets:
   - TextField, TextFormField, InputDecoration, Theme, ThemeData

📌 H. Practice Tasks:
   1. Change border to UnderlineInputBorder.
   2. Set filled false.
   3. Add prefixIcon.
   4. Add errorText.
   5. Combine with ColorScheme.
   6. Test focusedBorder.
   7. Use in Form.

================================================================================
*/
