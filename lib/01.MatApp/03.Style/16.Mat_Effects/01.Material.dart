import 'package:flutter/material.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() {
  runApp(const MaterialPracticeApp());
}

class MaterialPracticeApp extends StatelessWidget {
  const MaterialPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('Material Widget Practice')),
        body: Center(
          child: Material(
            type: MaterialType.card,
            elevation: 6,
            color: Colors.white,
            shadowColor: Colors.black54,
            surfaceTintColor: Colors.deepPurple,
            textStyle: const TextStyle(color: Colors.black87),
            borderRadius: BorderRadius.circular(16),
            borderOnForeground: true,
            clipBehavior: Clip.antiAlias,
            animationDuration: const Duration(milliseconds: 200),
            child: const Padding(
              padding: EdgeInsets.all(28),
              child: Text("Material surface"),
            ),
          ),
        ),
      ),
    );
  }
}

/*
================================================================================
🇧🇩 2. লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: Material)
================================================================================

📌 উইজেটটির অবস্থান (Widget Hierarchy):
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 Material ]

📌 Material-এর মূল কাজ ও ভূমিকা (Purpose & Role):

1. উদ্দেশ্য (Purpose):
   - Material surface, elevation ও ink context তৈরি করা।
   - Material Design surface হিসেবে কাজ করা।
   - Ink splash/ripple context প্রদান করা।

2. প্যারামিটার ম্যাপিং (Parameter Mapping):
   - type: MaterialType - surface type।
   - elevation: double - উচ্চতা/shadow।
   - color: Color - surface রঙ।
   - shadowColor: Color - shadow রঙ।
   - surfaceTintColor: Color - tint।
   - textStyle: TextStyle - default text style।
   - borderRadius: BorderRadius - কোণা গোল।
   - borderOnForeground: bool - border paint order।
   - clipBehavior: Clip - clipping।
   - animationDuration: Duration - elevation animation।
   - child: Widget - child widget।

3. প্রধান বৈশিষ্ট্য (Key Features):
   - Material Surface
   - Elevation & Shadow
   - Ink Context
   - Border Radius & Clipping

4. Child Relationship:
   - Material একটি SingleChildRenderObjectWidget।
   - child প্রদান করা যায়।

5. State Management:
   - Material একটি StatefulWidget।
   - elevation animation পরিচালনা করে।

6. গুরুত্বপূর্ণ বিষয়:
   - MaterialType.card, canvas, button ইত্যাদি।
   - InkWell/InkResponse-এর parent Material হতে হয়।

📌 শেখার লক্ষ্য (Learning Objectives):
   - Material surface বোঝা।
   - Elevation ও shadow নিয়ন্ত্রণ।
   - Ink context তৈরি করা।

================================================================================
🇧🇩 3. MATERIAL – ALL PROPERTIES WITH DEFAULT VALUES
================================================================================

Material(
  // 1. type
  // Type: MaterialType
  // Default: MaterialType.canvas
  type: MaterialType.canvas,

  // 2. elevation
  // Type: double
  // Default: 0.0
  elevation: 0.0,

  // 3. color
  // Type: Color?
  // Default: null (Theme surface color)
  color: null,

  // 4. shadowColor
  // Type: Color?
  // Default: null
  shadowColor: null,

  // 5. surfaceTintColor
  // Type: Color?
  // Default: null
  surfaceTintColor: null,

  // 6. textStyle
  // Type: TextStyle?
  // Default: null
  textStyle: null,

  // 7. borderRadius
  // Type: BorderRadius?
  // Default: null
  borderRadius: null,

  // 8. shape
  // Type: ShapeBorder?
  // Default: null
  shape: null,

  // 9. borderOnForeground
  // Type: bool
  // Default: true
  borderOnForeground: true,

  // 10. clipBehavior
  // Type: Clip
  // Default: Clip.none
  clipBehavior: Clip.none,

  // 11. animationDuration
  // Type: Duration
  // Default: kThemeChangeDuration
  animationDuration: kThemeChangeDuration,

  // 12. child
  // Type: Widget?
  // Default: null
  child: null,
);

================================================================================
🇧🇩 4. EXTRA LEARNING (ADDITIONAL PRACTICE)
================================================================================

📌 A. Basic Material
const Material(child: Text("Hello"));

📌 B. Material Card
Material(type: MaterialType.card, elevation: 4, child: Text("Card"));

📌 C. Material with Ink
Material(child: InkWell(onTap: () {}, child: Text("Tap")));

📌 D. Important Related Widgets:
   - Material
   - Ink
   - InkWell
   - InkResponse

📌 E. Practice Tasks:
   1. Create a Material card with elevation.
   2. Apply borderRadius and clipBehavior.
   3. Nest InkWell inside Material.
   4. Change surfaceTintColor.

================================================================================
*/

/*
================================================================================
🇧🇩 5. EXTRA LEARNING (ADDITIONAL PRACTICE)
================================================================================

📌 A. Basic Material
   - Section 1-এর example রান করে clipping boundary পর্যবেক্ষণ করুন।

📌 B. Clip behavior comparison
   - Clip.none, Clip.hardEdge এবং Clip.antiAlias তুলনা করুন।
   - জটিল painting থাকলে Clip.antiAliasWithSaveLayer-এর প্রভাব দেখুন।

📌 C. Custom geometry
   - CustomClipper<Path> দিয়ে circle, rounded shape অথবা custom path তৈরি করুন।
   - Widget-এর size বদলালে clip geometry ঠিক থাকে কি না যাচাই করুন।

📌 D. Performance
   - অপ্রয়োজনীয় clipping এড়িয়ে চলুন।
   - বড় subtree-তে saveLayer-এর সম্ভাব্য performance cost বিবেচনা করুন।

📌 G. Important Related APIs:
   - Clip, CustomClipper, ClipPath, ClipRect, ClipRRect, ClipOval, Path, Canvas

📌 H. Practice Tasks:
   1. চার ধরনের Clip behavior পরীক্ষা করুন।
   2. Child-এর আকার parent-এর বাইরে নিয়ে clipping পর্যবেক্ষণ করুন।
   3. CustomClipper দিয়ে বৃত্তাকার clip তৈরি করুন।
   4. Responsive size-এ clipping geometry ঠিক রাখুন।
   5. ClipRect ও ClipRRect-এর পার্থক্য লিখুন।
   6. Anti-aliasing-এর visual difference তুলনা করুন।
   7. Card/avatar design-এ clipping ব্যবহার করুন।
*/
