import 'package:material_ui/material_ui.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const BorderSidePracticeApp());

class BorderSidePracticeApp extends StatelessWidget {
  const BorderSidePracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('BorderSide Practice')),
        body: Center(
          child: Container(
            width: 240,
            height: 140,
            decoration: BoxDecoration(
              color: Colors.teal.shade50,
              border: const Border(
                top: BorderSide(
                  color: Colors.teal,
                  width: 4,
                  strokeAlign: BorderSide.strokeAlignInside,
                ),
                bottom: BorderSide(
                  color: Colors.teal,
                  width: 6,
                  strokeAlign: BorderSide.strokeAlignOutside,
                ),
                left: BorderSide(
                  color: Colors.teal,
                  width: 3,
                ),
                right: BorderSide.none,
              ),
            ),
            child: const Center(child: Text('BorderSide')),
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

1. BorderSide একটি individual border edge-এর configuration object।
2. color edge-এর color নির্ধারণ করে।
3. width logical pixel-এ border thickness নির্ধারণ করে।
4. strokeAlign border path-এর তুলনায় stroke কোথায় paint হবে তা নির্ধারণ করে।
5. Border.top/right/bottom/left-এ আলাদা BorderSide দেওয়া হয়েছে।
6. BorderSide.none right edge paint বন্ধ করেছে।

================================================================================
🇧🇩 3. LEARNING TOPIC – BORDERSIDE
================================================================================

📌 BorderSide কী?
   - Box border-এর একটি side-এর color, width, style ও stroke alignment describe করে।
   - এটি Widget নয়; Border, BorderDirectional, TableBorder ও বিভিন্ন ShapeBorder-এর
     configuration-এ ব্যবহৃত হয়।

📌 BorderStyle:
   1. BorderStyle.solid – border আঁকে।
   2. BorderStyle.none – border আঁকে না।

📌 Important width behavior:
   - width > 0: নির্দিষ্ট logical pixel width-এ border।
   - width == 0: hairline border; সাধারণত এক physical pixel।
   - style: BorderStyle.none: border সম্পূর্ণ বাদ দেয়।

📌 Stroke alignment:
   - Inside: border পুরোটা shape-এর ভিতরে।
   - Center: border path-এর দুই পাশে অর্ধেক করে।
   - Outside: border পুরোটা shape-এর বাইরে।

📌 শেখার লক্ষ্য:
   - BorderSide constructor ও properties বোঝা।
   - Hairline ও BorderStyle.none-এর পার্থক্য বোঝা।
   - strokeAlign-এর তিনটি standard value ব্যবহার করা।
   - copyWith(), scale() ও lerp() ব্যবহার করা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – BORDERSIDE
================================================================================

📌 Constructor:

const BorderSide({
  Color color = const Color(0xFF000000),
  double width = 1.0,
  BorderStyle style = BorderStyle.solid,
  double strokeAlign = BorderSide.strokeAlignInside,
})

1. color → Color
   - Default opaque black।
   - Border-এর color।

2. width → double
   - Default 1.0 logical pixel।
   - Must be non-negative।
   - 0.0 হলে hairline border।

3. style → BorderStyle
   - Default BorderStyle.solid।
   - solid অথবা none।

4. strokeAlign → double
   - Default BorderSide.strokeAlignInside।
   - Border path-এর তুলনায় stroke position নির্ধারণ করে।

================================================================================
🇧🇩 4.1 BORDERSIDE – PROPERTIES
================================================================================

1. color → Color
   - Border side color।

2. width → double
   - Border side width in logical pixels।

3. style → BorderStyle
   - solid অথবা none।

4. strokeAlign → double
   - Stroke alignment value।

5. strokeInset → double
   - Border width-এর যে অংশ border path-এর ভিতরে থাকে।

6. strokeOutset → double
   - Border width-এর যে অংশ border path-এর বাইরে থাকে।

7. strokeOffset → double
   - Stroke alignment অনুযায়ী border offset।

================================================================================
🇧🇩 4.2 BORDERSIDE – CONSTANTS
================================================================================

1. BorderSide.none
   - Zero-width black side with style: BorderStyle.none; এটি paint হয় না।
   - এটি width: 0.0 + BorderStyle.solid hairline-এর সমান নয়।

2. BorderSide.strokeAlignInside
   - Value: -1.0।
   - Stroke পুরোটা shape-এর ভিতরে paint হয়।

3. BorderSide.strokeAlignCenter
   - Value: 0.0।
   - Stroke-এর অর্ধেক ভিতরে ও অর্ধেক বাইরে paint হয়।

4. BorderSide.strokeAlignOutside
   - Value: 1.0।
   - Stroke পুরোটা shape-এর বাইরে paint হয়।

================================================================================
🇧🇩 4.3 BORDERSIDE – METHODS
================================================================================

1. copyWith({
     Color? color,
     double? width,
     BorderStyle? style,
     double? strokeAlign,
   }) → BorderSide
   - Existing side-এর selected properties replace করে নতুন BorderSide তৈরি করে।

2. scale(double t) → BorderSide
   - Border width-কে t factor দিয়ে scale করে।
   - Negative factor zero হিসেবে treat হয়।

3. toPaint() → Paint
   - Border style অনুযায়ী Canvas painting-এর Paint object তৈরি করে।
   - strokeAlign এই Paint object-এ encode হয় না; painter-কে আলাদাভাবে handle করতে হয়।

4. BorderSide.canMerge(BorderSide a, BorderSide b) → bool
   - দুইটি BorderSide merge করা সম্ভব কি না পরীক্ষা করে।

5. BorderSide.merge(BorderSide a, BorderSide b) → BorderSide
   - Compatible দুইটি side merge করে।
   - আগে canMerge() দিয়ে compatibility পরীক্ষা করা উচিত।

6. BorderSide.lerp(BorderSide a, BorderSide b, double t) → BorderSide
   - দুইটি BorderSide-এর মধ্যে interpolation করে।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. Border
   - চারটি BorderSide একত্রে box border তৈরি করে।

2. BorderDirectional
   - TextDirection-aware start/end border তৈরি করে।

3. BorderStyle
   - solid ও none enum values।

4. BoxBorder
   - Box border-এর abstract base class।

5. TableBorder
   - Table-এর outer/inner edges configure করে।

6. ShapeBorder
   - Shape outline ও border configuration-এর base class।

7. BoxDecoration
   - Border-কে box decoration-এর সঙ্গে ব্যবহার করে।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Basic border side

const BorderSide(
  color: Colors.teal,
  width: 2,
);

📌 B. No border

BorderSide.none

📌 C. Hairline border

const BorderSide(
  color: Colors.teal,
  width: 0,
);

📌 D. Outside stroke

const BorderSide(
  color: Colors.teal,
  width: 4,
  strokeAlign: BorderSide.strokeAlignOutside,
);

📌 E. Copy with

final thickerSide = const BorderSide(
  color: Colors.teal,
  width: 1,
).copyWith(width: 4);

📌 F. Scale

final scaledSide = const BorderSide(
  color: Colors.teal,
  width: 4,
).scale(0.5);

📌 G. Interpolate

final middleSide = BorderSide.lerp(
  const BorderSide(color: Colors.teal, width: 1),
  const BorderSide(color: Colors.teal, width: 5),
  0.5,
);

📌 H. Merge compatible sides

final merged = BorderSide.merge(
  const BorderSide(color: Colors.teal, width: 1),
  const BorderSide(color: Colors.teal, width: 2),
);

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- BorderSide
- BorderStyle
- Border
- BorderDirectional
- BoxBorder
- ShapeBorder
- TableBorder
- BoxDecoration
- Paint
- Canvas

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Create a solid BorderSide with custom color and width.
2. Compare BorderSide.none with width: 0.
3. Test strokeAlignInside, strokeAlignCenter and strokeAlignOutside.
4. Use copyWith() to change only the width.
5. Use scale() to halve the border width.
6. Use BorderSide.lerp() to animate color and width.
7. Check canMerge() before merging two sides.
8. Compare BorderStyle.solid and BorderStyle.none.
9. Use different BorderSide values in Border's four edges.
10. Observe stroke alignment in BoxDecoration and OutlinedBorder.

================================================================================
*/
