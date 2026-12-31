import 'package:material_ui/material_ui.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const BorderPracticeApp());

class BorderPracticeApp extends StatelessWidget {
  const BorderPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('Border Practice')),
        body: Center(
          child: Container(
            width: 240,
            height: 140,
            decoration: BoxDecoration(
              color: Colors.teal.shade50,
              border: const Border(
                top: BorderSide(color: Colors.teal, width: 3),
                right: BorderSide(color: Colors.teal, width: 5),
                bottom: BorderSide(color: Colors.teal, width: 3),
                left: BorderSide(color: Colors.teal, width: 5),
              ),
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Center(child: Text('Border')),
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

1. BoxDecoration.border একটি BoxBorder গ্রহণ করে।
2. Border চারটি side—top, right, bottom ও left—আলাদাভাবে configure করে।
3. প্রতিটি side-এর জন্য BorderSide object দেওয়া হয়েছে।
4. প্রতিটি BorderSide-এর color ও width আলাদা হতে পারে।
5. BorderRadius rounded rectangle-এর corner configure করে।
6. Border uniform না হলে প্রতিটি side-এর style/width/color অনুযায়ী painting হয়।

================================================================================
🇧🇩 3. LEARNING TOPIC – BORDER
================================================================================

📌 Border কী?
   - Box-এর চারপাশের চারটি edge-এর border configuration।
   - Border হলো BoxBorder-এর concrete implementation এবং ShapeBorder-এর subclass।
   - BorderSide দিয়ে প্রতিটি edge-এর color, width, style ও stroke alignment নির্ধারণ হয়।

📌 চারটি side:
   - top
   - right
   - bottom
   - left

📌 Border তৈরি করার পদ্ধতি:
   1. Border(...) – প্রতিটি side আলাদাভাবে নির্ধারণ।
   2. Border.all(...) – চার পাশে একই border।
   3. Border.fromBorderSide(...) – একটি BorderSide চার পাশে প্রয়োগ।
   4. Border.symmetric(...) – vertical ও horizontal side pair নির্ধারণ।

📌 গুরুত্বপূর্ণ নিয়ম:
   1. BorderSide.none side paint করে না।
   2. BorderStyle enum-এ শুধু solid ও none আছে।
   3. Dashed/dotted/double BorderStyle values Flutter-এর BorderSide-এ নেই।
   4. width: 0.0 hairline border; এটি সাধারণভাবে invisible border নয়।
   5. strokeAlign border-এর ভিতরে/কেন্দ্রে/বাইরে paint position নিয়ন্ত্রণ করে।
   6. isUniform true হলে border painting সাধারণত বেশি efficient।
   7. Rounded border বা circle-এর ক্ষেত্রে uniform color/style-এর সীমাবদ্ধতা আছে।

📌 শেখার লক্ষ্য:
   - চার side আলাদাভাবে configure করা।
   - Uniform ও non-uniform border তুলনা করা।
   - BorderSide ও Border-এর সম্পর্ক বোঝা।
   - Border এবং BorderDirectional-এর পার্থক্য বোঝা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – BORDER
================================================================================

📌 A. Border constructor

const Border({
  BorderSide top = BorderSide.none,
  BorderSide right = BorderSide.none,
  BorderSide bottom = BorderSide.none,
  BorderSide left = BorderSide.none,
})

   - প্রতিটি side আলাদাভাবে configure করে।
   - সব side-এর default BorderSide.none।

📌 B. Border.all()

Border.all({
  Color color = const Color(0xFF000000),
  double width = 1.0,
  BorderStyle style = BorderStyle.solid,
  double strokeAlign = BorderSide.strokeAlignInside,
})

   - চার পাশে একই color, width, style ও strokeAlign প্রয়োগ করে।

📌 C. Border.fromBorderSide()

const Border.fromBorderSide(BorderSide side)

   - একটি BorderSide চার পাশে প্রয়োগ করে।

📌 D. Border.symmetric()

const Border.symmetric({
  BorderSide vertical = BorderSide.none,
  BorderSide horizontal = BorderSide.none,
})

   - vertical → left ও right side।
   - horizontal → top ও bottom side।

================================================================================
🇧🇩 4.1 BORDER – PROPERTIES
================================================================================

1. top → BorderSide
   - Top edge configuration।

2. right → BorderSide
   - Right edge configuration।

3. bottom → BorderSide
   - Bottom edge configuration।

4. left → BorderSide
   - Left edge configuration।

5. dimensions → EdgeInsetsGeometry
   - চার side-এর border width-এর inset representation।

6. isUniform → bool
   - চার side identical কি না।

7. preferPaintInterior → bool
   - ShapeBorder-এর interior paint implementation preference।

================================================================================
🇧🇩 4.2 BORDER – METHODS AND OPERATORS
================================================================================

1. add(ShapeBorder other, {bool reversed = false}) → BoxBorder?
   - অন্য ShapeBorder-এর সঙ্গে border combine করার চেষ্টা করে।

2. scale(double t) → Border
   - BorderSide-গুলোর width scale করে।

3. Border.lerp(Border? a, Border? b, double t) → Border?
   - দুইটি Border-এর মধ্যে interpolation করে।

4. Border.merge(Border a, Border b) → Border
   - দুইটি Border combine করে।

5. paint(
     Canvas canvas,
     Rect rect, {
       TextDirection? textDirection,
       BoxShape shape = BoxShape.rectangle,
       BorderRadius? borderRadius,
     }
   ) → void
   - নির্দিষ্ট Rect-এর চারপাশে border paint করে।

6. getInnerPath(Rect rect, {TextDirection? textDirection}) → Path
   - Border-এর inner edge path।

7. getOuterPath(Rect rect, {TextDirection? textDirection}) → Path
   - Border-এর outer edge path।

8. hitTest(Rect rect, Offset position, {TextDirection? textDirection}) → bool
   - Border boundary-তে point hit করেছে কি না।

9. operator +(ShapeBorder other) → ShapeBorder
   - দুইটি shape border combine করে।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. BorderSide
   - Individual border side-এর color/width/style/strokeAlign configure করে।

2. BoxBorder
   - Border ও BorderDirectional-এর abstract base class।

3. BorderDirectional
   - TextDirection-aware start/end border configure করে।

4. BorderStyle
   - solid ও none style enum values।

5. BoxDecoration
   - border property-তে Border গ্রহণ করে।

6. BorderRadius
   - Rounded rectangle corner configure করে।

7. ShapeBorder
   - Shape outline-এর abstract base class।

8. TableBorder
   - Table-এর outer ও inner border configure করে।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Uniform border

const Border.all(
  color: Colors.teal,
  width: 2,
);

📌 B. Only selected sides

const Border(
  top: BorderSide(color: Colors.teal, width: 2),
  bottom: BorderSide(color: Colors.teal, width: 2),
);

📌 C. Symmetric border

const Border.symmetric(
  vertical: BorderSide(color: Colors.teal, width: 2),
  horizontal: BorderSide(color: Colors.teal, width: 1),
);

📌 D. No border on one side

const Border(
  top: BorderSide(color: Colors.teal, width: 2),
  right: BorderSide.none,
  bottom: BorderSide(color: Colors.teal, width: 2),
  left: BorderSide(color: Colors.teal, width: 2),
);

📌 E. Outside stroke alignment

const Border.all(
  color: Colors.teal,
  width: 3,
  strokeAlign: BorderSide.strokeAlignOutside,
);

📌 F. Read border dimensions

final EdgeInsetsGeometry insets = const Border.all(
  width: 3,
).dimensions;

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- Border
- BorderSide
- BorderStyle
- BoxBorder
- BorderDirectional
- ShapeBorder
- BorderRadius
- BoxDecoration
- Container
- TableBorder
- EdgeInsetsGeometry
- Canvas

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Create a uniform border using Border.all().
2. Give each of the four sides a different color and width.
3. Create a border using Border.fromBorderSide().
4. Compare Border.symmetric() with Border(...).
5. Set one side to BorderSide.none.
6. Compare BorderSide.strokeAlignInside, center and outside.
7. Read dimensions and isUniform.
8. Use Border.lerp() to animate border width/color.
9. Compare Border and BorderDirectional in RTL layout.
10. Use Border inside BoxDecoration.

================================================================================
*/
