import 'package:flutter/material.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const IntrinsicWidthPracticeApp());

class IntrinsicWidthPracticeApp extends StatelessWidget {
  const IntrinsicWidthPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('IntrinsicWidth Practice')),
        body: Center(
          child: IntrinsicWidth(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: const [
                ColoredBox(
                  color: const Color(0xFF00695C),
                  child: Padding(
                    padding: EdgeInsets.all(8),
                    child: Text(
                      'Intrinsic',
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ),
                ColoredBox(
                  color: Colors.teal,
                  child: Padding(
                    padding: EdgeInsets.all(8),
                    child: Text(
                      'A longer width',
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ),
                ColoredBox(
                  color: const Color(0xFF80CBC4),
                  child: Padding(
                    padding: EdgeInsets.all(8),
                    child: Text('Width'),
                  ),
                ),
              ],
            ),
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

1. MaterialApp অ্যাপের root widget।
2. Scaffold একটি Material page structure তৈরি করে।
3. Center IntrinsicWidth-কে body-এর মধ্যে রাখে।
4. IntrinsicWidth Column-এর maximum intrinsic width অনুযায়ী নিজের width নির্ধারণে
   সাহায্য করে।
5. Column-এর crossAxisAlignment.stretch প্রতিটি child-কে Column-এর width পর্যন্ত
   stretch করে।
6. সবচেয়ে চওড়া content Column-এর intrinsic width নির্ধারণে প্রভাব ফেলে।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – INTRINSICWIDTH
================================================================================

📌 IntrinsicWidth-এর কাজ:
   - Child-কে তার maximum intrinsic width অনুযায়ী layout করতে সাহায্য করে।
   - Column-এর children-কে widest child-এর width অনুযায়ী একই width দিতে কাজে লাগে।

📌 গুরুত্বপূর্ণ বৈশিষ্ট্য:
   1. IntrinsicWidth একটি SingleChildRenderObjectWidget।
   2. child optional।
   3. stepWidth ও stepHeight nullable double।
   4. stepWidth নির্দিষ্ট থাকলে width সেই value-এর multiple-এ snap করে।
   5. stepHeight নির্দিষ্ট থাকলে height সেই value-এর multiple-এ snap করে।
   6. Intrinsic dimension calculation অতিরিক্ত layout pass তৈরি করে।
   7. Worst case-এ layout complexity O(N²) পর্যন্ত হতে পারে।
   8. বড় scrolling list বা deep widget tree-তে অকারণে ব্যবহার করা উচিত নয়।

📌 শেখার লক্ষ্য:
   - Maximum intrinsic width বোঝা।
   - Column children-এর width সমান করা।
   - stepWidth ও stepHeight-এর ব্যবহার বোঝা।
   - IntrinsicWidth ও IntrinsicHeight-এর পার্থক্য বোঝা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – INTRINSICWIDTH
================================================================================

IntrinsicWidth({
  Key? key,
  double? stepWidth,
  double? stepHeight,
  Widget? child,
})

📌 Constructor Parameters:

1. key
   - Type: Key?
   - Default: null
   - Widget identity নির্ধারণে ব্যবহৃত হয়।

2. stepWidth
   - Type: double?
   - Default: null
   - Non-null হলে child-এর width এই value-এর multiple-এ snap করে।

3. stepHeight
   - Type: double?
   - Default: null
   - Non-null হলে child-এর height এই value-এর multiple-এ snap করে।

4. child
   - Type: Widget?
   - Default: null
   - যে widget-কে intrinsic width অনুযায়ী layout করা হবে।

================================================================================
🇧🇩 4.1 INTRINSIC DIMENSION – RELATED CONCEPTS
================================================================================

1. getMaxIntrinsicWidth(double height)
   - নির্দিষ্ট height-এ child-এর maximum intrinsic width জানতে ব্যবহৃত হয়।

2. getMinIntrinsicWidth(double height)
   - নির্দিষ্ট height-এ child-এর minimum intrinsic width জানতে ব্যবহৃত হয়।

3. getMaxIntrinsicHeight(double width)
   - নির্দিষ্ট width-এ child-এর maximum intrinsic height জানতে ব্যবহৃত হয়।

4. getMinIntrinsicHeight(double width)
   - নির্দিষ্ট width-এ child-এর minimum intrinsic height জানতে ব্যবহৃত হয়।

📌 এগুলো RenderBox intrinsic dimension API; সাধারণ application code-এ
   সরাসরি call করার প্রয়োজন সাধারণত হয় না।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. IntrinsicHeight
   - Child-কে maximum intrinsic height অনুযায়ী layout করতে সাহায্য করে।

2. Column
   - Children-কে vertical direction-এ সাজায়।

3. Row
   - Children-কে horizontal direction-এ সাজায়।

4. CrossAxisAlignment.stretch
   - Flex children-কে cross axis-এ stretch করে।

5. LayoutBuilder
   - Parent constraints অনুযায়ী layout তৈরি করতে সাহায্য করে।

6. RenderIntrinsicWidth
   - IntrinsicWidth-এর underlying render object।

7. RenderBox
   - Intrinsic dimension methods-এর base render object type।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Equal-width Column children

IntrinsicWidth(
  child: Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: const [
      Text('Short'),
      Text('A longer text'),
      Text('Medium'),
    ],
  ),
);

📌 B. Step width

IntrinsicWidth(
  stepWidth: 20,
  child: const Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      Text('One'),
      Text('A longer label'),
    ],
  ),
);

📌 C. Step height

IntrinsicWidth(
  stepHeight: 10,
  child: const Text('Intrinsic width and stepped height'),
);

📌 D. Compare without IntrinsicWidth

Column(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: const [
    Text('Short'),
    Text('A longer text'),
  ],
);

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- IntrinsicWidth
- RenderIntrinsicWidth
- IntrinsicHeight
- RenderIntrinsicHeight
- RenderBox
- Column
- Row
- CrossAxisAlignment
- LayoutBuilder

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Place Text widgets of different lengths inside a Column.
2. Wrap the Column with IntrinsicWidth.
3. Use CrossAxisAlignment.stretch and compare child widths.
4. Change stepWidth and observe the width snapping.
5. Change stepHeight and observe the height.
6. Compare IntrinsicWidth with IntrinsicHeight.
7. Try a simpler layout without intrinsic measurement.
8. Consider the performance cost before using it in a long scrolling list.

================================================================================
*/
